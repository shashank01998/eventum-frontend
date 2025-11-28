// Organization context helper for managing organization state

import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/helper/debug_print_helper.dart';
import 'package:eventum_app/src/core/helper/shared_pref_helper.dart';
import 'package:eventum_app/src/core/response_model/organization_model.dart';
import 'package:eventum_app/src/core/response_model/organisation_response_model.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

/// Helper class for managing organization context throughout the app
class OrgContextHelper {
  static Organization? _currentOrg;
  static String? _currentOrgId;
  static String? _currentSubdomain;
  static String? _adminToken;

  /// ValueNotifier for reactive organization context changes
  static final ValueNotifier<Organization?> orgContextNotifier = ValueNotifier(null);

  /// Set organization context
  static Future<void> setOrgContext(
    Organization org, {
    String? adminTokenValue,
  }) async {
    _currentOrg = org;
    _currentOrgId = org.id.toString();
    _currentSubdomain = org.subdomain;

    // Notify listeners
    orgContextNotifier.value = org;

    // Save to SharedPreferences
    await SharedPrefHelper.saveOrgContext(
      organizationId: org.id.toString(),
      subdomainValue: org.subdomain,
    );

    if (adminTokenValue != null) {
      _adminToken = adminTokenValue;
      await SharedPrefHelper.saveAdminToken(adminTokenValue);
    }

    // Update API service base URL if available
    try {
      if (Get.isRegistered<ApiServices>()) {
        final apiService = Get.find<ApiServices>();
        apiService.setOrgContext(org.subdomain);
        
        if (adminTokenValue != null) {
          apiService.setAdminToken(adminTokenValue);
        }
      }
    } catch (e) {
      DebugPrintHelper.debugPrint(
          'ApiServices not registered yet: ${e.toString()}');
    }

    DebugPrintHelper.debugPrint(
        'Organization context set: ${org.name} (${org.subdomain})');
  }

  /// Get current organization
  static Organization? getCurrentOrganization() => _currentOrg;

  /// Get current organization ID
  static String? getCurrentOrgId() => _currentOrgId;

  /// Get current subdomain
  static String? getCurrentSubdomain() => _currentSubdomain;

  /// Get admin token
  static String? getAdminToken() => _adminToken;

  /// Check if organization context is set
  static bool hasOrgContext() {
    return _currentOrg != null &&
        _currentOrgId != null &&
        _currentSubdomain != null;
  }

  /// Clear organization context
  static Future<void> clearOrgContext() async {
    _currentOrg = null;
    _currentOrgId = null;
    _currentSubdomain = null;
    _adminToken = null;

    // Notify listeners
    orgContextNotifier.value = null;

    await SharedPrefHelper.clearOrgContext();

    DebugPrintHelper.debugPrint('Organization context cleared');
  }

  /// Load organization context from storage
  static Future<bool> loadOrgContextFromStorage() async {
    try {
      final orgId = await SharedPrefHelper.getOrgId();
      final subdomain = await SharedPrefHelper.getSubdomain();
      final adminTokenValue = await SharedPrefHelper.getAdminToken();

      if (orgId == null || subdomain == null) {
        DebugPrintHelper.debugPrint('No organization context in storage');
        return false;
      }

      _currentOrgId = orgId;
      _currentSubdomain = subdomain;
      _adminToken = adminTokenValue;

      // Try to fetch full organization details
      if (Get.isRegistered<ApiServices>()) {
        final apiService = Get.find<ApiServices>();
        
        // Set subdomain context first
        apiService.setOrgContext(subdomain);
        
        if (adminTokenValue != null) {
          apiService.setAdminToken(adminTokenValue);
        }

        try {
          final response = await apiService.getOrgBySubdomain(subdomain);
          if (response.data != null) {
            _currentOrg = response.data!;
            orgContextNotifier.value = _currentOrg;
            DebugPrintHelper.debugPrint(
                'Organization context loaded: ${_currentOrg!.name}');
            return true;
          }
        } catch (e) {
          DebugPrintHelper.debugPrint(
              'Failed to fetch organization details: ${e.toString()}');
        }
      }

      // Even if we couldn't fetch full details, we have the basic context
      return true;
    } catch (e) {
      DebugPrintHelper.debugPrint(
          'Failed to load organization context: ${e.toString()}');
      return false;
    }
  }

  /// Refresh organization data from API
  static Future<bool> refreshOrgData() async {
    if (_currentSubdomain == null) {
      return false;
    }

    try {
      if (!Get.isRegistered<ApiServices>()) {
        return false;
      }

      final apiService = Get.find<ApiServices>();
      final response = await apiService.getOrgBySubdomain(_currentSubdomain!);

      if (response.data != null) {
        _currentOrg = response.data!;
        _currentOrgId = response.data!.id.toString();
        
        // Notify listeners
        orgContextNotifier.value = _currentOrg;
        
        // Update storage
        await SharedPrefHelper.saveOrgContext(
          organizationId: _currentOrgId!,
          subdomainValue: _currentSubdomain!,
        );

        DebugPrintHelper.debugPrint(
            'Organization data refreshed: ${_currentOrg!.name}');
        return true;
      }

      return false;
    } catch (e) {
      DebugPrintHelper.debugPrint(
          'Failed to refresh organization data: ${e.toString()}');
      return false;
    }
  }

