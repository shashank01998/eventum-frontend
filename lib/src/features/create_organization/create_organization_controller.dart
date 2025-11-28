// Create Organization Controller

import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/helper/debug_print_helper.dart';
import 'package:eventum_app/src/core/helper/org_context_helper.dart';
import 'package:eventum_app/src/core/helper/shared_pref_helper.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:eventum_app/src/core/response_model/organization_model.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class CreateOrganizationController extends GetxController {
  final ApiServices _apiService = Get.find<ApiServices>();

  // Form controllers
  final nameController = TextEditingController();
  final subdomainController = TextEditingController();
  final adminEmailController = TextEditingController();
  final contactEmailController = TextEditingController();
  final contactPhoneController = TextEditingController();
  final addressController = TextEditingController();
  final websiteController = TextEditingController();

  // Observable state
  final RxString selectedCurrency = 'INR'.obs;
  final RxString selectedTimezone = 'Asia/Kolkata'.obs;
  final RxBool isLoading = false.obs;
  final RxBool isSubdomainValid = false.obs;
  final RxBool isCheckingSubdomain = false.obs;
  final RxString subdomainError = ''.obs;
  final RxList<String> supportedCurrencies = <String>[].obs;
  final RxList<String> supportedTimezones = <String>[].obs;

  // Colors
  final RxString primaryColor = '#6366F1'.obs;
  final RxString secondaryColor = '#8B5CF6'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSetupInfo();
    _setupSubdomainListener();
  }

  @override
  void onClose() {
    nameController.dispose();
    subdomainController.dispose();
    adminEmailController.dispose();
    contactEmailController.dispose();
    contactPhoneController.dispose();
    addressController.dispose();
    websiteController.dispose();
    super.onClose();
  }

  /// Load organization setup information
  Future<void> _loadSetupInfo() async {
    try {
      // Use default values from Config
      supportedCurrencies.value = Config.supportedCurrencies;
      supportedTimezones.value = Config.supportedTimezones;
      
      // Optionally fetch from API
      try {
        final response = await _apiService.getOrgSetupInfo();
        if (response.status && response.data != null) {
          supportedCurrencies.value = response.data!.supportedCurrencies;
          supportedTimezones.value = response.data!.supportedTimezones;
        }
      } catch (e) {
        DebugPrintHelper.debugPrint('Could not fetch setup info from API: $e');
        // Continue with default values
      }
    } catch (e) {
      DebugPrintHelper.debugPrint('Error loading setup info: $e');
      SnackBarHelper.showError('Failed to load setup information');
    }
  }

  /// Setup subdomain validation listener
  void _setupSubdomainListener() {
    subdomainController.addListener(() {
      final subdomain = subdomainController.text.trim();
      if (subdomain.isNotEmpty && subdomain.length >= 3) {
        _debounceSubdomainValidation(subdomain);
      } else {
        isSubdomainValid.value = false;
        subdomainError.value = '';
      }
    });
  }

  Timer? _debounceTimer;

  /// Debounce subdomain validation
  void _debounceSubdomainValidation(String subdomain) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      validateSubdomain(subdomain);
    });
  }

  /// Validate subdomain
  Future<void> validateSubdomain(String subdomain) async {
    if (subdomain.isEmpty || subdomain.length < 3) {
      isSubdomainValid.value = false;
      subdomainError.value = 'Subdomain must be at least 3 characters';
      return;
    }

    // Local validation first
    if (!OrgContextHelper.isValidSubdomain(subdomain)) {
      isSubdomainValid.value = false;
      subdomainError.value =
          'Only lowercase letters and numbers (3-20 chars)';
      return;
    }

    if (OrgContextHelper.isReservedSubdomain(subdomain)) {
      isSubdomainValid.value = false;
      subdomainError.value = 'This subdomain is reserved';
      return;
    }

    // API validation
    isCheckingSubdomain.value = true;
    subdomainError.value = '';

    try {
      final response = await _apiService.validateSubdomain(subdomain);
      
      if (response.status && response.available == true) {
        isSubdomainValid.value = true;
        subdomainError.value = '';
      } else {
        isSubdomainValid.value = false;
        subdomainError.value = response.message;
      }
    } catch (e) {
      DebugPrintHelper.debugPrint('Subdomain validation error: $e');
      isSubdomainValid.value = false;
      subdomainError.value = 'Could not validate subdomain';
    } finally {
      isCheckingSubdomain.value = false;
    }
  }

  /// Validate form
  bool _validateForm() {
    if (nameController.text.trim().isEmpty) {
      SnackBarHelper.showError('Please enter organization name');
      return false;
    }

    if (subdomainController.text.trim().isEmpty) {
      SnackBarHelper.showError('Please enter subdomain');
      return false;
    }

    if (!isSubdomainValid.value) {
      SnackBarHelper.showError('Please enter a valid subdomain');
      return false;
    }

    if (adminEmailController.text.trim().isEmpty) {
      SnackBarHelper.showError('Please enter admin email');
      return false;
    }

    if (!_isValidEmail(adminEmailController.text.trim())) {
      SnackBarHelper.showError('Please enter a valid email');
      return false;
    }

    return true;
  }

  /// Validate email
  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  /// Create organization
  Future<void> createOrganization(BuildContext context) async {
    if (!_validateForm()) return;

    isLoading.value = true;

    try {
      final request = CreateOrgRequest(
        name: nameController.text.trim(),
        subdomain: subdomainController.text.trim().toLowerCase(),
        adminEmail: adminEmailController.text.trim(),
        currency: selectedCurrency.value,
        timezone: selectedTimezone.value,
        contactEmail: contactEmailController.text.trim().isNotEmpty
            ? contactEmailController.text.trim()
            : null,
        contactPhone: contactPhoneController.text.trim().isNotEmpty
            ? contactPhoneController.text.trim()
            : null,
        address: addressController.text.trim().isNotEmpty
            ? addressController.text.trim()
            : null,
        primaryColor: primaryColor.value,
        secondaryColor: secondaryColor.value,
      );

      final response = await _apiService.createOrganization(request);

      if (response.status && response.data != null) {
        // Save admin token
        await SharedPrefHelper.saveAdminToken(response.data!.adminToken);

        // Set organization context
        await OrgContextHelper.setOrgContext(
          response.data!.organization,
          adminToken: response.data!.adminToken,
        );

        SnackBarHelper.showSuccess(
          'Organization created successfully!',
        );

        // Navigate to organization dashboard
        if (context.mounted) {
          context.go(AppRoute.organizationDashboardPage.path);
        }
      } else {
        SnackBarHelper.showError(
          response.message.isNotEmpty
              ? response.message
              : 'Failed to create organization',
        );
      }
    } catch (e) {
      DebugPrintHelper.debugPrint('Create organization error: $e');
      SnackBarHelper.showError('Failed to create organization. Please try again.');
    } finally {
      isLoading.value = false;
    }
  }

  /// Auto-generate subdomain from organization name
  void autoGenerateSubdomain() {
    final name = nameController.text.trim();
    if (name.isEmpty) return;

    // Convert to lowercase, remove special characters, replace spaces with hyphens
    String subdomain = name.toLowerCase();
    subdomain = subdomain.replaceAll(RegExp(r'[^a-z0-9\s-]'), '');
    subdomain = subdomain.replaceAll(RegExp(r'\s+'), '-');
    subdomain = subdomain.replaceAll(RegExp(r'-+'), '-');
    subdomain = subdomain.substring(0, subdomain.length > 20 ? 20 : subdomain.length);
    subdomain = subdomain.trim().replaceAll('-', '');

    if (subdomain.isNotEmpty) {
      subdomainController.text = subdomain;
    }
  }
}

// Timer import needed
import 'dart:async';
