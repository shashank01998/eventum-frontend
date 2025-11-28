// Create Event Controller with Multi-Org and Multi-Currency Support

import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/helper/org_context_helper.dart';
import 'package:eventum_app/src/core/locator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateEventController extends GetxController {
  final ApiServices _apiServices = locator<ApiServices>();
  final OrgContextHelper _orgHelper = locator<OrgContextHelper>();

  // Form controllers
  final eventNameController = TextEditingController();
  final eventDescriptionController = TextEditingController();
  final locationController = TextEditingController();
  final contactEmailController = TextEditingController();
  final contactNumberController = TextEditingController();
  final websiteController = TextEditingController();
  final customUrlController = TextEditingController();

  // Observable properties
  final Rx<DateTime?> startDate = Rx<DateTime?>(null);
  final Rx<DateTime?> endDate = Rx<DateTime?>(null);
  final RxString selectedCurrency = 'INR'.obs;
  final RxString selectedTimezone = 'Asia/Kolkata'.obs;
  final RxInt eventType = 0.obs;
  final RxBool isLoading = false.obs;
  final RxBool isValidating = false.obs;
  final RxString errorMessage = ''.obs;

  // Validation
  final RxBool isCustomUrlAvailable = true.obs;
  final RxString customUrlError = ''.obs;

  @override
  void onInit() {
    super.onInit();
    
    // Pre-populate from organization context
    final org = _orgHelper.getCurrentOrganization();
    if (org != null) {
      selectedCurrency.value = org.currency ?? 'INR';
      selectedTimezone.value = org.timezone ?? 'Asia/Kolkata';
      contactEmailController.text = org.contactEmail ?? '';
      websiteController.text = org.website ?? '';
    }
  }

  @override
  void onClose() {
    eventNameController.dispose();
    eventDescriptionController.dispose();
    locationController.dispose();
    contactEmailController.dispose();
    contactNumberController.dispose();
    websiteController.dispose();
    customUrlController.dispose();
    super.onClose();
  }

  /// Validate form
  bool validateForm() {
    if (eventNameController.text.trim().isEmpty) {
      errorMessage.value = 'Event name is required';
      return false;
    }

    if (eventDescriptionController.text.trim().isEmpty) {
      errorMessage.value = 'Event description is required';
      return false;
    }

    if (startDate.value == null) {
      errorMessage.value = 'Start date is required';
      return false;
    }

    if (endDate.value == null) {
      errorMessage.value = 'End date is required';
      return false;
    }

    if (endDate.value!.isBefore(startDate.value!)) {
      errorMessage.value = 'End date must be after start date';
      return false;
    }

    if (locationController.text.trim().isEmpty) {
      errorMessage.value = 'Location is required';
      return false;
    }

    errorMessage.value = '';
    return true;
  }

  /// Validate custom URL
  Future<void> validateCustomUrl(String url) async {
    if (url.trim().isEmpty) {
      isCustomUrlAvailable.value = true;
      customUrlError.value = '';
      return;
    }

    // Check format
    final urlRegex = RegExp(r'^[a-z0-9-]+$');
    if (!urlRegex.hasMatch(url)) {
      isCustomUrlAvailable.value = false;
      customUrlError.value = 'Only lowercase letters, numbers, and hyphens allowed';
      return;
    }

    try {
      isValidating.value = true;
      final response = await _apiServices.getEventByCustomUrl(url);
      
      if (response.statusCode == 200 && response.body != null) {
        isCustomUrlAvailable.value = false;
        customUrlError.value = 'This URL is already taken';
      } else {
        isCustomUrlAvailable.value = true;
        customUrlError.value = '';
      }
    } catch (e) {
      // If 404, URL is available
      isCustomUrlAvailable.value = true;
      customUrlError.value = '';
    } finally {
      isValidating.value = false;
    }
  }

  /// Auto-generate custom URL from event name
  void autoGenerateCustomUrl() {
    final name = eventNameController.text.trim();
    if (name.isEmpty) return;

    // Convert to lowercase, replace spaces with hyphens, remove special chars
    final url = name
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9\s-]'), '')
        .replaceAll(RegExp(r'\s+'), '-')
        .replaceAll(RegExp(r'-+'), '-');

    customUrlController.text = url;
    validateCustomUrl(url);
  }

  /// Create event
  Future<void> createEvent() async {
    if (!validateForm()) {
      Get.snackbar(
        'Validation Error',
        errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // Check if we have organization context
    final org = _orgHelper.getCurrentOrganization();
    if (org == null) {
      Get.snackbar(
        'Error',
        'No organization context. Please select an organization first.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;

      final response = await _apiServices.createEvent(
        orgId: org.id,
        eventName: eventNameController.text.trim(),
        eventDescription: eventDescriptionController.text.trim(),
        startDatetime: startDate.value!,
        endDatetime: endDate.value!,
        location: locationController.text.trim(),
        timezone: selectedTimezone.value,
        currency: selectedCurrency.value,
        contactEmail: contactEmailController.text.trim().isNotEmpty
            ? contactEmailController.text.trim()
            : null,
        contactNumber: contactNumberController.text.trim().isNotEmpty
            ? contactNumberController.text.trim()
            : null,
        eventWebsite: websiteController.text.trim().isNotEmpty
            ? websiteController.text.trim()
            : null,
        customUrl: customUrlController.text.trim().isNotEmpty
            ? customUrlController.text.trim()
            : null,
        eventType: eventType.value,
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        Get.snackbar(
          'Success',
          'Event created successfully!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // Navigate back to organization dashboard
        Get.back(result: true);
      } else {
        throw Exception(response.body?['message'] ?? 'Failed to create event');
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Get available currencies
  List<String> getAvailableCurrencies() {
    return Config.supportedCurrencies;
  }

  /// Get available timezones
  List<String> getAvailableTimezones() {
    return Config.supportedTimezones;
  }

  /// Get organization name
  String getOrganizationName() {
    return _orgHelper.getCurrentOrganization()?.name ?? 'Organization';
  }

  /// Get organization currency (for default)
  String getOrgCurrency() {
    return _orgHelper.getCurrentOrganization()?.currency ?? 'INR';
  }
}
