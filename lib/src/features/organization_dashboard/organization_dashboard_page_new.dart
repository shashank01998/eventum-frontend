// Updated Organization Dashboard Page

import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/features/organization_dashboard/organization_dashboard_controller.dart';
import 'package:eventum_app/src/shared_widget/currency_selector.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrganizationDashboardPage extends StatelessWidget {
  const OrganizationDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OrganizationDashboardController());

    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(
              controller.currentOrg.value?.name ?? 'Organization Dashboard',
            )),
        actions: [
          // Currency indicator
          Obx(() => CurrencyChip(
                currencyCode: controller.revenueCurrency.value,
              )),
          gapW16,
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: controller.navigateToSettings,
          ),
          gapW8,
        ],
      ),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: controller.refreshDashboard,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Organization Info Card
                      _buildOrganizationInfoCard(context, controller),
                      gapH24,

                      // Stats Overview
                      _buildStatsOverview(context, controller),
                      gapH32,

                      // Quick Actions
                      _buildQuickActions(context, controller),
                      gapH32,

                      // Events Section
                      _buildEventsSection(context, controller),
                    ],
                  ),
                ),
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: controller.navigateToCreateEvent,
        icon: const Icon(Icons.add),
        label: const Text('Create Event'),
      ),
    );
  }

  Widget _buildOrganizationInfoCard(
    BuildContext context,
    OrganizationDashboardController controller,
  ) {
    return Obx(() {
      final org = controller.currentOrg.value;
      if (org == null) return const SizedBox.shrink();

      return AppContainer(
        bgColor: Color(int.parse(org.primaryColor.replaceFirst('#', '0xFF')))
            .withOpacity(0.1),
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            // Logo placeholder
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Color(int.parse(org.primaryColor.replaceFirst('#', '0xFF'))),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  org.name.substring(0, 1).toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            gapW20,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    org.name,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  gapH8,
                  if (org.contactEmail != null)
                    Row(
                      children: [
                        const Icon(Icons.email, size: 16, color: Colors.grey),
                        gapW8,
                        Text(
                          org.contactEmail!,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  gapH4,
                  Row(
                    children: [
                      const Icon(Icons.language, size: 16, color: Colors.grey),
                      gapW8,
                      Text(
                        controller.getOrganizationUrl() ?? 'N/A',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildStatsOverview(
    BuildContext context,
    OrganizationDashboardController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Overview',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        gapH16,
        GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1.5,
          children: [
            Obx(() => _buildStatCard(
                  context,
                  'Total Events',
                  controller.totalEvents.value.toString(),
                  Icons.event,
                  Colors.blue,
                )),
            Obx(() => _buildStatCard(
                  context,
                  'Active Events',
                  controller.activeEvents.value.toString(),
                  Icons.check_circle,
                  Colors.green,
                )),
            Obx(() => _buildStatCard(
                  context,
                  'Upcoming',
                  controller.upcomingEvents.value.toString(),
                  Icons.calendar_today,
                  Colors.orange,
                )),
            Obx(() => _buildStatCard(
                  context,
                  'Total Revenue',
                  controller.formatCurrency(controller.totalRevenue.value),
                  Icons.attach_money,
                  Colors.purple,
                )),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return AppContainer(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color, size: 24),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 16),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              gapH4,
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.txtSecondaryColor,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(
    BuildContext context,
    OrganizationDashboardController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        gapH16,
        Row(
          children: [
            Expanded(
              child: _buildActionButton(
                context,
                'Create Event',
                Icons.add_circle,
                Colors.blue,
                controller.navigateToCreateEvent,
              ),
            ),
            gapW16,
            Expanded(
              child: _buildActionButton(
                context,
                'Settings',
                Icons.settings,
                Colors.grey,
                controller.navigateToSettings,
              ),
            ),
            gapW16,
            Expanded(
              child: _buildActionButton(
                context,
                'Analytics',
                Icons.analytics,
                Colors.purple,
                () {},
              ),
            ),
            gapW16,
            Expanded(
              child: _buildActionButton(
                context,
                'Export',
                Icons.download,
                Colors.green,
                () {},
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    String label,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: AppContainer(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            gapH8,
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventsSection(
    BuildContext context,
    OrganizationDashboardController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Events',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text('View All'),
            ),
          ],
        ),
        gapH16,
        Obx(() {
          if (controller.isLoadingEvents.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.orgEvents.isEmpty) {
            return AppContainer(
              padding: const EdgeInsets.all(40),
              child: Center(
                child: Column(
                  children: [
                    const Icon(Icons.event_busy, size: 64, color: Colors.grey),
                    gapH16,
                    Text(
                      'No events yet',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.txtSecondaryColor,
                          ),
                    ),
                    gapH8,
                    const Text('Create your first event to get started'),
                    gapH24,
                    AppButton(
                      'Create Event',
                      onPressed: controller.navigateToCreateEvent,
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.orgEvents.length,
            itemBuilder: (context, index) {
              final event = controller.orgEvents[index];
              return _buildEventCard(context, controller, event);
            },
          );
        }),
      ],
    );
  }

  Widget _buildEventCard(
    BuildContext context,
    OrganizationDashboardController controller,
    EventInfo event,
  ) {
    return AppContainer(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.event, color: Colors.blue, size: 32),
          ),
          gapW16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.eventName ?? 'Unnamed Event',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                gapH4,
                Text(
                  event.eventLocation ?? 'No location',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward),
            onPressed: () => controller.navigateToEventDetails(
              event.eventId?.toString() ?? '',
            ),
          ),
        ],
      ),
    );
  }
}
