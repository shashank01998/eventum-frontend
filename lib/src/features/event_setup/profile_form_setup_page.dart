import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_icon_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/widget/left_slider.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileFormSetupPage extends StatelessWidget {
   ProfileFormSetupPage({super.key});
  final List<MenuOption> menuOptions = [
    MenuOption(
      leading: const Icon(
        Icons.space_dashboard_outlined,
        size: 15,
      ),
      title: const AppText(
        'Dashboard',
      ),
      titleTextStyle: ThemeData.light().textTheme.labelSmall?.copyWith(
        color: AppColors.txtPrimaryColor,
      ),
      selected: false,
    ),
    MenuOption(
      leading: const Icon(
        Icons.space_dashboard_outlined,
        size: 15,
      ),
      title: const AppText(
        'Event setup',
      ),
      titleTextStyle: ThemeData.light().textTheme.labelSmall?.copyWith(
        color: AppColors.txtPrimaryColor,
      ),
      selected: false,
    ),
    MenuOption(
      leading: const Icon(
        Icons.space_dashboard_outlined,
        size: 15,
      ),
      title: const AppText(
        'Ticketing',
      ),
      titleTextStyle: ThemeData.light().textTheme.labelSmall?.copyWith(
        color: AppColors.txtPrimaryColor,
      ),
      selected: false,
    ),
    MenuOption(
      leading: const Icon(
        Icons.space_dashboard_outlined,
        size: 15,
      ),
      title: const AppText(
        'Profile Form',
      ),
      titleTextStyle: ThemeData.light().textTheme.labelSmall?.copyWith(
        color: AppColors.txtPrimaryColor,
      ),
      selected: false,
    ),
    MenuOption(
      leading: const Icon(
        Icons.space_dashboard_outlined,
        size: 15,
      ),
      title: const AppText(
        'Hotel',
      ),
      titleTextStyle: ThemeData.light().textTheme.labelSmall?.copyWith(
        color: AppColors.txtPrimaryColor,
      ),
      selected: false,
    ),
    MenuOption(
      leading: const Icon(
        Icons.space_dashboard_outlined,
        size: 15,
      ),
      title: const AppText(
        'Registrants',
      ),
      titleTextStyle: ThemeData.light().textTheme.labelSmall?.copyWith(
        color: AppColors.txtPrimaryColor,
      ),
      selected: false,
    ),
    MenuOption(
      leading: const Icon(
        Icons.space_dashboard_outlined,
        size: 15,
      ),
      title: const AppText(
        'Discount code',
      ),
      titleTextStyle: ThemeData.light().textTheme.labelSmall?.copyWith(
        color: AppColors.txtPrimaryColor,
      ),
      selected: false,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                SizedBox(
                  width: 250,
                  child: Drawer(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(0)),
                    width: 230,
                    child: Container(
                      padding: const EdgeInsets.all(Sizes.p16),
                      color: Colors.white,
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.calculate,
                                  color: AppColors.activeColor,
                                  size: 20,
                                ),
                                gapW8,
                                Expanded(
                                    child: AppText(
                                      'UMO Design Foundation',
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(
                                        fontSize: 12,
                                      ),
                                    )),
                                const Icon(
                                  Icons.more_vert,
                                  size: 20,
                                  color: AppColors.activeColor,
                                )
                              ],
                            ),
                            gapH12,
                            AppTextFormField(
                              hintText: 'Search',
                              controller: TextEditingController(),
                            ),
                            gapH24,
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: Sizes.p8, vertical: Sizes.p12),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.calendar_today,
                                    color: AppColors.activeColor,
                                    size: 20,
                                  ),
                                  gapW8,
                                  Expanded(
                                      child: AppText(
                                        'Events',
                                        textStyle:
                                        Theme.of(context).textTheme.bodyMedium,
                                      )),
                                  const CircleAvatar(
                                    radius: 12,
                                    child: Icon(
                                      Icons.add,
                                      size: 20,
                                      color: AppColors.activeColor,
                                    ),
                                  )
                                ],
                              ),
                            ),
                            const Divider(
                              height: 1,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: Sizes.p8, vertical: Sizes.p12),
                              child: Row(
                                children: [
                                  Expanded(
                                      child: AppText(
                                        'Your Events',
                                        textStyle:
                                        Theme.of(context).textTheme.bodyMedium,
                                      )),
                                  const Icon(
                                    Icons.arrow_drop_down_outlined,
                                    color: AppColors.activeColor,
                                    size: 20,
                                  )
                                ],
                              ),
                            ),
                            const Divider(
                              height: 1,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: Sizes.p8, vertical: Sizes.p12),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.calculate,
                                    color: AppColors.activeColor,
                                    size: 20,
                                  ),
                                  gapW8,
                                  Expanded(
                                    child: AppText(
                                      'New EVENT',
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
                                    ),
                                  ),
                                  const Icon(
                                    Icons.arrow_drop_down_outlined,
                                    color: AppColors.activeColor,
                                    size: 20,
                                  )
                                ],
                              ),
                            ),
                            const Divider(
                              height: 1,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: Sizes.p24),
                              child: ListView.builder(
                                itemBuilder: (context, index) {
                                  return ListTile(
                                    minVerticalPadding: 0,
                                    minLeadingWidth: 8,
                                    visualDensity: const VisualDensity(
                                        horizontal: 0, vertical: -4),
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: Sizes.p8, vertical: 0),
                                    leading: menuOptions[index].leading,
                                    title: menuOptions[index].title,
                                    selected: false,
                                    onTap: () {},
                                    titleTextStyle:
                                    menuOptions[index].titleTextStyle,
                                  );
                                },
                                itemCount: menuOptions.length,
                                shrinkWrap: true,
                                physics: const ClampingScrollPhysics(),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                VerticalDivider(),
                gapW32,
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        gapH64,
                        const Align(
                          alignment: Alignment.center,
                          child: AppText('Profile Form setup'),
                        ),
                        gapH16,
                        AppText(
                          'BASIC DETAILS',
                          textStyle:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.txtPrimaryColor,
                                  ),
                        ),
                        gapH16,
                        AppTextFormField(
                          hintText: 'What is the form called?',
                          labelText: 'Form title',
                          controller: TextEditingController(),
                        ),
                        gapH16,
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: AppContainer(
                            showShadow: false,
                            borderColor: AppColors.borderColor,
                            padding: EdgeInsets.zero,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: Sizes.p16,
                                      vertical: Sizes.p20),
                                  child: AppText(
                                    'PERSONAL DETAILS',
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                          color: AppColors.txtPrimaryColor,
                                        ),
                                  ),
                                ),
                                const Divider(
                                  height: 1,
                                ),
                                gapH24,
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: Sizes.p16),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'Email address',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                              suffixIcon: AppIconButton(
                                                icon: Icon(
                                                  Icons.more_vert,
                                                  color: AppColors.activeColor,
                                                ),
                                                onPressed: () {},
                                              ),
                                            ),
                                          ),
                                          gapW16,
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'Mobile number',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                              suffixIcon: AppIconButton(
                                                icon: Icon(
                                                  Icons.more_vert,
                                                  color: AppColors.activeColor,
                                                ),
                                                onPressed: () {},
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      gapH24,
                                      Row(
                                        children: [
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'First name',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                              suffixIcon: AppIconButton(
                                                icon: Icon(
                                                  Icons.more_vert,
                                                  color: AppColors.activeColor,
                                                ),
                                                onPressed: () {},
                                              ),
                                            ),
                                          ),
                                          gapW16,
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'Last name',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                              suffixIcon: AppIconButton(
                                                icon: Icon(
                                                  Icons.more_vert,
                                                  color: AppColors.activeColor,
                                                ),
                                                onPressed: () {},
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      gapH24,
                                      Row(
                                        children: [
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'Gender',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                              suffixIcon: AppIconButton(
                                                icon: Icon(
                                                  Icons.more_vert,
                                                  color: AppColors.activeColor,
                                                ),
                                                onPressed: () {},
                                              ),
                                            ),
                                          ),
                                          gapW16,
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'Date of Birth',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                              suffixIcon: AppIconButton(
                                                icon: Icon(
                                                  Icons.more_vert,
                                                  color: AppColors.activeColor,
                                                ),
                                                onPressed: () {},
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      gapH24,
                                      Row(
                                        children: [
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'City',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                              suffixIcon: AppIconButton(
                                                icon: Icon(
                                                  Icons.more_vert,
                                                  color: AppColors.activeColor,
                                                ),
                                                onPressed: () {},
                                              ),
                                            ),
                                          ),
                                          gapW16,
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'Country',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                              suffixIcon: AppIconButton(
                                                icon: Icon(
                                                  Icons.more_vert,
                                                  color: AppColors.activeColor,
                                                ),
                                                onPressed: () {},
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      gapH24,
                                      Row(
                                        children: [
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'T-shirt size',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                              suffixIcon: AppIconButton(
                                                icon: Icon(
                                                  Icons.more_vert,
                                                  color: AppColors.activeColor,
                                                ),
                                                onPressed: () {},
                                              ),
                                            ),
                                          ),
                                          gapW16,
                                          const Expanded(
                                            child: SizedBox.shrink(),
                                          )
                                        ],
                                      ),
                                      gapH16,
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        gapH24,
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: AppContainer(
                            showShadow: false,
                            borderColor: AppColors.borderColor,
                            padding: EdgeInsets.zero,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: Sizes.p16,
                                      vertical: Sizes.p20),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      AppText(
                                        'PROFESSIONAL DETAILS',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .labelSmall
                                            ?.copyWith(
                                              color: AppColors.txtPrimaryColor,
                                            ),
                                      ),
                                      Theme(
                                        data: ThemeData.light(
                                            useMaterial3: false),
                                        child: Switch(
                                          value: true,
                                          onChanged: (value) {},
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Divider(
                                  height: 1,
                                ),
                                gapH24,
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: Sizes.p16),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'Organization',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                              suffixIcon: AppIconButton(
                                                icon: Icon(
                                                  Icons.more_vert,
                                                  color: AppColors.activeColor,
                                                ),
                                                onPressed: () {},
                                              ),
                                            ),
                                          ),
                                          gapW16,
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'Industry',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                              suffixIcon: AppIconButton(
                                                icon: Icon(
                                                  Icons.more_vert,
                                                  color: AppColors.activeColor,
                                                ),
                                                onPressed: () {},
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      gapH24,
                                      Row(
                                        children: [
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'Years of experience',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                              suffixIcon: AppIconButton(
                                                icon: Icon(
                                                  Icons.more_vert,
                                                  color: AppColors.activeColor,
                                                ),
                                                onPressed: () {},
                                              ),
                                            ),
                                          ),
                                          gapW16,
                                          const Expanded(
                                            child: SizedBox.shrink(),
                                          )
                                        ],
                                      ),
                                      gapH24,
                                      AppText(
                                        'TERMS & CONDITIONS',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .labelSmall
                                            ?.copyWith(
                                              color: AppColors.txtPrimaryColor,
                                            ),
                                      ),
                                      gapH16,
                                      AppTextFormField(
                                        hintText: 'Years of experience',
                                        labelText: '',
                                        readOnly: true,
                                        controller: TextEditingController(),
                                        suffixIcon: AppIconButton(
                                          icon: Icon(
                                            Icons.more_vert,
                                            color: AppColors.activeColor,
                                          ),
                                          onPressed: () {},
                                        ),
                                      ),
                                      gapH16,
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        gapH24,
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: AppContainer(
                            showShadow: false,
                            borderColor: AppColors.borderColor,
                            padding: EdgeInsets.zero,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: Sizes.p16,
                                      vertical: Sizes.p20),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      AppText(
                                        'NETWORKING DETAILS',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .labelSmall
                                            ?.copyWith(
                                              color: AppColors.txtPrimaryColor,
                                            ),
                                      ),
                                      Theme(
                                        data: ThemeData.light(
                                            useMaterial3: false),
                                        child: Switch(
                                          value: true,
                                          onChanged: (value) {},
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Divider(
                                  height: 1,
                                ),
                                gapH24,
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: Sizes.p16),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'Enter Details',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                              suffixIcon: AppIconButton(
                                                icon: Icon(
                                                  Icons.more_vert,
                                                  color: AppColors.activeColor,
                                                ),
                                                onPressed: () {},
                                              ),
                                            ),
                                          ),
                                          gapW16,
                                          const Expanded(
                                            child: SizedBox.shrink(),
                                          )
                                        ],
                                      ),
                                      gapH24,
                                      Row(
                                        children: [
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'Enter price',
                                              labelText: 'Add price',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                            ),
                                          ),
                                          gapW16,
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'Add GST',
                                              labelText: 'Enter %',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                            ),
                                          )
                                        ],
                                      ),
                                      gapH24,
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        gapH24,
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: AppContainer(
                            showShadow: false,
                            borderColor: AppColors.borderColor,
                            padding: EdgeInsets.zero,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: Sizes.p16,
                                      vertical: Sizes.p20),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      AppText(
                                        'GST DETAILS',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .labelSmall
                                            ?.copyWith(
                                              color: AppColors.txtPrimaryColor,
                                            ),
                                      ),
                                      Theme(
                                        data: ThemeData.light(
                                            useMaterial3: false),
                                        child: Switch(
                                          value: true,
                                          onChanged: (value) {},
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Divider(
                                  height: 1,
                                ),
                                gapH24,
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: Sizes.p16),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'Organization name',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                            ),
                                          ),
                                          gapW16,
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'GST number',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                            ),
                                          )
                                        ],
                                      ),
                                      gapH24,
                                      Row(
                                        children: [
                                          Expanded(
                                            child: AppTextFormField(
                                              hintText: 'Organization name',
                                              labelText: '',
                                              readOnly: true,
                                              controller:
                                                  TextEditingController(),
                                            ),
                                          ),
                                          gapW16,
                                          const Expanded(
                                            child: SizedBox.shrink(),
                                          )
                                        ],
                                      ),
                                      gapH24,
                                      const AppText('TERMS & CONDITIONS'),
                                      gapH24,
                                      AppTextFormField(
                                        hintText: 'Terms & conditions',
                                        labelText: '',
                                        readOnly: true,
                                        controller: TextEditingController(),
                                      ),
                                      gapH24,
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        gapH64,
                      ],
                    ),
                  ),
                ),
                gapW64,
              ],
            ),
          ),
          Container(
            child: Column(
              children: [
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AppTxtButton(
                      title: 'Back',
                      onPressed: () {
                        context.pop();
                      },
                    ),
                    gapW16,
                    AppButton(
                      'Save & Continue',
                      onPressed: () {
                        //context.goNamed(AppRoute.createTicketPage.name);
                      },
                    ),
                    gapW64,
                  ],
                ),
                const Divider(),
                gapH4,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