  /// Get organization currency
  static String getCurrentOrgCurrency() {
    return _currentOrg?.currency ?? 'INR';
  }

  /// Get organization timezone
  static String getCurrentOrgTimezone() {
    return _currentOrg?.timezone ?? 'Asia/Kolkata';
  }

  /// Get organization primary color
  static String getCurrentOrgPrimaryColor() {
    return _currentOrg?.primaryColor ?? '#000000';
  }

  /// Get organization secondary color
  static String getCurrentOrgSecondaryColor() {
    return _currentOrg?.secondaryColor ?? '#FFFFFF';
  }

  /// Check if user has admin access
  static bool hasAdminAccess() {
    return _adminToken != null && _adminToken!.isNotEmpty;
  }

  /// Get organization URL
  static String? getOrgUrl() {
    if (_currentSubdomain == null) return null;
    // This would be configured based on environment
    return 'https://$_currentSubdomain.eventum.com';
  }

  /// Validate subdomain format
  static bool isValidSubdomain(String subdomain) {
    // Subdomain rules: 3-20 chars, alphanumeric only, no special characters
    final regex = RegExp(r'^[a-z0-9]{3,20}$');
    return regex.hasMatch(subdomain.toLowerCase());
  }

  /// Get reserved subdomains
  static List<String> getReservedSubdomains() {
    return [
      'www',
      'api',
      'admin',
      'app',
      'dashboard',
      'auth',
      'login',
      'signup',
      'register',
      'help',
      'support',
      'docs',
      'blog',
      'mail',
      'email',
      'ftp',
      'dev',
      'staging',
      'test',
      'prod',
      'production',
    ];
  }

  /// Check if subdomain is reserved
  static bool isReservedSubdomain(String subdomain) {
    return getReservedSubdomains().contains(subdomain.toLowerCase());
  }

  /// Fetch organization by ID using new API
  /// API: GET /organisations/:orgId
  static Future<Organisation?> fetchOrganisationById(int orgId) async {
    try {
      if (!Get.isRegistered<ApiServices>()) {
        DebugPrintHelper.debugPrint('ApiServices not registered');
        return null;
      }

      final apiService = Get.find<ApiServices>();
      final response = await apiService.getOrganisationById(orgId);

      if (response.statusCode == 200 && response.body?['status'] == true) {
        final orgData = response.body!['data'];
        if (orgData != null) {
          return Organisation.fromJson(orgData);
        }
      }

      return null;
    } catch (e) {
      DebugPrintHelper.debugPrint('fetchOrganisationById error: $e');
      return null;
    }
  }

  /// Fetch organization by subdomain using new API
  /// API: GET /organisations/subdomain/:subdomain
  static Future<Organisation?> fetchOrganisationBySubdomain(String subdomain) async {
    try {
      if (!Get.isRegistered<ApiServices>()) {
        DebugPrintHelper.debugPrint('ApiServices not registered');
        return null;
      }

      final apiService = Get.find<ApiServices>();
      final response = await apiService.getOrganisationBySubdomain(subdomain);

      if (response.statusCode == 200 && response.body?['status'] == true) {
        final orgData = response.body!['data'];
        if (orgData != null) {
          return Organisation.fromJson(orgData);
        }
      }

      return null;
    } catch (e) {
      DebugPrintHelper.debugPrint('fetchOrganisationBySubdomain error: $e');
      return null;
    }
  }

  /// Fetch all organizations (public list)
  /// API: GET /organisations
  static Future<List<Organisation>> fetchAllOrganisations() async {
    try {
      if (!Get.isRegistered<ApiServices>()) {
        DebugPrintHelper.debugPrint('ApiServices not registered');
        return [];
      }

      final apiService = Get.find<ApiServices>();
      final response = await apiService.getAllOrganisations();

      if (response.statusCode == 200 && response.body?['status'] == true) {
        final orgList = response.body!['data'] as List<dynamic>?;
        if (orgList != null) {
          return orgList.map((json) => Organisation.fromJson(json)).toList();
        }
      }

      return [];
    } catch (e) {
      DebugPrintHelper.debugPrint('fetchAllOrganisations error: $e');
      return [];
    }
  }

  /// Set organization context from new Organisation model
  static Future<void> setOrgContextFromNew(
    Organisation org, {
    String? adminTokenValue,
  }) async {
    // Convert new Organisation model to old Organization model for backward compatibility
    final oldOrg = Organization(
      id: org.id,
      name: org.name,
      subdomain: org.subdomain,
      domain: org.domain,
      logoUrl: org.logoUrl,
      primaryColor: org.primaryColor,
      secondaryColor: org.secondaryColor,
      adminEmail: org.contactEmail,
      contactEmail: org.contactEmail,
      contactPhone: org.contactPhone,
      address: org.address,
      timezone: org.timezone,
      currency: org.currency,
      language: org.language,
      status: org.status ?? 1,
      created: org.created != null ? DateTime.parse(org.created!) : DateTime.now(),
      updated: org.updated != null ? DateTime.parse(org.updated!) : DateTime.now(),
    );

    await setOrgContext(oldOrg, adminTokenValue: adminTokenValue);
  }
}
