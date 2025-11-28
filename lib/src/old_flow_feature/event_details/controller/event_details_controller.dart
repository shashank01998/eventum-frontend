import 'dart:async';

import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/utils/console_log_helper.dart';
import 'package:eventum_app/src/core/extension/email_extension.dart';
import 'package:eventum_app/src/core/helper/debug_print_helper.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:eventum_app/src/core/response_model/create_payment_respnose_model.dart';
import 'package:eventum_app/src/core/response_model/event_details_response_model.dart';
import 'package:eventum_app/src/core/response_model/generated_ticket_response_model.dart';
import 'package:eventum_app/src/core/response_model/get_started_response_model.dart';
import 'package:eventum_app/src/core/response_model/gst_model.dart';
import 'package:eventum_app/src/core/response_model/validate_coupon_response_model.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/create_discount_code/controller/create_discount_code_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:flutter_inappwebview/flutter_inappwebview.dart';  // Disabled - causes web crash
import 'package:intl/intl.dart';

class EventDetailsController extends GetxController {
  final apiServices = Get.put(ApiServices());
  EventDetailsResponseModel? eventDetailsResponseModel;
  GetStartedResponseModel? getStartedResponseModel;
  ValidateCouponResponseModel? couponResponseModel;
  final pageController = PageController();
  bool isLoading = false;
  var isError = "";
  Ticket? selectedTicket;
  List<AddOn> addOns = [];
  
  /// Current event ID - can be changed dynamically for multi-tenant support
  String currentEventId = '3'; // Default to Event ID 3 (exists in remote DB)
  bool hasLoadedFromOrg = false;
  bool gstSwitch = false;
  bool isValidatingCoupon = false;
  bool generatedTicketLoading = true;
  bool showCreatePaymentLoading = false;
  String couponCode = '';
  bool isCouponApplied = false;
  GSTModel? gstModel;
  bool privatePage = false;

  @override
  void onInit() {
    super.onInit();
    getEventDetails();
  }

  /// Set the event ID dynamically (for multi-tenant switching)
  void setEventId(String eventId) {
    currentEventId = eventId;
    getEventDetails();
  }

