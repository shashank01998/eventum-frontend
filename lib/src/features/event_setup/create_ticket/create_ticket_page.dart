import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_chcekbox.dart';
import 'package:components/common_widget/app_date_picket.dart';
import 'package:components/common_widget/app_icon_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/common_widget/app_time_picker.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/common_widget/price_txt_widget.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/widget/left_slider.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/src/shared_widget/common_day_widget.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:styled_text/tags/styled_text_tag_action.dart';
import 'package:styled_text/widgets/styled_text.dart';

class CreateTicketPage extends StatelessWidget {
  CreateTicketPage({super.key});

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
                const VerticalDivider(),
                gapW32,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      gapH64,
                      const Align(
                          alignment: Alignment.center,
                          child: AppText('Ticket Details')),
                      gapH64,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AppButton(
                            'Create New Ticket',
                            onPressed: () {},
                          ),
                          gapW64,
                        ],
                      ),
                      Expanded(
                        child: Theme(
                          data: Theme.of(context).copyWith(
                            canvasColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                          ),
                          child: ReorderableListView(
                            children: List.generate(
                              4,
                              (index) => TicketItem(
                                key: Key('$index'),
                                index: index,
                              ),
                            ),
                            onReorder: (int oldIndex, int newIndex) {
                              /* setState(() {
                                if (oldIndex < newIndex) {
                                  newIndex -= 1;
                                }*/
                              /* final int item = _items.removeAt(oldIndex);
                                _items.insert(newIndex, item);*/
                            },
                            proxyDecorator: (child, index, animation) {
                              return Material(
                                elevation: 0,
                                shadowColor: Colors.black.withOpacity(0.5),
                                color: Colors.transparent,
                                child: child,
                              );
                            },
                            buildDefaultDragHandles: false,
                          ),
                        ),
                      ),
                      /* gapH12,
                      AdditinoalDetailsWidget(),
                      gapH48,*/
                    ],
                  ),
                ),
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
                        context.goNamed(AppRoute.profileFormSetupPage.name);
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

class TicketItem extends StatefulWidget {
  const TicketItem({super.key, required this.index});

  final int index;

  @override
  State<TicketItem> createState() => _TicketItemState();
}

