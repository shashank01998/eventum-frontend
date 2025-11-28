// Updated Create Organization Page with Controller

import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/features/create_organization/create_organization_controller.dart';
import 'package:eventum_app/src/shared_widget/currency_selector.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateOrganizationPage extends StatelessWidget {
  const CreateOrganizationPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controller
    final controller = Get.put(CreateOrganizationController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Organization'),
        centerTitle: true,
      ),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 650),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Center(
                          child: Column(
                            children: [
                              Text(
                                'Create a new organization',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                      color: AppColors.txtPrimaryColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              gapH12,
                              Text(
                                'Set up your organization to start managing events',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: AppColors.txtSecondaryColor,
                                    ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                        gapH48,

                        // Organization Details Section
                        _buildSectionHeader(context, 'ORGANIZATION DETAILS'),
                        gapH24,

                        // Organization Name
                        AppTextFormField(
                          hintText: 'Enter organization name',
                          labelText: 'Organization Name *',
                          controller: controller.nameController,
                          onChanged: (value) {
                            // Auto-generate subdomain suggestion
                            if (controller.subdomainController.text.isEmpty) {
                              controller.autoGenerateSubdomain();
                            }
                          },
                        ),
                        gapH24,

                        // Subdomain with validation
                        Obx(
                          () => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppTextFormField(
                                hintText: 'yourorg',
                                labelText: 'Subdomain *',
                                controller: controller.subdomainController,
                                prefixIcon: const Icon(Icons.language),
                                suffix: controller.isCheckingSubdomain.value
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : controller.isSubdomainValid.value
                                        ? const Icon(Icons.check_circle,
                                            color: Colors.green)
                                        : controller.subdomainError.value.isNotEmpty
                                            ? const Icon(Icons.error,
                                                color: Colors.red)
                                            : null,
                              ),
                              if (controller.subdomainError.value.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 8, left: 12),
                                  child: Text(
                                    controller.subdomainError.value,
                                    style: TextStyle(
                                      color: Colors.red[700],
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              if (controller.isSubdomainValid.value)
                                Padding(
                                  padding: const EdgeInsets.only(top: 8, left: 12),
                                  child: Text(
                                    'https://${controller.subdomainController.text}.eventum.com',
                                    style: TextStyle(
                                      color: Colors.green[700],
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        gapH24,

                        // Admin Email
                        AppTextFormField(
                          hintText: 'admin@yourorganization.com',
                          labelText: 'Admin Email *',
                          controller: controller.adminEmailController,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        gapH24,

                        // Contact Email
                        AppTextFormField(
                          hintText: 'contact@yourorganization.com',
                          labelText: 'Contact Email',
                          controller: controller.contactEmailController,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        gapH24,

                        // Contact Phone
                        AppTextFormField(
                          hintText: '+1 (555) 000-0000',
                          labelText: 'Contact Phone',
                          controller: controller.contactPhoneController,
                          keyboardType: TextInputType.phone,
                        ),
                        gapH24,

                        // Address
                        AppTextFormField(
                          hintText: 'Enter organization address',
                          labelText: 'Address',
                          controller: controller.addressController,
                          maxLines: 3,
                        ),
                        gapH24,

                        const Divider(),
                        gapH24,

                        // Configuration Section
                        _buildSectionHeader(context, 'CONFIGURATION'),
                        gapH24,

                        // Currency Selector
                        Obx(
                          () => CurrencySelector(
                            selectedCurrency: controller.selectedCurrency.value,
                            currencies: controller.supportedCurrencies,
                            onChanged: (currency) {
                              controller.selectedCurrency.value = currency;
                            },
                            labelText: 'Default Currency *',
                            hintText: 'Select currency',
                          ),
                        ),
                        gapH24,

                        // Timezone Selector
                        Obx(
                          () => DropdownButtonFormField<String>(
                            value: controller.selectedTimezone.value,
                            decoration: const InputDecoration(
                              labelText: 'Timezone *',
                              hintText: 'Select timezone',
                              border: OutlineInputBorder(),
                            ),
                            items: controller.supportedTimezones
                                .map((timezone) => DropdownMenuItem(
                                      value: timezone,
                                      child: Text(timezone),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              if (value != null) {
                                controller.selectedTimezone.value = value;
                              }
                            },
                          ),
                        ),
                        gapH48,

                        // Branding Section (Optional)
                        _buildSectionHeader(context, 'BRANDING (OPTIONAL)'),
                        gapH12,
                        Text(
                          'Customize your organization\'s colors',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.txtSecondaryColor,
                              ),
                        ),
                        gapH24,

                        Row(
                          children: [
                            Expanded(
                              child: Obx(
                                () => _buildColorPicker(
                                  context,
                                  'Primary Color',
                                  controller.primaryColor.value,
                                  (color) => controller.primaryColor.value = color,
                                ),
                              ),
                            ),
                            gapW16,
                            Expanded(
                              child: Obx(
                                () => _buildColorPicker(
                                  context,
                                  'Secondary Color',
                                  controller.secondaryColor.value,
                                  (color) => controller.secondaryColor.value = color,
                                ),
                              ),
                            ),
                          ],
                        ),
                        gapH48,

                        // Submit Button
                        Obx(
                          () => SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: AppButton(
                              controller.isLoading.value
                                  ? 'Creating...'
                                  : 'Create Organization',
                              onPressed: controller.isLoading.value
                                  ? null
                                  : () => controller.createOrganization(context),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                        gapH24,

                        // Help Text
                        Center(
                          child: Text(
                            '* Required fields',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                ),
                          ),
                        ),
                        gapH48,
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppColors.txtPrimaryColor,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
    );
  }

  Widget _buildColorPicker(
    BuildContext context,
    String label,
    String currentColor,
    Function(String) onColorChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
        gapH8,
        Container(
          height: 50,
          decoration: BoxDecoration(
            color: Color(int.parse(currentColor.replaceFirst('#', '0xFF'))),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Center(
            child: Text(
              currentColor,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                shadows: [
                  Shadow(
                    color: Colors.black54,
                    blurRadius: 2,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
