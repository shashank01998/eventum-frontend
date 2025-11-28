import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/core/helper/debug_print_helper.dart';
import 'package:eventum_app/src/core/response_model/coupon_response_model.dart';
import 'package:eventum_app/src/core/response_model/create_payment_respnose_model.dart';
import 'package:eventum_app/src/core/response_model/create_talk_response.dart';
import 'package:eventum_app/src/core/response_model/currency_model.dart';
import 'package:eventum_app/src/core/response_model/dashboard_details_response_model.dart';
import 'package:eventum_app/src/core/response_model/dashboard_response_model.dart';
import 'package:eventum_app/src/core/response_model/desk_attendee_response.dart';
import 'package:eventum_app/src/core/response_model/desk_report_response.dart';
import 'package:eventum_app/src/core/response_model/discount_list_response_model.dart';
import 'package:eventum_app/src/core/response_model/event_details_response_model.dart';
import 'package:eventum_app/src/core/response_model/forgot_password_response_model.dart';
import 'package:eventum_app/src/core/response_model/generate_desk_data_response_model.dart';
import 'package:eventum_app/src/core/response_model/generated_ticket_response_model.dart';
import 'package:eventum_app/src/core/response_model/get_my_details_response_model.dart';
import 'package:eventum_app/src/core/response_model/get_started_response_model.dart';
import 'package:eventum_app/src/core/response_model/hotel_details_response_model.dart';
import 'package:eventum_app/src/core/response_model/login_response_model.dart';
import 'package:eventum_app/src/core/response_model/organization_model.dart';
import 'package:eventum_app/src/core/response_model/participent_validate_model.dart';
import 'package:eventum_app/src/core/response_model/registration_dashboard_response_model.dart';
import 'package:eventum_app/src/core/response_model/save_desk_model.dart';
import 'package:eventum_app/src/core/response_model/talk_list_response.dart';
import 'package:eventum_app/src/core/response_model/talk_response.dart';
import 'package:eventum_app/src/core/response_model/validate_coupon_response_model.dart';
import 'package:eventum_app/src/core/response_model/view_desk_response.dart';
import 'package:eventum_app/src/routing/routes.dart' show AppRoute;
import 'package:eventum_app/src/utils/console_log_helper.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

import 'helper/shared_pref_helper.dart';
import 'helper/snackbar_helper.dart' show SnackBarHelper;

// Stub for MyFiles class (used in old speaker/talk APIs)
class MyFiles {
  String? path;
  String? name;
  Uint8List? bytes;
  File? file;
  String? fileName;
  
  MyFiles({
    this.path,
    this.name,
    this.bytes,
    this.file,
    this.fileName,
  });
}

class ApiServices extends GetConnect {
  // Organization context
  String? _adminToken;
  String? _currentSubdomain;
  
  @override
  void onInit() {
    httpClient.baseUrl = Config.baseUrl;
    httpClient.addResponseModifier<dynamic>((request, response) {
      ConsoleLogHelper.log(request.toString());
      ConsoleLogHelper.log(request.url.toString());
      ConsoleLogHelper.log(response.body.toString());
      return response;
    });
    super.onInit();
  }

  /// Set admin token for organization management
  void setAdminToken(String token) {
    _adminToken = token;
    DebugPrintHelper.debugPrint('Admin token set');
  }

  /// Set organization context and update base URL
  void setOrgContext(String subdomain) {
    _currentSubdomain = subdomain;
    httpClient.baseUrl = 'https://$subdomain.${Config.baseDomain}/api/';
    DebugPrintHelper.debugPrint('Org context set to: $subdomain');
  }

  /// Get headers with authentication tokens
  Future<Map<String, String>> _getHeaders({bool requiresAdmin = false}) async {
    final headers = <String, String>{'Content-Type': 'application/json'};
    
    if (requiresAdmin && _adminToken != null) {
      headers['Admin-Token'] = _adminToken!;
    }
    
    final accessToken = await SharedPrefHelper.getAccessToken();
    if (accessToken != null && accessToken.isNotEmpty) {
      headers['Access-Token'] = accessToken;
    }
    
    return headers;
  }