class _TicketItemState extends State<TicketItem> {
  bool showAdditionalSetting = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            ReorderableDragStartListener(
              index: widget.index,
              child: Container(
                width: 20,
                height: 44,
                decoration: const BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(Sizes.p8),
                    bottomLeft: Radius.circular(Sizes.p8),
                  ),
                ),
                child: const Align(
                  alignment: Alignment.centerRight,
                  child: Icon(
                    Icons.drag_indicator,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: Sizes.p8),
                child: Container(
                  padding: const EdgeInsets.all(Sizes.p16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(Sizes.p8),
                    border: showAdditionalSetting
                        ? Border.all(color: AppColors.primaryColor, width: 4)
                        : null,
                    boxShadow: showAdditionalSetting
                        ? null
                        : [
                            const BoxShadow(
                                offset: Offset(-1, -1),
                                color: Colors.black12,
                                blurRadius: 10)
                          ],
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  'Student pass',
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: AppColors.txtPrimaryColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                                gapH8,
                                StyledText(
                                  text: '17th and 18th',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: AppColors.txtPrimaryColor,
                                      ),
                                  tags: {
                                    'link': StyledTextActionTag(
                                      (String? text,
                                          Map<String?, String?> attrs) {
                                        print(attrs);
                                        final String? link = attrs['href'];
                                        print(link);
                                        LaunchUrlHelper.launch(link ?? '');
                                      },
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            decoration:
                                                TextDecoration.underline,
                                            decorationColor:
                                                AppColors.errorColor,
                                            color: AppColors.errorColor,
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                  },
                                ),
                                gapH4,
                                AppText(
                                  'Workshops, Academic summit, Grand conference and Expo',
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(
                                        color: AppColors.infoColor,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          const CommonDayWidget(
                            dayCount: 2,
                          )
                        ],
                      ),
                      gapH24,
                      Visibility(
                        visible: true,
                        replacement: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                gapW4,
                                Visibility(
                                  visible: true,
                                  replacement: SizedBox.shrink(),
                                  child: PriceTxtWidget(
                                    price: '100',
                                    abbr: '+ 32423 (18% GST)',
                                  ),
                                ),
                                Expanded(child: SizedBox.shrink()),
                                gapW4,
                              ],
                            ),
                            gapH12,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Visibility(
                                  visible: true,
                                  replacement: SizedBox.shrink(),
                                  child: Row(
                                    children: [
                                      AppText(
                                        '100',
                                        textStyle: TextStyle(
                                            decoration:
                                                TextDecoration.lineThrough,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      gapW8,
                                      AppText(
                                        '18% off discount',
                                        textStyle: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.success2Color),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const Visibility(
                                  visible: true,
                                  child: PriceTxtWidget(
                                    price: '100',
                                    abbr: '+ 100 (10}% GST)',
                                  ),
                                ),
                                Expanded(
                                    child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    InkWell(
                                        onTap: () {
                                          setState(() {
                                            showAdditionalSetting =
                                                !showAdditionalSetting;
                                          });
                                        },
                                        child: const Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            AppText('Additional Details'),
                                            Icon(Icons.arrow_drop_down)
                                          ],
                                        )),
                                  ],
                                )),
                                gapW16,
                              ],
                            ),
                            const Visibility(
                              visible: true,
                              child: Row(
                                children: [
                                  AppText(
                                    '100',
                                    textStyle: TextStyle(
                                        decoration: TextDecoration.lineThrough,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  gapW8,
                                  AppText(
                                    '10% off discount',
                                    textStyle: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.success2Color),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            gapW64,
          ],
        ),
        Visibility(
          visible: showAdditionalSetting,
          child: Padding(
            padding: const EdgeInsets.only(left: Sizes.p24, right: Sizes.p64),
            child: AdditionalDetailsWidget(
              onClose: () {
                setState(() {
                  showAdditionalSetting = false;
                });
              },
            ),
          ),
        ),
      ],
    );
  }
}

class AdditionalDetailsWidget extends StatelessWidget {
  const AdditionalDetailsWidget({
    super.key,
    required this.onClose,
  });

