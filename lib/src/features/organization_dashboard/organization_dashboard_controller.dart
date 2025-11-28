// Organization Dashboard Controller

import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/helper/debug_print_helper.dart';
import 'package:eventum_app/src/core/helper/org_context_helper.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:eventum_app/src/core/response_model/event_details_response_model.dart';
import 'package:eventum_app/src/core/response_model/organization_model.dart';
import 'package:get/get.dart';

class OrganizationDashboardController extends GetxController {
  final ApiServices _apiService = Get.find<ApiServices>();

  // Observable state
  final Rx<Organization?> currentOrg = Rx<Organization?>(null);
  final RxList<EventInfo> orgEvents = <EventInfo>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isLoadingEvents = false.obs;
  
  // Dashboard stats
  final RxInt totalEvents = 0.obs;
  final RxInt activeEvents = 0.obs;
  final RxInt upcomingEvents = 0.obs;
  final RxInt totalBookings = 0.obs;
  final RxDouble totalRevenue = 0.0.obs;
  final RxString revenueCurrency = 'INR'.obs;

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
  }

  /// Load complete dashboard data
  Future<void> loadDashboard() async {
    isLoading.value = true;

    try {
      // Load organization details
      await _loadOrganizationDetails();

      // Load events and stats in parallel
      await Future.wait([
        _loadOrgEvents(),
        _loadDashboardStats(),
      ]);
    } catch (e) {
      DebugPrintHelper.debugPrint('Error loading dashboard: $e');
      SnackBarHelper.showError('Failed to load dashboard');
    } finally {
      isLoading.value = false;
    }
  }

  /// Load organization details
  Future<void> _loadOrganizationDetails() async {
    try {
      // First check if we have org context
      final org = OrgContextHelper.getCurrentOrg();
      
      if (org != null) {
        currentOrg.value = org;
        revenueCurrency.value = org.currency;
      } else {
        // Try to load from storage
        final hasContext = await OrgContextHelper.loadOrgContextFromStorage();
        
        if (hasContext) {
          currentOrg.value = OrgContextHelper.getCurrentOrg();
          revenueCurrency.value = OrgContextHelper.getCurrentOrgCurrency();
        } else {
          SnackBarHelper.showError('No organization context found');
        }
      }
    } catch (e) {
      DebugPrintHelper.debugPrint('Error loading organization: $e');
    }
  }

  /// Load organization events
  Future<void> _loadOrgEvents() async {
    isLoadingEvents.value = true;

    try {
      if (currentOrg.value == null) {
        DebugPrintHelper.debugPrint('No organization context');
        return;
      }

      // This would call the org-specific events API
      // For now, we'll use a placeholder
      // In real implementation: await _apiService.getOrgEvents()
      
      // Placeholder - replace with actual API call
      orgEvents.value = [];
      
      DebugPrintHelper.debugPrint('Events loaded: ${orgEvents.length}');
    } catch (e) {
      DebugPrintHelper.debugPrint('Error loading events: $e');
    } finally {
      isLoadingEvents.value = false;
    }
  }

  /// Load dashboard statistics
  Future<void> _loadDashboardStats() async {
    try {
      if (currentOrg.value == null) return;

      // Placeholder stats - replace with actual API call
      // In real implementation: await _apiService.getOrgDashboardStats()
      
      totalEvents.value = orgEvents.length;
      activeEvents.value = orgEvents.where((e) => e.eventStatus == 1).length;
      upcomingEvents.value = orgEvents.where((e) {
        final startDate = DateTime.tryParse(e.eventStartDateTime ?? '');
        return startDate != null && startDate.isAfter(DateTime.now());
      }).length;
      
      // Placeholder values
      totalBookings.value = 0;
      totalRevenue.value = 0.0;
      
      DebugPrintHelper.debugPrint('Stats loaded');
    } catch (e) {
      DebugPrintHelper.debugPrint('Error loading stats: $e');
    }
  }

  /// Refresh dashboard data
  Future<void> refreshDashboard() async {
    await loadDashboard();
  }

  /// Navigate to create event
  void navigateToCreateEvent() {
    // Navigation will be handled by the UI
    DebugPrintHelper.debugPrint('Navigate to create event');
  }

  /// Navigate to event details
  void navigateToEventDetails(String eventId) {
    // Navigation will be handled by the UI
    DebugPrintHelper.debugPrint('Navigate to event: $eventId');
  }

  /// Navigate to organization settings
  void navigateToSettings() {
    // Navigation will be handled by the UI
    DebugPrintHelper.debugPrint('Navigate to settings');
  }

  /// Get organization URL
  String? getOrganizationUrl() {
    return OrgContextHelper.getOrgUrl();
  }

  /// Check if user has admin access
  bool hasAdminAccess() {
    return OrgContextHelper.hasAdminAccess();
  }

  /// Format currency
  String formatCurrency(double amount) {
    return '${_getCurrencySymbol(revenueCurrency.value)}${amount.toStringAsFixed(2)}';
  }

  String _getCurrencySymbol(String code) {
    const symbols = {
      'INR': '₹',
      'USD': '\$',
      'EUR': '€',
      'GBP': '£',
      'AUD': 'A\$',
      'CAD': 'C\$',
      'SGD': 'S\$',
      'AED': 'د.إ',
      'MYR': 'RM',
    };
    return symbols[code] ?? code;
  }
}
