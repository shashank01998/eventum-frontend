import 'dart:convert';

import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/helper/debug_print_helper.dart';
import 'package:eventum_app/src/core/helper/shared_pref_helper.dart';
import 'package:eventum_app/src/core/response_model/desk_report_response.dart';
import 'package:eventum_app/src/core/response_model/save_desk_model.dart';
import 'package:eventum_app/src/core/response_model/view_desk_details_response.dart';
import 'package:eventum_app/src/core/response_model/view_desk_response.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/registrations/controller/admin_registrations_list_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class DeskReportController extends GetxController {
  final apiServices = Get.put(ApiServices());
  Map<String, dynamic>? deskDataResponseModel;
  String drId = '';
  String selectedDay = 'Registrations on 17th';
  bool exclusiveForVIPs = true;
  final numDeskController = TextEditingController();
  String sortParticipantsBy = 'Alphabetical';
  ViewDeskResponse? viewDeskDetailsResponse;
  RxBool isLoading = false.obs;
  final registrationController = Get.find<AdminRegistrationListController>();
  Request? selectedRequest;

  void dateChange() async {
    if (registrationController.deskReportResponse != null) {
      selectedRequest = registrationController.deskReportResponse?.requests
          .firstWhereOrNull(
              (element) => element.reportDate == getDateFromItem(selectedDay));
      if (selectedRequest != null) {
        drId = selectedRequest?.drId.toString() ?? '';
        await getDetailsByDrId(selectedRequest!.drId.toString());
        update();
      }
    }
  }

  void generateDeskData() async {
    if (numDeskController.text.trim().isEmpty) {
      numDeskController.text = '4';
    }
    isLoading(true);
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    String request = jsonEncode({
      "event_id": 3,
      "no_of_desks": int.tryParse(numDeskController.text.trim()) ?? 1,
      "is_alphabetical": sortParticipantsBy == 'Alphabetical',
      "report_date": getDateFromItem(selectedDay),
      "vip_desk": exclusiveForVIPs
    });
    DebugPrintHelper.debugPrint(request);
    deskDataResponseModel =
        await apiServices.generateDeskData(request, token ?? '');
    isLoading(false);
  }

  Future<void> save() async {
    if (numDeskController.text.trim().isEmpty) {
      return;
    }
    if (deskDataResponseModel?['deskview'] == null) {
      showInfoDialog('Alert', 'Reset first then save.');
      return;
    }
    isLoading(true);
    var request = {
      'event_id': 3,
      "report_date": getDateFromItem(selectedDay),
      "no_of_desks": int.tryParse(numDeskController.text.trim()) ?? 1,
      "is_alphabet": sortParticipantsBy == 'Alphabetical',
      "is_vip": exclusiveForVIPs,
      'desk_list': deskDataResponseModel?['deskview'],
    };
    print(jsonEncode(request));
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    SaveDeskModel saveDeskModel = await apiServices.saveGeneratedDeskReport(
        jsonEncode(request), token ?? '');
    if (saveDeskModel.status == 200) {
      showInfoDialog('Success', 'Saved successfully.');
      drId = saveDeskModel.drId?.toString() ?? '';
    }
    isLoading(false);
  }

  void invite(List<String> toppings) async {
    if (drId.isEmpty) {
      showInfoDialog('Alert', 'Please save report first.');
      return;
    }
    var request = {
      'dr_id': drId,
      "email_list": toppings,
    };
    isLoading(true);
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    print(jsonEncode(jsonEncode(request)));
    int? status =
        await apiServices.inviteDeskUser(jsonEncode(request), token ?? '');
    if (status == 200) {
      showInfoDialog('Success', 'Invitation sent successfully.');
    } else {
      showInfoDialog('Error', 'Something went wrong. Save and retry.');
    }
    isLoading(false);
    Get.back();
  }

  void inviteParticipent() async {
    if (drId.isEmpty) {
      showInfoDialog('Alert', 'Please save report first.');
      return;
    }
    var request = {
      'dr_id': drId,
    };
    isLoading(true);
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    print(jsonEncode(jsonEncode(request)));
    int? status = await apiServices.participantsInvite(request, token ?? '');
    if (status == 200) {
      showInfoDialog('Success', 'Invitation sent successfully.');
    } else {
      showInfoDialog('Error', 'Something went wrong. Save and retry.');
    }
    isLoading(false);
    Get.back();
  }

  Future<ViewDeskResponse?> getDetailsByDrId(String drId) async {
    isLoading(true);
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    viewDeskDetailsResponse =
        await apiServices.getDeskReportDetailsByDrId(drId, token!);

    isLoading(false);
    return viewDeskDetailsResponse;
  }

  String getDateFromItem(String value) {
    switch (value) {
      case 'Registrations on 17th':
        return '2024-09-17';
      case 'Registrations on 18th':
        return '2024-09-18';
      case 'Registrations on 19th':
        return '2024-09-19';
      case 'Registrations on 20th':
        return '2024-09-20';
      case 'Registrations on 21st':
        return '2024-09-21';
      default:
        return '2024-09-17';
    }
  }

  showInfoDialog(String title, String message) {
    Get.defaultDialog(
        title: title,
        middleText: message,
        textConfirm: 'OK',
        onConfirm: () {
          Get.back();
        });
  }
}
