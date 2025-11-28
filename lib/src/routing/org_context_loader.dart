// Organization Context Loader Widget for Routing

import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/helper/org_context_helper.dart';
import 'package:eventum_app/src/core/locator.dart';
import 'package:eventum_app/src/core/response_model/organization_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Widget that loads organization context before rendering child routes
/// Use this as a shell route for organization-specific pages
class OrgContextLoader extends StatefulWidget {
  final Widget child;
  final String? subdomain;

  const OrgContextLoader({
    super.key,
    required this.child,
    this.subdomain,
  });

  @override
  State<OrgContextLoader> createState() => _OrgContextLoaderState();
}

class _OrgContextLoaderState extends State<OrgContextLoader> {
  final OrgContextHelper _orgHelper = locator<OrgContextHelper>();
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadOrganizationContext();
  }

  Future<void> _loadOrganizationContext() async {
    try {
      setState(() {
        _isLoading = true;
        _hasError = false;
      });

      // Get subdomain from parameter or extract from current URL
      final subdomain = widget.subdomain ?? _extractSubdomainFromUrl();

      if (subdomain == null || subdomain.isEmpty) {
        throw Exception('No subdomain provided');
      }

      // Check if we already have this org loaded
      if (_orgHelper.getCurrentOrganization()?.subdomain == subdomain) {
        setState(() {
          _isLoading = false;
        });
        return;
      }

      // Fetch organization by subdomain
      final apiService = locator<ApiServices>();
      final response = await apiService.getOrgBySubdomain(subdomain);

      if (response.statusCode == 200 && response.body != null) {
        final organization = response.body!;
        
        // Set organization context
        await _orgHelper.setOrgContext(
          organization: organization,
          adminToken: null, // Will be set by auth flow
        );

        setState(() {
          _isLoading = false;
        });
      } else {
        throw Exception(
          response.body?['message'] ?? 'Failed to load organization',
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hasError = true;
        _errorMessage = e.toString();
      });
    }
  }

  String? _extractSubdomainFromUrl() {
    // Extract subdomain from current URL
    // Format: https://subdomain.domain.com/...
    final uri = Uri.base;
    final host = uri.host;
    final parts = host.split('.');
    
    // If we have at least 3 parts (subdomain.domain.com), return the first part
    if (parts.length >= 3) {
      return parts.first;
    }
    
    return null;
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(
                'Loading organization...',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      );
    }

    if (_hasError) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.red,
                ),
                const SizedBox(height: 16),
                Text(
                  'Organization Not Found',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  _errorMessage,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _loadOrganizationContext,
                  child: const Text('Retry'),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () {
                    // Navigate to home or organization selection
                    Get.offAllNamed('/');
                  },
                  child: const Text('Go to Home'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Context loaded successfully, render child
    return widget.child;
  }
}

/// Controller for managing organization context in routes
class OrgContextController extends GetxController {
  final OrgContextHelper _orgHelper = locator<OrgContextHelper>();
  
  final Rx<Organization?> currentOrg = Rx<Organization?>(null);
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    currentOrg.value = _orgHelper.getCurrentOrganization();
  }

  Future<bool> loadOrgBySubdomain(String subdomain) async {
    try {
      isLoading.value = true;
      error.value = '';

      // Check if already loaded
      if (currentOrg.value?.subdomain == subdomain) {
        isLoading.value = false;
        return true;
      }

      final apiService = locator<ApiServices>();
      final response = await apiService.getOrgBySubdomain(subdomain);

      if (response.statusCode == 200 && response.body != null) {
        await _orgHelper.setOrgContext(
          organization: response.body!,
          adminToken: null,
        );
        currentOrg.value = response.body;
        isLoading.value = false;
        return true;
      } else {
        throw Exception('Failed to load organization');
      }
    } catch (e) {
      error.value = e.toString();
      isLoading.value = false;
      return false;
    }
  }

  void clearOrgContext() {
    _orgHelper.clearOrgContext();
    currentOrg.value = null;
  }

  bool hasOrgAccess() {
    return _orgHelper.hasAdminAccess();
  }

  String? getOrgCurrency() {
    return currentOrg.value?.defaultCurrency;
  }

  String? getOrgTimezone() {
    return currentOrg.value?.timezone;
  }
}