  Future<EventDetailsResponseModel> getEventDetails(String eventId) async {
    var res = await get('events/info/$eventId');
    try {
      return eventDetailsResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  /// Get event details WITH organization info in a single API call (optimized)
  /// Returns event data + complete organization details
  /// 50% fewer API calls compared to separate event + org calls
  Future<Response<Map<String, dynamic>>> getEventWithOrganization(String eventId) async {
    try {
      final response = await get('events/$eventId/with-org');
      return Response(
        statusCode: response.statusCode,
        body: response.body is Map<String, dynamic> ? response.body as Map<String, dynamic> : {},
        statusText: response.statusText,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('getEventWithOrganization error: $e');
      rethrow;
    }
  }

  /// Get organization details by organization ID
  /// API: GET /organisations/:orgId
  Future<Response<Map<String, dynamic>>> getOrganisationById(int orgId) async {
    try {
      final response = await get('organisations/$orgId');
      return Response(
        statusCode: response.statusCode,
        body: response.body is Map<String, dynamic> ? response.body as Map<String, dynamic> : {},
        statusText: response.statusText,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrganisationById error: $e');
      rethrow;
    }
  }

  /// Get organization details by subdomain
  /// API: GET /organisations/subdomain/:subdomain
  Future<Response<Map<String, dynamic>>> getOrganisationBySubdomain(String subdomain) async {
    try {
      final response = await get('organisations/subdomain/$subdomain');
      return Response(
        statusCode: response.statusCode,
        body: response.body is Map<String, dynamic> ? response.body as Map<String, dynamic> : {},
        statusText: response.statusText,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrganisationBySubdomain error: $e');
      rethrow;
    }
  }

  /// Get all active organizations (public list)
  /// API: GET /organisations
  Future<Response<Map<String, dynamic>>> getAllOrganisations() async {
    try {
      final response = await get('organisations');
      return Response(
        statusCode: response.statusCode,
        body: response.body is Map<String, dynamic> ? response.body as Map<String, dynamic> : {},
        statusText: response.statusText,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('getAllOrganisations error: $e');
      rethrow;
    }
  }

  /// Get all events for current organization (subdomain-based)
  /// API: GET /org/events
  Future<Response<Map<String, dynamic>>> getOrgEvents({String? status, int? page, int? limit}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (status != null) queryParams['status'] = status;
      if (page != null) queryParams['page'] = page;
      if (limit != null) queryParams['limit'] = limit;
      
      final queryString = queryParams.isEmpty 
          ? '' 
          : '?' + queryParams.entries.map((e) => '${e.key}=${e.value}').join('&');
      
      final response = await get('org/events$queryString');
      return Response(
        statusCode: response.statusCode,
        body: response.body is Map<String, dynamic> ? response.body as Map<String, dynamic> : {},
        statusText: response.statusText,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrgEvents error: $e');
      rethrow;
    }
  }

  /// Get specific event details for organization
  /// API: GET /org/events/:eventId
  Future<Response<Map<String, dynamic>>> getOrgEventById(String eventId) async {
    try {
      final response = await get('org/events/$eventId');
      return Response(
        statusCode: response.statusCode,
        body: response.body is Map<String, dynamic> ? response.body as Map<String, dynamic> : {},
        statusText: response.statusText,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrgEventById error: $e');
      rethrow;
    }
  }

  Future<GetStartedResponseModel> getStarted(Map body) async {
    var res = await post(
      'events/gettingstarted',
      jsonEncode(body),
    );
    try {
      return getStartedResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  Future<CreatePaymentResponseModel> createPayment(
      String bookingUniqueCode, Map body) async {
    DebugPrintHelper.debugPrint(body.toString());
    var res = await post('createpayment/$bookingUniqueCode', jsonEncode(body));
    try {
      return createPaymentResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  Future<GeneratedTicketResponseModel> getGeneratedTicket(
      String bookingUniqueCode) async {
    var res = await get('get/generated-ticket/$bookingUniqueCode');
    try {
      return generatedTicketResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  Future<ValidateCouponResponseModel> validateCouponCode(
      String bookingUniqueCode, String couponCode) async {
    var res = await post(
        'validatecoupon/$bookingUniqueCode/$couponCode', jsonEncode({}));
    try {
      return validateCouponResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  Future<HotelDetailsResponseModel> getHoteDetails() async {
    var res = await get('events/3/hotels-info');
    try {
      return hotelDetailsResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      throw 'Something went wrong.';
    }
  }

  Future<LoginResponseModel> login(String email, String password) async {
    var res = await post(
        'login', jsonEncode({'email_id': email, 'password': password}));
    try {
      return loginResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  Future<Response> signup(
      String firstName, String lastName, String email, String password) {
    return post(
        'signup',
        jsonEncode({
          'first_name': firstName,
          'last_name': lastName,
          'email_id': email,
          'password': password
        }));
  }

  Future<ForgotPasswordResponseModel> forgotPassword(String email) async {
    var res = await post(
        'forgotpassword',
        jsonEncode({
          'email_id': email,
        }));
    try {
      return forgotPasswordResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  Future<ForgotPasswordResponseModel> resetPassword(
      String password, String token) async {
    var res = await post(
        'resetpassword',
        jsonEncode({
          'reset_token': token,
          'password': password,
        }));
    try {
      return forgotPasswordResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  Future<ForgotPasswordResponseModel> verifyEmail(String? token) async {
    var res = await post('verify_account', jsonEncode({'confirm_code': token}));
    try {
      return forgotPasswordResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  Future<DashboardResponseModel> getUserEvent(String token) async {
    var res = await get('dashboard', headers: {'Access-Token': token});
    try {
      return dashboardResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  Future<DiscountListResponseModel> getDiscountList(
      String eventId, String token) async {
    var res = await get(
      'event/coupons/$eventId',
      headers: {'Access-Token': token},
    );
    try {
      return discountListResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  /*
  {
    "coupon_title": "Final Coupon",
    "coupon_code": "UniQ23",
    "coupon_type": 2,
    "value_flat": 2300,
    "value_percentage": 10.0,
    "valid_from": "2024-05-11T09:58:00Z",
    "valid_till": "2024-06-21T09:58:00Z",
    "event_id": 3,
    "package_id": 1,
    "apply_on_tickets": [
        24,
        25
    ],
    "usage_per_coupon": 1,
    "is_unique_codes": false,
    "number_of_unique_codes": 2,
    "usage_limit": 4
}*/
  Future<CouponResponseModel> createCoupon(String body, String token) async {
    DebugPrintHelper.debugPrint(body);
    DebugPrintHelper.debugPrint(token);
    var res =
        await post('coupon/create', body, headers: {'Access-Token': token});
    try {
      DebugPrintHelper.debugPrint(res.bodyString ?? '');
      return couponResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      throw 'Something went wrong.';
    }
  }

  //admin dashboard api
  Future<DashboardDetailsResponseModel> getDashboardDetails(
      String eventId, String token) async {
    DebugPrintHelper.debugPrint(token);
    var res = await get(
      'organizer/event-summary/$eventId',
      headers: {'Access-Token': token},
    );
    DebugPrintHelper.debugPrint(res.bodyString ?? '');
    try {
      return dashboardDetailsResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  ///api/organizer/<event_id>/registrations
  Future<RegistrationDashboardResponseModel> getRegisteredUserDashboardDetails(
      String eventId, String token) async {
    DebugPrintHelper.debugPrint(token);
    var res = await get(
      'organizer/$eventId/registrations',
      headers: {'Access-Token': token},
    );
    DebugPrintHelper.debugPrint(res.bodyString ?? '');
    try {
      return registrationDashboardResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  ///api/organizer/deskreport
  Future<Map<String, dynamic>> generateDeskData(
      String body, String token) async {
    DebugPrintHelper.debugPrint(token);
    var res = await post(
      'organizer/deskreport',
      body,
      headers: {'Access-Token': token},
    );
    DebugPrintHelper.debugPrint(res.bodyString ?? '');
    try {
      return jsonDecode(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  ///api/desk/report/request
  Future<SaveDeskModel> saveGeneratedDeskReport(
      String body, String token) async {
    DebugPrintHelper.debugPrint(token);
    var res = await post(
      'organizer/deskreport/save',
      body,
      headers: {'Access-Token': token},
    );
    DebugPrintHelper.debugPrint(res.bodyString ?? '');
    try {
      return saveDeskModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  ///api/deskreport/invite
  Future<int?> inviteDeskUser(String body, String token) async {
    DebugPrintHelper.debugPrint(token);
    var res = await post(
      'organizer/deskreport/invite',
      body,
      headers: {'Access-Token': token},
    );
    DebugPrintHelper.debugPrint(res.bodyString ?? '');
    try {
      return jsonDecode(res.bodyString ?? '')['status'];
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  ///organizer/deskreport/<event_id> --> get list of deskreport for event_id
  Future<DeskReportResponse> getDeskReportByEventId(
      String eventId, String token) async {
    DebugPrintHelper.debugPrint(token);
    var res = await get(
      'organizer/deskreport/$eventId',
      headers: {'Access-Token': token},
    );
    DebugPrintHelper.debugPrint(res.bodyString ?? '');
    try {
      return deskReportResponseFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  ///GET: /api/organizer/deskreport/get/dr_id  --> get desk requests details by providing single desk_request_report_id (from above api dr_id)
  Future<ViewDeskResponse> getDeskReportDetailsByDrId(
      String drId, String token) async {
    DebugPrintHelper.debugPrint(token);
    var res = await get(
      'organizer/deskreport/get/$drId',
      headers: {'Access-Token': token},
    );
    DebugPrintHelper.debugPrint(res.bodyString ?? '');
    try {
      return viewDeskResponseFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  ///organizer/deskreport/data deskReport != drId
  Future<DeskAttendeeResponse> getDeskAttendeeByDeskReportId(
      String deskReportId, String token) async {
    DebugPrintHelper.debugPrint(token);
    var res = await get(
      'organizer/deskreport/data/$deskReportId',
      headers: {'Access-Token': token},
    );
    DebugPrintHelper.debugPrint(res.bodyString ?? '');
    try {
      return deskAttendeeResponseFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  ///organizer/checkin/data deskReport != drId
  Future<int> checkIn(
      String ticketUniqueId, String status, String token) async {
    DebugPrintHelper.debugPrint(token);
    var res = await post(
      'organizer/checkin/$ticketUniqueId/$status',
      {},
      headers: {'Access-Token': token},
    );
    DebugPrintHelper.debugPrint(res.bodyString ?? '');
    try {
      return res.status.code ?? 400;
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  ///{{server}}/participant/search/eventId/searchTxt
  Future<ParticientValidateModel> validateCode(
      String eventId, String searchTxt) async {
    var res = await get(
      'participant/search/$eventId/$searchTxt',
      //  headers: {'Access-Token': token},
    );
    DebugPrintHelper.debugPrint(res.bodyString ?? '');
    try {
      return particientValidateModelFromJson(res.bodyString.toString());
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  ///organizer/deskreport/participants/invite
  Future<int> participantsInvite(Map body, String token) async {
    DebugPrintHelper.debugPrint(token);
    var res = await post(
      'organizer/deskreport/participants/invite',
      body,
      headers: {'Access-Token': token},
    );
    DebugPrintHelper.debugPrint(res.bodyString ?? '');
    try {
      return res.status.code ?? 400;
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  Future<String> updateAttendeeDetails(String body, String token) async {
    DebugPrintHelper.debugPrint(body);
    DebugPrintHelper.debugPrint(token);
    var res =
        await post('user/details', body, headers: {'Access-Token': token});
    try {
      DebugPrintHelper.debugPrint(res.bodyString ?? '');
      return jsonDecode(res.bodyString ?? '')['status'].toString();
    } catch (e) {
      throw 'Something went wrong.';
    }
  }

  /// /api/getmydetails
  Future<GetMyDetailsModel> getMyDetails(String token) async {
    DebugPrintHelper.debugPrint(token);
    var res = await get(
      'getmydetails',
      headers: {'Access-Token': token},
    );
    DebugPrintHelper.debugPrint(res.bodyString ?? '');
    try {
      return getMyDetailsModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  ///api/organizer/<event_id>/registrations
  Future<bool> deleteParticipent(String ticketId, String token) async {
    DebugPrintHelper.debugPrint(token);
    var res = await post(
      'organizer/deskreport/block/$ticketId',
      {},
      headers: {'Access-Token': token},
    );
    DebugPrintHelper.debugPrint(res.bodyString ?? '');
    try {
      return res.status.code == 200;
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  //http://127.0.0.1:5000/api/talks/create/3%27
  Future<TalkResponse> createTalk(String eventId, String talkData,
      RxList<MyFiles> presentationFiles, RxList<MyFiles> profileFiles) async {
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    DebugPrintHelper.debugPrint(token ?? '');

    var uri = Uri.parse('${Config.baseUrl}talks/create/$eventId');
    var request = http.MultipartRequest('POST', uri);

    request.fields['talk_data'] = talkData;
    for (int i = 0; i < presentationFiles.length; i++) {
      {
        if (presentationFiles[i].file != null) {
          final bytes = await presentationFiles[i].file!.readAsBytes();
          request.files.add(http.MultipartFile.fromBytes(
              'presentation_files', bytes,
              filename: presentationFiles[i].fileName));
        }
      }
    }
    for (int i = 0; i < profileFiles.length; i++) {
      {
        if (profileFiles[i].file != null) {
          final bytes = await profileFiles[i].file!.readAsBytes();
          request.files.add(http.MultipartFile.fromBytes(
              'profile_files', bytes,
              filename: profileFiles[i].fileName));
        }
      }
    }
    print(request.files.length);
    request.headers['Access-Token'] = token ?? '';
    var res = await request.send();
    var response = await http.Response.fromStream(res);
    DebugPrintHelper.debugPrint(response.body.toString());
    try {} catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }

    try {
      // 1) Success → parse JSON array into List<TalkList>
      if (res.statusCode == 200) {
        return talkResponseModelFromJson(response.body.toString());
      }

      // 2) Non-200 → parse error object { code, message }
      final Map<String, dynamic> err = response.body is Map<String, dynamic>
          ? response.body as Map<String, dynamic>
          : jsonDecode(response.body.toString());

      final code = err['code'] as int? ?? res.statusCode;
      final message = err['message'] as String? ?? 'Unknown error';

      // 3) 401 → force logout
      if (code == 401) {
        SnackBarHelper().showSnackBar('Session expired. Please log in again.');
        await SharedPrefHelper().clear();
        Get.offAllNamed(AppRoute.auth.name);
        throw UnauthenticatedException(message);
      }

      // 4) other API errors
      SnackBarHelper().showSnackBar(message);
      throw ApiException(code!, message);
    } catch (e) {
      DebugPrintHelper.debugPrint('getTalkList error: $e');
      rethrow;
    }
  }

  Future<List<TalkList>> getTalkList(String eventId) async {
    final token =
        await SharedPrefHelper().getData(SharedPrefHelper.token) ?? '';
    final res = await get(
      'talks/event/$eventId/user-talks',
      headers: {'Access-Token': token},
    );

    try {
      // 1) Success → parse JSON array into List<TalkList>
      if (res.statusCode == 200) {
        // `res.body` may already be a List on web, or a raw String on mobile
        final dynamic body =
            res.body is String ? jsonDecode(res.bodyString!) : res.body;

        if (body is List) {
          return body
              .cast<Map<String, dynamic>>()
              .map((m) => TalkList.fromJson(m))
              .toList();
        } else {
          throw ApiException(500, 'Unexpected payload format for user-talks');
        }
      }

      // 2) Non-200 → parse error object { code, message }
      final Map<String, dynamic> err = res.body is Map<String, dynamic>
          ? res.body as Map<String, dynamic>
          : jsonDecode(res.bodyString!);

      final code = err['code'] as int? ?? res.statusCode;
      final message = err['message'] as String? ?? 'Unknown error';

      // 3) 401 → force logout
      if (code == 401) {
        SnackBarHelper().showSnackBar('Session expired. Please log in again.');
        await SharedPrefHelper().clear();
        Get.offAllNamed(AppRoute.auth.name);
        throw UnauthenticatedException(message);
      }

      // 4) other API errors
      SnackBarHelper().showSnackBar(message);
      throw ApiException(code!, message);
    } catch (e) {
      DebugPrintHelper.debugPrint('getTalkList error: $e');
      rethrow;
    }
  }

  Future<bool> inviteSpeaker(
      String talkId, String token, String emailId) async {
    DebugPrintHelper.debugPrint(token);
    var res = await post(
      'co_speakers/invitation/$talkId',
      {'email_id': emailId},
      headers: {'Access-Token': token},
    );
    DebugPrintHelper.debugPrint(res.bodyString ?? '');
    try {
      return res.status.code == 200;
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  /// Resend invite to a co-speaker.
  Future<bool> resendCoSpeakerInvitation(String talkId, String userId) async {
    final token =
        await SharedPrefHelper().getData(SharedPrefHelper.token) ?? '';
    final res = await get(
      'co_speakers/resend-invitation/$talkId/$userId',
      headers: {'Access-Token': token},
    );

    // On 200, inspect the body
    if (res.statusCode == 200) {
      final body = res.body is Map<String, dynamic>
          ? res.body as Map<String, dynamic>
          : jsonDecode(res.bodyString ?? '{}') as Map<String, dynamic>;

      // API returns { status: "success", code: 200, message: ... }
      if ((body['status'] as String?)?.toLowerCase() == 'success') {
        return true;
      } else {
        // unexpected status value
        SnackBarHelper()
            .showSnackBar(body['message'] as String? ?? 'Unknown response');
        return false;
      }
    }

    // Handle 401
    final err = res.body is Map<String, dynamic>
        ? res.body as Map<String, dynamic>
        : jsonDecode(res.bodyString ?? '{}') as Map<String, dynamic>;
    final code = err['code'] as int? ?? res.statusCode;
    final message = err['message'] as String? ?? 'Unknown error';

    if (code == 401) {
      SnackBarHelper().showSnackBar('Session expired. Please log in again.');
      await SharedPrefHelper().clear();
      Get.offAllNamed(AppRoute.auth.name);
      return false;
    }

    // Other errors
    SnackBarHelper().showSnackBar(message);
    return false;
  }

  Future<bool> deleteTalkCoSpeaker(String coSpeakerId) async {
    // talk_documents/delete/<int:talk_document_id>
    var res = await delete('${Config.baseUrl}co_speakers/delete/$coSpeakerId');
    return res.statusCode == 200;
  }

  Future<TalkDetails> getTalkDetails(String talkId) async {
    //talks/speakers/3
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    var res = await get(
      'talks/speakers/$talkId',
      headers: {'Access-Token': token ?? ''},
    );
    try {
      // 1) Success → parse JSON into your model
      if (res.statusCode == 200) {
        return TalkDetails.fromJson(jsonDecode(res.bodyString!));
      }

      // 2) Non-200 → we expect a body like { status: false, code: xxx, message: "..." }
      final body = res.body is Map<String, dynamic>
          ? res.body as Map<String, dynamic>
          : jsonDecode(res.bodyString!);

      final code = body['code'] as int? ?? res.statusCode;
      final message = body['message'] as String? ?? 'Unknown error';

      // 3) Handle 401 specifically
      if (code == 401) {
        // optional: show a snackbar
        SnackBarHelper().showSnackBar('Session expired. Please log in again.');

        // clear stored token and redirect
        await SharedPrefHelper().clear();
        Get.offAllNamed(AppRoute.auth.name);

        throw UnauthenticatedException(message);
      }

      // 4) Other API errors
      SnackBarHelper().showSnackBar(message);
      throw ApiException(code ?? 400, message);
    } catch (e) {
      // 5) Network/parsing exceptions
      DebugPrintHelper.debugPrint('getTalkDetails error: $e');
      rethrow;
    }
  }

  Future updateTalkDetails(String talkId, String talkData,
      RxList<MyFiles> presentationFiles, RxList<MyFiles> profileFiles) async {
    ///talks/update/2
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    DebugPrintHelper.debugPrint(token ?? '');
    var uri = Uri.parse('${Config.baseUrl}startup-pitch/update/$talkId');
    var request = http.MultipartRequest('POST', uri);
    print(talkData);
    request.fields['talk_data'] = talkData;
    for (int i = 0; i < presentationFiles.length; i++) {
      {
        if (presentationFiles[i].file != null) {
          final bytes = await presentationFiles[i].file!.readAsBytes();
          request.files.add(http.MultipartFile.fromBytes(
              'presentation_files', bytes,
              filename: presentationFiles[i].fileName));
        }
      }
    }
    for (int i = 0; i < profileFiles.length; i++) {
      {
        if (profileFiles[i].file != null) {
          final bytes = await profileFiles[i].file!.readAsBytes();
          request.files.add(http.MultipartFile.fromBytes(
              'profile_files', bytes,
              filename: profileFiles[i].fileName));
        }
      }
    }
    print(request.files.length);
    request.headers['Access-Token'] = token ?? '';
    var res = await request.send();
    var response = await http.Response.fromStream(res);
    DebugPrintHelper.debugPrint(response.body.toString());
    try {
      return res.statusCode == 200;
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  Future<bool> deleteTalkDocument(String documentId) async {
    // talk_documents/delete/<int:talk_document_id>
    var res =
        await delete('${Config.baseUrl}talk_documents/delete/$documentId');
    return res.statusCode == 200;
  }

  ///Below - StartupPitchApi
  Future<TalkResponse> createStartupPitch(String eventId, String talkData,
      RxList<MyFiles> presentationFiles, RxList<MyFiles> profileFiles) async {
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    DebugPrintHelper.debugPrint(token ?? '');

    var uri = Uri.parse('${Config.baseUrl}startup-pitch/create/$eventId');
    var request = http.MultipartRequest('POST', uri);

    request.fields['talk_data'] = talkData;
    for (int i = 0; i < presentationFiles.length; i++) {
      {
        if (presentationFiles[i].file != null) {
          final bytes = await presentationFiles[i].file!.readAsBytes();
          request.files.add(http.MultipartFile.fromBytes(
              'presentation_files', bytes,
              filename: presentationFiles[i].fileName));
        }
      }
    }
    for (int i = 0; i < profileFiles.length; i++) {
      {
        if (profileFiles[i].file != null) {
          final bytes = await profileFiles[i].file!.readAsBytes();
          request.files.add(http.MultipartFile.fromBytes(
              'profile_files', bytes,
              filename: profileFiles[i].fileName));
        }
      }
    }
    print(request.files.length);
    request.headers['Access-Token'] = token ?? '';
    var res = await request.send();
    var response = await http.Response.fromStream(res);
    DebugPrintHelper.debugPrint(response.body.toString());
    try {} catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }

    try {
      // 1) Success → parse JSON array into List<TalkList>
      if (res.statusCode == 200) {
        return talkResponseModelFromJson(response.body.toString());
      }

      // 2) Non-200 → parse error object { code, message }
      final Map<String, dynamic> err = response.body is Map<String, dynamic>
          ? response.body as Map<String, dynamic>
          : jsonDecode(response.body.toString());

      final code = err['code'] as int? ?? res.statusCode;
      final message = err['message'] as String? ?? 'Unknown error';

      // 3) 401 → force logout
      if (code == 401) {
        SnackBarHelper().showSnackBar('Session expired. Please log in again.');
        await SharedPrefHelper().clear();
        Get.offAllNamed(AppRoute.auth.name);
        throw UnauthenticatedException(message);
      }

      // 4) other API errors
      SnackBarHelper().showSnackBar(message);
      throw ApiException(code!, message);
    } catch (e) {
      DebugPrintHelper.debugPrint('getTalkList error: $e');
      rethrow;
    }
  }

  Future<bool> inviteCoOrdinator(
      String talkId, String token, String emailId) async {
    DebugPrintHelper.debugPrint(token);
    var res = await post(
      'startup-pitch/invite-co-speaker/$talkId',
      {'email_id': emailId},
      headers: {'Access-Token': token},
    );
    DebugPrintHelper.debugPrint(res.bodyString ?? '');
    try {
      return res.status.code == 200;
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  /// Resend invite to a co-speaker.
  Future<bool> resendCoOrdinetorInvitation(String talkId, String userId) async {
    final token =
        await SharedPrefHelper().getData(SharedPrefHelper.token) ?? '';
    final res = await get(
      'co_speakers/resend-invitation/$talkId/$userId',
      headers: {'Access-Token': token},
    );

    // On 200, inspect the body
    if (res.statusCode == 200) {
      final body = res.body is Map<String, dynamic>
          ? res.body as Map<String, dynamic>
          : jsonDecode(res.bodyString ?? '{}') as Map<String, dynamic>;

      // API returns { status: "success", code: 200, message: ... }
      if ((body['status'] as String?)?.toLowerCase() == 'success') {
        return true;
      } else {
        // unexpected status value
        SnackBarHelper()
            .showSnackBar(body['message'] as String? ?? 'Unknown response');
        return false;
      }
    }

    // Handle 401
    final err = res.body is Map<String, dynamic>
        ? res.body as Map<String, dynamic>
        : jsonDecode(res.bodyString ?? '{}') as Map<String, dynamic>;
    final code = err['code'] as int? ?? res.statusCode;
    final message = err['message'] as String? ?? 'Unknown error';

    if (code == 401) {
      SnackBarHelper().showSnackBar('Session expired. Please log in again.');
      await SharedPrefHelper().clear();
      Get.offAllNamed(AppRoute.auth.name);
      return false;
    }

    // Other errors
    SnackBarHelper().showSnackBar(message);
    return false;
  }

  Future<bool> deleteStartupPitchCoOrdinetor(String coSpeakerId) async {
    // talk_documents/delete/<int:talk_document_id>
    var res = await delete('${Config.baseUrl}co_speakers/delete/$coSpeakerId');
    return res.statusCode == 200;
  }

  Future<TalkDetails> getStartupPitchDetails(String talkId) async {
    //talks/speakers/3
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    var res = await get(
      'talks/speakers/$talkId',
      headers: {'Access-Token': token ?? ''},
    );
    try {
      // 1) Success → parse JSON into your model
      if (res.statusCode == 200) {
        return TalkDetails.fromJson(jsonDecode(res.bodyString!));
      }

      // 2) Non-200 → we expect a body like { status: false, code: xxx, message: "..." }
      final body = res.body is Map<String, dynamic>
          ? res.body as Map<String, dynamic>
          : jsonDecode(res.bodyString!);

      final code = body['code'] as int? ?? res.statusCode;
      final message = body['message'] as String? ?? 'Unknown error';

      // 3) Handle 401 specifically
      if (code == 401) {
        // optional: show a snackbar
        SnackBarHelper().showSnackBar('Session expired. Please log in again.');

        // clear stored token and redirect
        await SharedPrefHelper().clear();
        Get.offAllNamed(AppRoute.auth.name);

        throw UnauthenticatedException(message);
      }

      // 4) Other API errors
      SnackBarHelper().showSnackBar(message);
      throw ApiException(code ?? 400, message);
    } catch (e) {
      // 5) Network/parsing exceptions
      DebugPrintHelper.debugPrint('getTalkDetails error: $e');
      rethrow;
    }
  }

  Future updateStartupPitch(String talkId, String talkData,
      RxList<MyFiles> presentationFiles, RxList<MyFiles> profileFiles) async {
    ///talks/update/2
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    DebugPrintHelper.debugPrint(token ?? '');
    var uri = Uri.parse('${Config.baseUrl}talks/update/$talkId');
    var request = http.MultipartRequest('POST', uri);
    print(talkData);
    request.fields['talk_data'] = talkData;
    for (int i = 0; i < presentationFiles.length; i++) {
      {
        if (presentationFiles[i].file != null) {
          final bytes = await presentationFiles[i].file!.readAsBytes();
          request.files.add(http.MultipartFile.fromBytes(
              'presentation_files', bytes,
              filename: presentationFiles[i].fileName));
        }
      }
    }
    for (int i = 0; i < profileFiles.length; i++) {
      {
        if (profileFiles[i].file != null) {
          final bytes = await profileFiles[i].file!.readAsBytes();
          request.files.add(http.MultipartFile.fromBytes(
              'profile_files', bytes,
              filename: profileFiles[i].fileName));
        }
      }
    }
    print(request.files.length);
    request.headers['Access-Token'] = token ?? '';
    var res = await request.send();
    var response = await http.Response.fromStream(res);
    DebugPrintHelper.debugPrint(response.body.toString());
    try {
      return res.statusCode == 200;
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  Future<bool> deleteStartupPitchDocument(String documentId) async {
    // talk_documents/delete/<int:talk_document_id>
    var res =
        await delete('${Config.baseUrl}talk_documents/delete/$documentId');
    return res.statusCode == 200;
  }

  dynamic errorHandler(Response response) {
    DebugPrintHelper.debugPrint(response.toString());
    switch (response.statusCode) {
      case 200:
      case 201:
      case 202:
        var responseJson = response.body.toString();
        throw responseJson;
      case 500:
        throw "Server Error pls retry later";
      case 403:
        throw 'Error occurred pls check internet and retry.';
      case 500:
      default:
        throw 'Error occurred retry';
    }
  }

  Future<ForgotPasswordResponseModel> confirmSpeakerInvitation(
      String token, String eventId) async {
    var res = await post('speakers/verify_speaker_invitation/$eventId',
        jsonEncode({'confirm_code': token}));
    try {
      return forgotPasswordResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }

  Future<ForgotPasswordResponseModel> confirmCoSpeakerInvitation(
      String token, String talkId) async {
    var res = await post('speakers/verify_co_speaker_invitation/$talkId',
        jsonEncode({'confirm_code': token}));
    try {
      return forgotPasswordResponseModelFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint(e.toString());
      throw 'Something went wrong.';
    }
  }
}

class ApiException implements Exception {
  final int code;
  final String message;

  ApiException(this.code, this.message);

  @override
  String toString() => 'ApiException($code): $message';
}

class UnauthenticatedException extends ApiException {
  UnauthenticatedException(String message) : super(401, message);
}

extension ApiServicesOrganization on ApiServices {
  // ============================================
  // ORGANIZATION MANAGEMENT APIs
  // ============================================

  /// Create a new organization
  Future<CreateOrgResponse> createOrganization(CreateOrgRequest body) async {
    try {
      final headers = await _getHeaders();
      var res = await post(
        'organizations/create',
        jsonEncode(body.toJson()),
        headers: headers,
      );
      return createOrgResponseFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint('createOrganization error: $e');
      rethrow;
    }
  }

  /// Validate subdomain availability
  Future<ValidateSubdomainResponse> validateSubdomain(String subdomain) async {
    try {
      final headers = await _getHeaders();
      var res = await post(
        'organizations/validate-subdomain',
        jsonEncode({'subdomain': subdomain}),
        headers: headers,
      );
      return validateSubdomainResponseFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint('validateSubdomain error: $e');
      rethrow;
    }
  }

  /// Get organization setup information
  Future<OrgSetupInfoResponse> getOrgSetupInfo() async {
    try {
      var res = await get('organizations/setup-info');
      return orgSetupInfoResponseFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrgSetupInfo error: $e');
      rethrow;
    }
  }

  /// Get all organizations
  Future<OrgListResponse> getOrganizations() async {
    try {
      final headers = await _getHeaders();
      var res = await get('organisations', headers: headers);
      return orgListResponseFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrganizations error: $e');
      rethrow;
    }
  }

  /// Get organization by ID
  Future<OrgDetailsResponse> getOrganizationById(int orgId) async {
    try {
      var res = await get('organisations/$orgId');
      return orgDetailsResponseFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrganizationById error: $e');
      rethrow;
    }
  }

  /// Get organization by subdomain
  Future<OrgDetailsResponse> getOrgBySubdomain(String subdomain) async {
    try {
      var res = await get('organisations/subdomain/$subdomain');
      return orgDetailsResponseFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrgBySubdomain error: $e');
      rethrow;
    }
  }

  /// Get organization management details (requires admin token)
  Future<OrgDetailsResponse> getOrgManageDetails(int orgId) async {
    try {
      final headers = await _getHeaders(requiresAdmin: true);
      var res = await get('organisations/$orgId/manage', headers: headers);
      return orgDetailsResponseFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrgManageDetails error: $e');
      rethrow;
    }
  }

  /// Update organization (requires admin token)
  Future<Response> updateOrganization(int orgId, Map<String, dynamic> body) async {
    try {
      final headers = await _getHeaders(requiresAdmin: true);
      return await put(
        'organisations/$orgId/manage',
        jsonEncode(body),
        headers: headers,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('updateOrganization error: $e');
      rethrow;
    }
  }

  // ============================================
  // CURRENCY APIs
  // ============================================

  /// Get supported currencies
  Future<SupportedCurrenciesResponse> getSupportedCurrencies() async {
    try {
      var res = await get('currencies/supported');
      return supportedCurrenciesResponseFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint('getSupportedCurrencies error: $e');
      rethrow;
    }
  }

  /// Validate currency code
  Future<ValidateCurrencyResponse> validateCurrency(String currencyCode) async {
    try {
      var res = await get('currencies/validate/$currencyCode');
      return validateCurrencyResponseFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint('validateCurrency error: $e');
      rethrow;
    }
  }

  /// Format amount in specific currency
  Future<FormatCurrencyResponse> formatCurrency(
    double amount,
    String currency,
  ) async {
    try {
      final headers = await _getHeaders();
      var res = await post(
        'currencies/format',
        jsonEncode({'amount': amount, 'currency': currency}),
        headers: headers,
      );
      return formatCurrencyResponseFromJson(res.bodyString ?? '');
    } catch (e) {
      DebugPrintHelper.debugPrint('formatCurrency error: $e');
      rethrow;
    }
  }

  /// Get organization's default currency
  Future<String> getOrgCurrency(int orgId) async {
    try {
      var res = await get('organizations/$orgId/currency');
      final data = jsonDecode(res.bodyString ?? '{}');
      return data['currency'] ?? 'INR';
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrgCurrency error: $e');
      return 'INR';
    }
  }

  /// Set organization's default currency (requires admin token)
  Future<Response> setOrgCurrency(int orgId, String currency) async {
    try {
      final headers = await _getHeaders(requiresAdmin: true);
      return await put(
        'organizations/$orgId/currency',
        jsonEncode({'currency': currency}),
        headers: headers,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('setOrgCurrency error: $e');
      rethrow;
    }
  }

  /// Get event's currency
  Future<String> getEventCurrency(int eventId) async {
    try {
      var res = await get('events/$eventId/currency');
      final data = jsonDecode(res.bodyString ?? '{}');
      return data['currency'] ?? 'INR';
    } catch (e) {
      DebugPrintHelper.debugPrint('getEventCurrency error: $e');
      return 'INR';
    }
  }

  /// Set event's currency (requires access token)
  Future<Response> setEventCurrency(int eventId, String currency) async {
    try {
      final headers = await _getHeaders();
      return await put(
        'events/$eventId/currency',
        jsonEncode({'currency': currency}),
        headers: headers,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('setEventCurrency error: $e');
      rethrow;
    }
  }
}

/// Extension for Event APIs supporting multi-org and multi-currency
extension ApiServicesEvent on ApiServices {
  /// Create event for an organization (requires admin token)
  Future<Response<Map<String, dynamic>>> createEvent({
    required int orgId,
    required String eventName,
    required String eventDescription,
    required DateTime startDatetime,
    required DateTime endDatetime,
    required String location,
    required String timezone,
    required String currency,
    String? contactEmail,
    String? contactNumber,
    String? eventWebsite,
    String? customUrl,
    int? eventType,
  }) async {
    try {
      final headers = await _getHeaders(requiresAdmin: true);
      final body = {
        'org_id': orgId,
        'event_name': eventName,
        'event_description': eventDescription,
        'start_datetime': startDatetime.toIso8601String(),
        'end_datetime': endDatetime.toIso8601String(),
        'location': location,
        'timezone': timezone,
        'currency': currency,
        if (contactEmail != null) 'contact_email': contactEmail,
        if (contactNumber != null) 'contact_number': contactNumber,
        if (eventWebsite != null) 'event_website': eventWebsite,
        if (customUrl != null) 'event_custom_url': customUrl,
        if (eventType != null) 'event_type': eventType,
      };

      return await post(
        'events',
        jsonEncode(body),
        headers: headers,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('createEvent error: $e');
      rethrow;
    }
  }

  /// Update event (requires admin token)
  Future<Response<Map<String, dynamic>>> updateEvent({
    required int eventId,
    String? eventName,
    String? eventDescription,
    DateTime? startDatetime,
    DateTime? endDatetime,
    String? location,
    String? timezone,
    String? currency,
    String? contactEmail,
    String? contactNumber,
    String? eventWebsite,
    String? customUrl,
    int? eventStatus,
  }) async {
    try {
      final headers = await _getHeaders(requiresAdmin: true);
      final body = <String, dynamic>{};
      
      if (eventName != null) body['event_name'] = eventName;
      if (eventDescription != null) body['event_description'] = eventDescription;
      if (startDatetime != null) body['start_datetime'] = startDatetime.toIso8601String();
      if (endDatetime != null) body['end_datetime'] = endDatetime.toIso8601String();
      if (location != null) body['location'] = location;
      if (timezone != null) body['timezone'] = timezone;
      if (currency != null) body['currency'] = currency;
      if (contactEmail != null) body['contact_email'] = contactEmail;
      if (contactNumber != null) body['contact_number'] = contactNumber;
      if (eventWebsite != null) body['event_website'] = eventWebsite;
      if (customUrl != null) body['event_custom_url'] = customUrl;
      if (eventStatus != null) body['event_status'] = eventStatus;

      return await put(
        'events/$eventId',
        jsonEncode(body),
        headers: headers,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('updateEvent error: $e');
      rethrow;
    }
  }

  /// Get events for an organization
  Future<Response<List<EventInfo>>> getOrgEvents(int orgId) async {
    try {
      final headers = await _getHeaders();
      final response = await get(
        'organizations/$orgId/events',
        headers: headers,
      );
      
      if (response.statusCode == 200 && response.body != null) {
        final data = response.body as Map<String, dynamic>;
        final events = (data['events'] as List?)
            ?.map((e) => EventInfo.fromJson(e as Map<String, dynamic>))
            .toList() ?? [];
        
        return Response(
          statusCode: 200,
          body: events,
        );
      }
      
      return Response(
        statusCode: response.statusCode,
        body: [],
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrgEvents error: $e');
      return Response(statusCode: 500, body: []);
    }
  }

  /// Get all events (optionally filtered by organization)
  Future<Response<List<EventInfo>>> getAllEvents({int? orgId}) async {
    try {
      final headers = await _getHeaders();
      final queryParams = orgId != null ? '?org_id=$orgId' : '';
      
      final response = await get(
        'events$queryParams',
        headers: headers,
      );
      
      if (response.statusCode == 200 && response.body != null) {
        final data = response.body as Map<String, dynamic>;
        final events = (data['events'] as List?)
            ?.map((e) => EventInfo.fromJson(e as Map<String, dynamic>))
            .toList() ?? [];
        
        return Response(
          statusCode: 200,
          body: events,
        );
      }
      
      return Response(
        statusCode: response.statusCode,
        body: [],
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('getAllEvents error: $e');
      return Response(statusCode: 500, body: []);
    }
  }

  /// Delete event (requires admin token)
  Future<Response> deleteEvent(int eventId) async {
    try {
      final headers = await _getHeaders(requiresAdmin: true);
      return await delete(
        'events/$eventId',
        headers: headers,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('deleteEvent error: $e');
      rethrow;
    }
  }

  /// Get event by custom URL
  Future<Response<EventInfo?>> getEventByCustomUrl(String customUrl) async {
    try {
      final response = await get('events/url/$customUrl');
      
      if (response.statusCode == 200 && response.body != null) {
        final data = response.body as Map<String, dynamic>;
        final event = EventInfo.fromJson(data['event']);
        
        return Response(
          statusCode: 200,
          body: event,
        );
      }
      
      return Response(
        statusCode: response.statusCode,
        body: null,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('getEventByCustomUrl error: $e');
      return Response(statusCode: 500, body: null);
    }
  }

  /// Get event statistics (requires admin token)
  Future<Response<Map<String, dynamic>>> getEventStats(int eventId) async {
    try {
      final headers = await _getHeaders(requiresAdmin: true);
      return await get(
        'events/$eventId/stats',
        headers: headers,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('getEventStats error: $e');
      rethrow;
    }
  }

  /// Update event status (requires admin token)
  Future<Response> updateEventStatus(int eventId, int status) async {
    try {
      final headers = await _getHeaders(requiresAdmin: true);
      return await patch(
        'events/$eventId/status',
        jsonEncode({'event_status': status}),
        headers: headers,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('updateEventStatus error: $e');
      rethrow;
    }
  }
}

/// Extension for Organization Subdomain-Based APIs (/org/*)
/// These APIs require subdomain context (e.g., acme.eventum.com)
extension ApiServicesOrgSubdomain on ApiServices {
  
  // ============================================
  // ORGANIZATION SUBDOMAIN APIs (/org/*)
  // ============================================
  
  /// Get all events for current organization (subdomain-based)
  Future<Response<List<EventInfo>>> getOrgSubdomainEvents({
    String? status,
    int? page,
    int? limit,
  }) async {
    try {
      final headers = await _getHeaders();
      var queryParams = <String>[];
      if (status != null) queryParams.add('status=$status');
      if (page != null) queryParams.add('page=$page');
      if (limit != null) queryParams.add('limit=$limit');
      
      final query = queryParams.isEmpty ? '' : '?${queryParams.join('&')}';
      final response = await get('org/events$query', headers: headers);
      
      if (response.statusCode == 200 && response.body != null) {
        final data = response.body as Map<String, dynamic>;
        final events = (data['data'] as List?)
            ?.map((e) => EventInfo.fromJson(e as Map<String, dynamic>))
            .toList() ?? [];
        
        return Response(statusCode: 200, body: events);
      }
      
      return Response(statusCode: response.statusCode, body: []);
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrgSubdomainEvents error: $e');
      return Response(statusCode: 500, body: []);
    }
  }
  
  /// Create event for organization (subdomain-based)
  Future<Response<Map<String, dynamic>>> createOrgEvent({
    required String eventName,
    required String eventDescription,
    required String location,
    required DateTime startDatetime,
    required DateTime endDatetime,
    int? eventType,
    String? eventWebsite,
    String? timezone,
    String? organizedBy,
    String? eventCustomUrl,
    String? contactEmail,
    String? contactNumber,
    String? eventImage,
  }) async {
    try {
      final headers = await _getHeaders();
      final body = {
        'event_name': eventName,
        'event_description': eventDescription,
        'location': location,
        'start_datetime': startDatetime.toIso8601String(),
        'end_datetime': endDatetime.toIso8601String(),
        if (eventType != null) 'event_type': eventType,
        if (eventWebsite != null) 'event_website': eventWebsite,
        if (timezone != null) 'timezone': timezone,
        if (organizedBy != null) 'organized_by': organizedBy,
        if (eventCustomUrl != null) 'event_custom_url': eventCustomUrl,
        if (contactEmail != null) 'contact_email': contactEmail,
        if (contactNumber != null) 'contact_number': contactNumber,
        if (eventImage != null) 'event_image': eventImage,
      };

      return await post('org/events', jsonEncode(body), headers: headers);
    } catch (e) {
      DebugPrintHelper.debugPrint('createOrgEvent error: $e');
      rethrow;
    }
  }
  
  /// Get specific event details (subdomain-based)
  Future<Response<Map<String, dynamic>>> getOrgEventDetails(int eventId) async {
    try {
      final response = await get('org/events/$eventId');
      return Response(
        statusCode: response.statusCode,
        body: response.body is Map<String, dynamic> ? response.body as Map<String, dynamic> : {},
        statusText: response.statusText,
      );
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrgEventDetails error: $e');
      rethrow;
    }
  }
  
  /// Update event details (subdomain-based)
  Future<Response<Map<String, dynamic>>> updateOrgEvent({
    required int eventId,
    String? eventName,
    String? eventDescription,
    String? location,
    DateTime? startDatetime,
    DateTime? endDatetime,
    int? eventType,
    String? eventWebsite,
    String? timezone,
    String? organizedBy,
    String? eventCustomUrl,
    String? contactEmail,
    String? contactNumber,
    String? eventImage,
    int? eventStatus,
  }) async {
    try {
      final headers = await _getHeaders();
      final body = <String, dynamic>{};
      
      if (eventName != null) body['event_name'] = eventName;
      if (eventDescription != null) body['event_description'] = eventDescription;
      if (location != null) body['location'] = location;
      if (startDatetime != null) body['start_datetime'] = startDatetime.toIso8601String();
      if (endDatetime != null) body['end_datetime'] = endDatetime.toIso8601String();
      if (eventType != null) body['event_type'] = eventType;
      if (eventWebsite != null) body['event_website'] = eventWebsite;
      if (timezone != null) body['timezone'] = timezone;
      if (organizedBy != null) body['organized_by'] = organizedBy;
      if (eventCustomUrl != null) body['event_custom_url'] = eventCustomUrl;
      if (contactEmail != null) body['contact_email'] = contactEmail;
      if (contactNumber != null) body['contact_number'] = contactNumber;
      if (eventImage != null) body['event_image'] = eventImage;
      if (eventStatus != null) body['event_status'] = eventStatus;

      return await put('org/events/$eventId', jsonEncode(body), headers: headers);
    } catch (e) {
      DebugPrintHelper.debugPrint('updateOrgEvent error: $e');
      rethrow;
    }
  }
  
  /// Delete/deactivate event (subdomain-based)
  Future<Response> deleteOrgEvent(int eventId) async {
    try {
      final headers = await _getHeaders();
      return await delete('org/events/$eventId', headers: headers);
    } catch (e) {
      DebugPrintHelper.debugPrint('deleteOrgEvent error: $e');
      rethrow;
    }
  }
  
  /// Get organization dashboard statistics
  Future<Response<Map<String, dynamic>>> getOrgDashboardStats({
    String? startDate,
    String? endDate,
  }) async {
    try {
      final headers = await _getHeaders();
      var queryParams = <String>[];
      if (startDate != null) queryParams.add('startDate=$startDate');
      if (endDate != null) queryParams.add('endDate=$endDate');
      
      final query = queryParams.isEmpty ? '' : '?${queryParams.join('&')}';
      return await get('org/dashboard/stats$query', headers: headers);
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrgDashboardStats error: $e');
      rethrow;
    }
  }
  
  /// Get comprehensive organization dashboard
  Future<Response<Map<String, dynamic>>> getOrgDashboard() async {
    try {
      final headers = await _getHeaders();
      return await get('org/dashboard', headers: headers);
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrgDashboard error: $e');
      rethrow;
    }
  }
  
  /// Get organization settings
  Future<Response<Map<String, dynamic>>> getOrgSettings() async {
    try {
      final headers = await _getHeaders();
      return await get('org/settings', headers: headers);
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrgSettings error: $e');
      rethrow;
    }
  }
  
  /// Update organization settings
  Future<Response<Map<String, dynamic>>> updateOrgSettings({
    String? name,
    String? logoUrl,
    String? primaryColor,
    String? secondaryColor,
    String? contactEmail,
    String? contactPhone,
    String? address,
    String? timezone,
    String? currency,
    String? language,
  }) async {
    try {
      final headers = await _getHeaders();
      final body = <String, dynamic>{};
      
      if (name != null) body['name'] = name;
      if (logoUrl != null) body['logo_url'] = logoUrl;
      if (primaryColor != null) body['primary_color'] = primaryColor;
      if (secondaryColor != null) body['secondary_color'] = secondaryColor;
      if (contactEmail != null) body['contact_email'] = contactEmail;
      if (contactPhone != null) body['contact_phone'] = contactPhone;
      if (address != null) body['address'] = address;
      if (timezone != null) body['timezone'] = timezone;
      if (currency != null) body['currency'] = currency;
      if (language != null) body['language'] = language;

      return await put('org/settings', jsonEncode(body), headers: headers);
    } catch (e) {
      DebugPrintHelper.debugPrint('updateOrgSettings error: $e');
      rethrow;
    }
  }
  
  /// Get public events for organization
  Future<Response<List<EventInfo>>> getOrgPublicEvents({
    int? limit,
    int? offset,
  }) async {
    try {
      var queryParams = <String>[];
      if (limit != null) queryParams.add('limit=$limit');
      if (offset != null) queryParams.add('offset=$offset');
      
      final query = queryParams.isEmpty ? '' : '?${queryParams.join('&')}';
      final response = await get('org/events/public$query');
      
      if (response.statusCode == 200 && response.body != null) {
        final data = response.body as Map<String, dynamic>;
        final events = (data['data'] as List?)
            ?.map((e) => EventInfo.fromJson(e as Map<String, dynamic>))
            .toList() ?? [];
        
        return Response(statusCode: 200, body: events);
      }
      
      return Response(statusCode: response.statusCode, body: []);
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrgPublicEvents error: $e');
      return Response(statusCode: 500, body: []);
    }
  }
  
  /// Get event analytics for organization
  Future<Response<Map<String, dynamic>>> getOrgEventAnalytics({
    int? eventId,
    String? startDate,
    String? endDate,
  }) async {
    try {
      final headers = await _getHeaders();
      var queryParams = <String>[];
      if (eventId != null) queryParams.add('eventId=$eventId');
      if (startDate != null) queryParams.add('startDate=$startDate');
      if (endDate != null) queryParams.add('endDate=$endDate');
      
      final query = queryParams.isEmpty ? '' : '?${queryParams.join('&')}';
      return await get('org/events/analytics$query', headers: headers);
    } catch (e) {
      DebugPrintHelper.debugPrint('getOrgEventAnalytics error: $e');
      rethrow;
    }
  }
  
  /// Bulk create events
  Future<Response<Map<String, dynamic>>> bulkCreateEvents({
    required List<Map<String, dynamic>> events,
  }) async {
    try {
      final headers = await _getHeaders();
      final body = {'events': events};
      
      return await post('org/events/bulk', jsonEncode(body), headers: headers);
    } catch (e) {
      DebugPrintHelper.debugPrint('bulkCreateEvents error: $e');
      rethrow;
    }
  }
  
  /// Get event templates
  Future<Response<List<Map<String, dynamic>>>> getEventTemplates() async {
    try {
      final response = await get('org/events/templates');
      
      if (response.statusCode == 200 && response.body != null) {
        final data = response.body as Map<String, dynamic>;
        final templates = (data['data'] as List?)
            ?.map((e) => e as Map<String, dynamic>)
            .toList() ?? [];
        
        return Response(statusCode: 200, body: templates);
      }
      
      return Response(statusCode: response.statusCode, body: []);
    } catch (e) {
      DebugPrintHelper.debugPrint('getEventTemplates error: $e');
      return Response(statusCode: 500, body: []);
    }
  }
  
  /// Export organization events
  Future<Response<dynamic>> exportOrgEvents({
    required String format, // 'csv' or 'json'
    String? startDate,
    String? endDate,
  }) async {
    try {
      final headers = await _getHeaders();
      var queryParams = ['format=$format'];
      if (startDate != null) queryParams.add('startDate=$startDate');
      if (endDate != null) queryParams.add('endDate=$endDate');
      
      final query = '?${queryParams.join('&')}';
      return await get('org/events/export$query', headers: headers);
    } catch (e) {
      DebugPrintHelper.debugPrint('exportOrgEvents error: $e');
      rethrow;
    }
  }
}