  void moveToNextPage({Ticket? selectedTicket, List<AddOn>? addOns}) async {
    if (selectedTicket != null) {
      this.addOns = addOns ?? [];
      selectedTicket.attendeeDetails.clear();
      this.selectedTicket = selectedTicket;
      selectedTicket.attendeeDetails.length =
          selectedTicket.selectedTicketCount ?? 0;
    }
    await Future.delayed(const Duration(microseconds: 1000));
    pageController.nextPage(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void moveToPreviousPage() {
    removeCoupon();
    pageController.previousPage(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  final List<String> removeTicketList = [
    '24',
    '25',
    '26',
    '27',
    '28',
    '33',
    /*'32',*/
    /*'33'*/
  ]; //['27', '28', '29', '30', '31', '32'];
  // New order to be applied
 // List<int> _newOrder = [3, 2, 1, 0]; // New order indices

  /*Api calls*/
  /// Fetch event details WITH organization data in a single optimized API call
  /// Load event details with organization data (multi-tenant aware)
  /// Falls back gracefully if organization API is unavailable
  Future<void> getEventDetails([String? eventId]) async {
    // Use provided eventId, or fall back to currentEventId (default '1')
    final idToFetch = eventId ?? currentEventId;
    
    isLoading = true;
    update();
    
    try {
      // Browser console logs
      ConsoleLogHelper.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      ConsoleLogHelper.log('🔄 LOADING EVENT ID: $idToFetch');
      ConsoleLogHelper.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      
      DebugPrintHelper.debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      DebugPrintHelper.debugPrint('🔄 LOADING EVENT ID: $idToFetch');
      DebugPrintHelper.debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      
      // NOTE: Multi-tenant organization APIs not available on remote server
      // Skip organization fetching and go directly to standard event loading
      
      // STRATEGY 1: Use standard event API (organization APIs not seeded on remote server)
      try {
        ConsoleLogHelper.log('📡 API REQUEST: GET /events/$idToFetch/with-org');
        DebugPrintHelper.debugPrint('📡 Attempting: GET /events/$idToFetch/with-org');
        
        final response = await apiServices.getEventWithOrganization(idToFetch);
        
        // Log to browser console
        ConsoleLogHelper.log('📥 Response Status: ${response.statusCode}');
        ConsoleLogHelper.log('📥 Response Body:');
        ConsoleLogHelper.log('${response.body}');
        
        DebugPrintHelper.debugPrint('📥 Response Status: ${response.statusCode}');
        DebugPrintHelper.debugPrint('📥 Response Body: ${response.body}');
        
        if (response.statusCode == 200 && response.body?['status'] == true) {
          final eventData = response.body!['data'];
          
          ConsoleLogHelper.log('✅ SUCCESS: Loaded event WITH organization data');
          DebugPrintHelper.debugPrint('✅ SUCCESS: Loaded event WITH organization data');
          
          // Store organization context if available
          if (eventData != null && eventData['organization'] != null) {
            final orgData = eventData['organization'];
            
            ConsoleLogHelper.log('🏢 Organization: ${orgData['name']}');
            ConsoleLogHelper.log('💰 Currency: ${orgData['currency']}');
            ConsoleLogHelper.log('🌍 Timezone: ${orgData['timezone']}');
            ConsoleLogHelper.log('🎨 Primary Color: ${orgData['primary_color']}');
            ConsoleLogHelper.log('🔗 Subdomain: ${orgData['subdomain']}');
            
            DebugPrintHelper.debugPrint('🏢 Organization: ${orgData['name']}');
            DebugPrintHelper.debugPrint('💰 Currency: ${orgData['currency']}');
            DebugPrintHelper.debugPrint('🌍 Timezone: ${orgData['timezone']}');
            DebugPrintHelper.debugPrint('🎨 Primary Color: ${orgData['primary_color']}');
            DebugPrintHelper.debugPrint('🔗 Subdomain: ${orgData['subdomain']}');
            
            // TODO: Store organization in GetX state for app-wide access
            // Get.find<OrgContextHelper>().setOrgContextFromNew(orgData);
          } else {
            ConsoleLogHelper.log('⚠️ WARNING: No organization data in response');
            DebugPrintHelper.debugPrint('⚠️ WARNING: No organization data in response');
          }
          
          // Still use old API for event details (backward compatible)
          ConsoleLogHelper.log('📡 Loading full event details: GET /events/info/$idToFetch');
          DebugPrintHelper.debugPrint('📡 Loading full event details: GET /events/info/$idToFetch');
          
          eventDetailsResponseModel = await apiServices.getEventDetails(idToFetch);
          
          ConsoleLogHelper.log('✅ Event details loaded successfully');
          DebugPrintHelper.debugPrint('✅ Event details loaded successfully');
        } else {
          ConsoleLogHelper.log('❌ FAILED: Organization API returned non-success');
          ConsoleLogHelper.log('   Status Code: ${response.statusCode}');
          ConsoleLogHelper.log('   Status: ${response.body?['status']}');
          ConsoleLogHelper.log('   Message: ${response.body?['message']}');
          ConsoleLogHelper.log('   Full Response: ${response.body}');
          
          DebugPrintHelper.debugPrint('❌ FAILED: Organization API returned non-success');
          DebugPrintHelper.debugPrint('   Status Code: ${response.statusCode}');
          DebugPrintHelper.debugPrint('   Status: ${response.body?['status']}');
          DebugPrintHelper.debugPrint('   Message: ${response.body?['message']}');
          
          throw Exception('Organization API returned status code ${response.statusCode}');
        }
      } catch (orgError, stackTrace) {
        // FALLBACK: Use standard event API without organization
        ConsoleLogHelper.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
        ConsoleLogHelper.log('⚠️ FALLBACK MODE ACTIVATED');
        ConsoleLogHelper.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
        ConsoleLogHelper.log('❌ Organization API Error:');
        ConsoleLogHelper.log('   Type: ${orgError.runtimeType}');
        ConsoleLogHelper.log('   Message: $orgError');
        ConsoleLogHelper.log('   Stack trace (first 3 lines):');
        ConsoleLogHelper.log('${stackTrace.toString().split('\n').take(3).join('\n')}');
        
        DebugPrintHelper.debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
        DebugPrintHelper.debugPrint('⚠️ FALLBACK MODE ACTIVATED');
        DebugPrintHelper.debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
        DebugPrintHelper.debugPrint('❌ Organization API Error:');
        DebugPrintHelper.debugPrint('   Type: ${orgError.runtimeType}');
        DebugPrintHelper.debugPrint('   Message: $orgError');
        DebugPrintHelper.debugPrint('   Stack: ${stackTrace.toString().split('\n').take(3).join('\n')}');
        
        ConsoleLogHelper.log('📡 Using fallback API: GET /events/info/$idToFetch');
        DebugPrintHelper.debugPrint('📡 Using fallback: GET /events/info/$idToFetch');
        
        eventDetailsResponseModel = await apiServices.getEventDetails(idToFetch);
        
        ConsoleLogHelper.log('✅ Loaded event WITHOUT organization data (fallback successful)');
        DebugPrintHelper.debugPrint('✅ Loaded event WITHOUT organization data (fallback successful)');
      }
      
      ConsoleLogHelper.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      ConsoleLogHelper.log('✅ EVENT LOADING COMPLETE');
      ConsoleLogHelper.log('   Event ID: $idToFetch');
      ConsoleLogHelper.log('   Event Name: ${eventDetailsResponseModel?.eventInfo.eventName ?? "N/A"}');
      ConsoleLogHelper.log('   Tickets Available: ${eventDetailsResponseModel?.eventPackageTickets[0].tickets.length ?? 0}');
      ConsoleLogHelper.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      
      DebugPrintHelper.debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      DebugPrintHelper.debugPrint('✅ EVENT LOADING COMPLETE');
      DebugPrintHelper.debugPrint('   Event ID: $idToFetch');
      DebugPrintHelper.debugPrint('   Event Name: ${eventDetailsResponseModel?.eventInfo.eventName ?? "N/A"}');
      DebugPrintHelper.debugPrint('   Tickets Available: ${eventDetailsResponseModel?.eventPackageTickets[0].tickets.length ?? 0}');
      DebugPrintHelper.debugPrint('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      
      // Set up discount code controller
      final createDiscountCodeController =
          Get.find<CreateDiscountCodeController>();
      createDiscountCodeController.discountCodeModel.value.eventId = int.tryParse(idToFetch) ?? 3;
      createDiscountCodeController.discountCodeModel.value.packageId =
          eventDetailsResponseModel?.eventPackages[0].packageId ?? 7;

      for (int i = 0; i < removeTicketList.length; i++) {
        try {
          eventDetailsResponseModel?.eventPackageTickets[0].tickets.removeWhere(
              (element) => element.ticketId.toString() == removeTicketList[i]);
        } catch (e) {}
      }
      /*List<Ticket> l = _reorderListByOrder(
          eventDetailsResponseModel?.eventPackageTickets[0].tickets ?? [],
          _newOrder);
      eventDetailsResponseModel?.eventPackageTickets[0].tickets = l;*/

      /*eventDetailsResponseModel?.eventPackageTickets[0].tickets
          .removeWhere((element) {
        return element.ticketId < 35;
      });*/
      /*eventDetailsResponseModel?.eventPackageTickets[0].tickets
          .forEach((element) {
        if (element.ticketId == 25) {
          element.ticketName = 'Two Day Access Pass';
          element.ticketDescription = '17th and 18th of SEP';
        }
        if (element.ticketId == 33) {
          element.ticketDescription = '18th SEP';
        }
        if (element.ticketId == 29) {
          element.ticketName = 'Four Day All Access Pass';
        }
        if (element.ticketId == 28) {
          element.ticketName = 'Three Day Access Pass';
        }
        if (element.ticketId == 33) {
          element.ticketName = 'One Day Access Pass';
        }
        if(privatePage) {
          element.validTill =
              DateFormat('yyyy-MM-ddTHH:mm').parse('2024-09-9T23:59:59');
        }
      });*/
      /*eventDetailsResponseModel?.eventPackageTickets[0].tickets
              .firstWhereOrNull((element) => element.ticketId == 27)!
              .validTill =
          DateFormat('yyyy-MM-ddTHH:mm').parse('2024-07-17T23:59:59');*/
    } catch (e) {
      isError = e.toString();
    }

    isLoading = false;
    update();
  }

  List<Ticket> _reorderListByOrder(List<Ticket> list, List<int> order) {
    List<Ticket> reorderedList = List<Ticket>.from(list);
    for (int i = 0; i < order.length; i++) {
      reorderedList[i] = list[order[i]];
    }
    return reorderedList;
  }

  bool getStartedLoading = false;

  Future<void> getStarted(
      {bool? isBillForOrg,
      String? orgName,
      String? gstNumber,
      String? address}) async {
    try {
      getStartedLoading = true;
      update();
      Map<String, dynamic> body = {
        'event_id': 3,
        "package_id": selectedTicket?.packageId ?? '',
        "ticket_id": selectedTicket?.ticketId ?? '',
        "is_bill_for_org": isBillForOrg ?? false,
        "billing_org_name": orgName ?? '',
        "billing_gst_number": gstNumber ?? '',
        "billing_address": address ?? '',
        "attendees_details":
            selectedTicket!.attendeeDetails.map((e) => e!.toJson()).toList()
      };
      getStartedResponseModel = await apiServices.getStarted(body);
      getStartedLoading = false;
    } catch (e) {
      getStartedLoading = false;
    }
    update();
  }

  Future<CreatePaymentResponseModel?> createPaymentApiCall() async {
    try {
      return await apiServices
          .createPayment(getStartedResponseModel?.bookingUniqueCode ?? '', {
        "is_coupon_applied": isCouponApplied,
        "coupon_code": couponCode,
      });
    } catch (e) {}
    return null;
  }

  Future<ValidateCouponResponseModel?> validateCouponCode(
      String couponCode) async {
    couponResponseModel = null;
    try {
      isValidatingCoupon = true;
      update();
      ValidateCouponResponseModel response =
          await apiServices.validateCouponCode(
              getStartedResponseModel?.bookingUniqueCode ?? '', couponCode);
      isValidatingCoupon = false;
      couponResponseModel = response;
      if (couponResponseModel?.status ?? false) {
        isCouponApplied = true;
        this.couponCode = couponCode;
      }
      update();
      return response;
    } catch (e) {
      isValidatingCoupon = false;
    }
    update();
    return null;
  }

  GeneratedTicketResponseModel? generatedTicketResponseModel;

  Future<void> getGeneratedTicket(String bookingUniqueCode) async {
    try {
      if (!generatedTicketLoading) {
        generatedTicketResponseModel = null;
        generatedTicketLoading = true;
        update();
      }
      generatedTicketResponseModel = await apiServices.getGeneratedTicket(
          /*'EL6OA5LWTA2'*/
          // getStartedResponseModel?.bookingUniqueCode ?? '',
          bookingUniqueCode);
      LaunchUrlHelper.launch(
          '${Config.pdfUrl.replaceAll("#", "")}${generatedTicketResponseModel?.bookingDetails?.ticketNumber ?? ''}_TICKET');
    } catch (e) {
      SnackBarHelper()
          .showSnackBar('Something went wrong. Please try after sometime.');
    }

    // LaunchUrlHelper.launch(
    //     'https://uxi24.goeventum.com/download/UXI_${generatedTicketResponseModel?.bookingDetails?.ticketNumber ?? ''}_TICKET.pdf.pdf');
    generatedTicketLoading = false;
    update();
  }

  bool isSold(Ticket ticket) {
    return DateTime.now().isAfter(ticket.validTill);
  }

  /*Api calls end*/

  int getNetworkingQty() {
    int qty = 0;
    selectedTicket!.attendeeDetails.forEach((element) {
      if (element?.networkingCheck ?? false) {
        qty = qty + 1;
      }
    });
    return qty;
  }

  int getDaysToShow({Ticket? ticket, DateTime? start, DateTime? end}) {
    return _daysBetweenDates(start ?? ticket?.ticketStartDate ?? DateTime.now(),
        end ?? ticket?.ticketEndDate ?? DateTime.now());
  }

  String formatDateWithSuffix(DateTime date) {
    final day = date.day;
    final suffix = day >= 11 && day <= 13
        ? 'th'
        : {1: 'st', 2: 'nd', 3: 'rd'}.containsKey(day % 10)
            ? {1: 'st', 2: 'nd', 3: 'rd'}[day % 10]
            : 'th';
    return "${date.day}$suffix";
  }

  String getDescriptionDateText(Ticket ticket) {
    int days = getDaysToShow(ticket: ticket);
    String dsc = '';
    switch (days) {
      case 1:
        dsc =
            '${formatDateWithSuffix(ticket.ticketStartDate)} ${DateFormat('MMM').format(ticket.ticketStartDate).toUpperCase()}';
        break;
      case 2:
        dsc =
            '${formatDateWithSuffix(ticket.ticketStartDate)} and ${formatDateWithSuffix(ticket.ticketEndDate)} of ${DateFormat('MMM').format(ticket.ticketEndDate).toUpperCase()}';
        break;
      case 3:
        dsc =
            '${formatDateWithSuffix(ticket.ticketStartDate)}, ${formatDateWithSuffix(ticket.ticketStartDate.add(const Duration(days: 1)))} and ${formatDateWithSuffix(ticket.ticketEndDate)} of ${DateFormat('MMM').format(ticket.ticketEndDate).toUpperCase()}';
        break;
      default:
        dsc =
            '${formatDateWithSuffix(ticket.ticketStartDate)} - ${formatDateWithSuffix(ticket.ticketEndDate)} of ${DateFormat('MMM').format(ticket.ticketEndDate).toUpperCase()}';
        break;
    }
    return dsc;
  }

  String getDescriptionDateTextStr(DateTime start, DateTime end) {
    int days = getDaysToShow(start: start, end: end);
    String dsc = '';
    switch (days) {
      case 1:
        dsc =
            '${formatDateWithSuffix(start)} ${DateFormat('MMM').format(start).toUpperCase()}';
        break;
      case 2:
        dsc =
            '${formatDateWithSuffix(start)} and ${formatDateWithSuffix(end)} of ${DateFormat('MMM').format(end).toUpperCase()}';
        break;
      case 3:
        dsc =
            '${formatDateWithSuffix(start)}, ${formatDateWithSuffix(start.add(const Duration(days: 1)))} and ${formatDateWithSuffix(end)} of ${DateFormat('MMM').format(end).toUpperCase()}';
        break;
      default:
        dsc =
            '${formatDateWithSuffix(start)} - ${formatDateWithSuffix(end)} of ${DateFormat('MMM').format(end).toUpperCase()}';
        break;
    }
    return dsc;
  }

  String getTicketDateStr(DateTime start, DateTime end) {
    return '${formatDateWithSuffix(start)} to ${formatDateWithSuffix(end)} ${DateFormat('MMM').format(end).toUpperCase()}';
  }

  int _daysBetweenDates(DateTime startDate, DateTime endDate) {
    // Calculate the difference between the two dates
    Duration difference = endDate.difference(startDate);
    // Return the number of days (absolute value)
    return difference.inDays + 1;
  }

  void removeCoupon() {
    couponResponseModel = null;
    isCouponApplied = false;
    couponCode = '';
    update();
  }

  bool isFormValidated() {
    bool validated = false;
    for (int i = 0; i < (selectedTicket?.attendeeDetails.length ?? 0); i++) {
      if (selectedTicket?.attendeeDetails[i] == null) {
        validated = false;
        break;
      } else if (selectedTicket?.attendeeDetails[i]?.validated ?? false) {
        validated = true;
      } else {
        validated = false;
        break;
      }
    }
    return validated;
  }

  String? validateFirstName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter first name.';
    } else if (value.length < 3) {
      return 'Invalid name.';
    }
    return null;
  }

  String? validateLastName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter last name.';
    } else if (value.length < 3) {
      return 'Invalid name.';
    }
    return null;
  }

  String? validateCity(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter City.';
    } else if (value.length < 2) {
      return 'Invalid city name.';
    }
    return null;
  }