  final Function() onClose;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primaryColor),
        borderRadius: BorderRadius.circular(Sizes.p8),
        color: AppColors.bgGreyColor,
      ),
      //padding: EdgeInsets.all(Sizes.p16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              gapW16,
              Expanded(
                child: AppText(
                  'Additional Details',
                  textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.txtPrimaryColor,
                      ),
                ),
              ),
              AppIconButton(
                icon: const Icon(Icons.close),
                onPressed: onClose,
              ),
              gapW4,
            ],
          ),
          const Divider(
            height: 1,
          ),
          Padding(
            padding: const EdgeInsets.all(Sizes.p16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // gapH24,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            'SCHEDULING',
                            textStyle: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.txtPrimaryColor,
                                ),
                          ),
                          gapH24,
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: AppDatePicker(
                                  firstDate: DateTime.now(),
                                  lastDate: DateTime.now()
                                      .add(const Duration(days: 365)),
                                  hintText: 'MM/dd/YYYY',
                                  labelText: 'Event Start',
                                  controller: TextEditingController(),
                                  fillColor: Colors.white,
                                ),
                              ),
                              gapW16,
                              Expanded(
                                child: AppTimePicker(
                                  hintText: 'HH:mm',
                                  labelText: 'Start time',
                                  controller: TextEditingController(),
                                  fillColor: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          gapH24,
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: AppDatePicker(
                                  firstDate: DateTime.now(),
                                  lastDate: DateTime.now()
                                      .add(const Duration(days: 365)),
                                  hintText: 'MM/dd/YYYY',
                                  labelText: 'Event end',
                                  controller: TextEditingController(),
                                  fillColor: Colors.white,
                                ),
                              ),
                              gapW16,
                              Expanded(
                                child: AppTimePicker(
                                  hintText: 'HH:mm',
                                  labelText: 'Start time',
                                  controller: TextEditingController(),
                                  fillColor: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    gapW32,
                    SizedBox(
                      width: 300,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            'VISIBILTY',
                            textStyle: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.txtPrimaryColor,
                                ),
                          ),
                          gapH24,
                          Row(
                            children: [
                              Expanded(
                                child: AppCheckBox(
                                  title: 'Hidden',
                                  value: false,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: AppCheckBox(
                                  title: 'Hidden when not on sale',
                                  value: false,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
                gapH24,
                AppText(
                  'TICKET COST',
                  textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.txtPrimaryColor,
                      ),
                ),
                gapH24,
                Row(
                  children: [
                    Expanded(
                      child: AppTextFormField(
                        hintText: 'Enter here',
                        labelText: 'Quantity available',
                        controller: TextEditingController(),
                        fillColor: Colors.white,
                      ),
                    ),
                    gapW16,
                    Expanded(
                      child: AppTextFormField(
                        hintText: 'Enter here',
                        labelText: 'Quantity available',
                        controller: TextEditingController(),
                        fillColor: Colors.white,
                      ),
                    ),
                    gapW16,
                    Expanded(
                      child: AppTextFormField(
                        hintText: 'Enter here',
                        labelText: 'Quantity available',
                        controller: TextEditingController(),
                        fillColor: Colors.white,
                      ),
                    )
                  ],
                ),
                gapH24,
                AppText(
                  'TICKET QUANTITY',
                  textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.txtPrimaryColor,
                      ),
                ),
                gapH24,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppTextFormField(
                            hintText: 'Enter here',
                            labelText: 'Quantity available',
                            controller: TextEditingController(),
                            fillColor: Colors.white,
                          ),
                          gapH4,
                          AppText(
                            'Leave blank for unlimited ticket',
                            textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                              fontSize: 12,
                              color: AppColors.txtSecondaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    gapW16,
                    Expanded(
                      child: AppTextFormField(
                        hintText: 'Enter here',
                        labelText: 'Quantity available',
                        controller: TextEditingController(),
                        fillColor: Colors.white,
                      ),
                    ),
                    gapW16,
                    Expanded(
                      child: AppTextFormField(
                        hintText: 'Enter here',
                        labelText: 'Quantity available',
                        controller: TextEditingController(),
                        fillColor: Colors.white,
                      ),
                    )
                  ],
                ),
                gapH24,
                AppText(
                  'TAXES & COMMISSION',
                  textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.txtPrimaryColor,
                      ),
                ),
                gapH24,
                const AppCheckBox(
                  title:
                      'Absorb taxes: The fees will be deducted from your ticket revenue ',
                  value: false,
                ),
                gapH16,
                Row(
                  children: [
                    Expanded(
                      child: AppTextFormField(
                        hintText: '',
                        labelText: 'GST 18%',
                        controller: TextEditingController(),
                        fillColor: Colors.white,
                      ),
                    ),
                    gapW16,
                    Expanded(
                      child: AppTextFormField(
                        hintText: '',
                        labelText: 'Gateway Fees',
                        controller: TextEditingController(),
                        fillColor: Colors.white,
                      ),
                    ),
                    gapW16,
                  ],
                ),
                gapH32,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AppTxtButton(
                      title: 'Cancel',
                      onPressed: () {},
                    ),
                    gapW16,
                    AppButton(
                      'Save',
                      onPressed: () {},
                    )
                  ],
                ),
                gapH4,
              ],
            ),
          )
        ],
      ),
    );
  }
}