  String? validateCountry(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select country.';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter email.';
    } else if (!value.isValidEmail()) {
      return 'Enter valid email.';
    }
    return null;
  }

  String? validatePhoneNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter mobile number.';
    }
    return null;
  }

  String? validateTShirtSize(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select T-Shirt size.';
    }
    return null;
  }

  String? validateExperience(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select Years of experience.';
    }
    return null;
  }

  String? validateGender(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select gender.';
    }
    return null;
  }

  String? validateDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select date.';
    }
    return null;
  }

  String? validateAddress(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter address.';
    }
    return null;
  }

  String? validateOrganization(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter organization name.';
    }
    return null;
  }

  String? validateOrganizationAddress(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter organization address name.';
    }
    return null;
  }

  String? validateGST(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter gst number.';
    }
    return null;
  }

  String? validateIndustry(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter industry.';
    }
    return null;
  }

  double getSubtotal() {
    double price = ((selectedTicket?.price ?? 1) *
            (selectedTicket?.selectedTicketCount ?? 1))
        .toDouble();

    selectedTicket?.attendeeDetails.forEach((element) {
      if (element?.networkingCheck ?? false) {
        price = price + addOns.first.price;
      }
    });

    return price;
  }

  double getGst({double? price}) {
    double discountAmount = 0;
    if (couponResponseModel != null && (couponResponseModel?.status ?? false)) {
      discountAmount = couponResponseModel?.totalDiscounted ?? 0;
    }
    double gst = 0;
    if (price == null) {
      gst = ((getSubtotal() - discountAmount) *
          ((selectedTicket?.gst ?? 1) / 100));
    } else {
      gst = (price * ((selectedTicket?.gst ?? 1) / 100));
    }

    return gst;
  }

  double getGatewayFee() {
    double discountAmount = 0;
    if (couponResponseModel != null && (couponResponseModel?.status ?? false)) {
      discountAmount = couponResponseModel?.totalDiscounted ?? 0;
    }
    double gateWayFee = (((getSubtotal() - discountAmount) + getGst()) *
        ((selectedTicket?.gatewayCharges ?? 1) / 100));
    return gateWayFee;
  }

  double getTotal() {
    double discountAmount = 0;
    if (couponResponseModel != null && (couponResponseModel?.status ?? false)) {
      discountAmount = couponResponseModel?.totalDiscounted ?? 0;
    }
    double total =
        (getSubtotal() - discountAmount) + getGst() + getGatewayFee();
    return total;
  }

  double getActualPriceToShow(Ticket ticket) {
    return (ticket.actualPrice * ticket.minPersonsPerTicket).toDouble();
  }

  double getPriceToShow(Ticket ticket) {
    return (ticket.price * ticket.minPersonsPerTicket).toDouble();
  }

  double getGstToShow(Ticket ticket) {
    double gst = (getPriceToShow(ticket) * ((ticket.gst) / 100));
    return gst;
  }

  double getDiscountPercentageToShow(Ticket ticket) {
    return _calculateDiscountPercentage(
        getActualPriceToShow(ticket), getPriceToShow(ticket));
  }

  double _calculateDiscountPercentage(
      double originalPrice, double discountedPrice) {
    double discount = ((originalPrice - discountedPrice) / originalPrice) * 100;
    return discount;
  }

  String closesOn(Ticket ticket) {
    String date = DateFormat('dd MMM, yyyy').format(ticket.validTill);
    return 'Closes on $date';
  }

  void placeOrderDialog(BuildContext context, String url) {
    // InAppWebViewController? webViewController;  // Disabled with flutter_inappwebview
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            backgroundColor: Colors.white,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Sizes.p16),
            ),
            child: SizedBox(
              width: 450,
              child: Center(
                child: Text('Payment feature temporarily disabled'),
              ),
              // TODO: Re-enable InAppWebView when flutter_inappwebview web support is fixed
              // child: InAppWebView(
              //   initialUrlRequest: URLRequest(url: WebUri(url)),
              //   onWebViewCreated: (controller) async {
              //     webViewController = controller;
              //   },
              //   onLoadStart: (controller, url) async {},
              //   onLoadStop: (controller, url) async {},
              //   onConsoleMessage: (controller, consoleMessage) {},
              // ),
            ),
          );
        });
  }
}
