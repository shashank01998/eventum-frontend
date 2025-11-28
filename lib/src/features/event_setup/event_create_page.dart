import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_date_picket.dart';
import 'package:components/common_widget/app_drop_down_field.dart';
import 'package:components/common_widget/app_icon_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/common_widget/app_time_picker.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/features/event_setup/create_ticket/create_ticket_page.dart';
import 'package:eventum_app/src/features/event_setup/widget/selectable_buttons.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/widget/left_slider.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:quill_html_editor/quill_html_editor.dart';  // Disabled - causes web crash

class EventCreatePage extends StatefulWidget {
  const EventCreatePage({super.key});

  @override
  State<EventCreatePage> createState() => _EventCreatePageState();
}

class _EventCreatePageState extends State<EventCreatePage> {
  // final QuillEditorController controller = QuillEditorController();  // Disabled with quill_html_editor
  int selectedPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                LefDrawer(),
                gapW32,
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 800,
                        child: getMainPage(selectedPageIndex),
                      ),
                    ],
                  ),
                ),
                gapW32,
              ],
            ),
          ),
          BottomPanel(
            onClickSave: () {
              setState(() {
                selectedPageIndex = selectedPageIndex + 1;
              });
            },
            onClickBack: () {
              setState(() {
                selectedPageIndex = selectedPageIndex - 1;
              });
            },
          ),
        ],
      ),
    );
  }
}

Widget getMainPage(int index) {
  switch (index) {
    case 0:
      return EventCreateWidget();
    case 1:
      return CreateTicketWidget();
    case 2:
      return const ProfileFormSetupWidget();
    case 3:
      return HotemFormSetupWidget();
    case 4:
      return InvoiceFormSetupWidget();
    default:
      return const SizedBox.shrink();
  }
}

class LefDrawer extends StatelessWidget {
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
        Icons.event_note_outlined,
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
        Icons.confirmation_num_outlined,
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
        Icons.feed_outlined,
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
        Icons.hotel_outlined,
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
        Icons.people_alt_outlined,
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

  LefDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 250,
          child: Drawer(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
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
                          ),
                        ),
                        PopupMenuButton(
                          itemBuilder: (context) {
                            return [
                              PopupMenuItem(
                                padding: EdgeInsets.zero,
                                child: Padding(
                                  padding: const EdgeInsets.all(Sizes.p16),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: AppText(
                                              'UMO Design Foundation',
                                              textStyle: Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge
                                                  ?.copyWith(
                                                      color: Colors.black),
                                            ),
                                          ),
                                          const Icon(
                                            Icons.check,
                                            color: AppColors.primaryColor,
                                          )
                                        ],
                                      ),
                                      gapH8,
                                      AppText(
                                        'umofoundation@umo.design',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .labelLarge
                                            ?.copyWith(
                                              fontSize: 12,
                                              color: AppColors.txtPrimaryColor,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const PopupMenuItem(
                                height: 1,
                                child: Divider(
                                  height: 1,
                                ),
                              ),
                              PopupMenuItem(
                                padding: EdgeInsets.zero,
                                child: AppTxtButton(
                                  title: 'Organization settings',
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.txtPrimaryColor,
                                      ),
                                  onPressed: () {},
                                  isLeftIcon: true,
                                  icon: const Icon(
                                    Icons.settings,
                                    color: AppColors.txtSecondaryColor,
                                  ),
                                ),
                              ),
                              const PopupMenuItem(
                                height: 1,
                                child: Divider(
                                  height: 1,
                                ),
                              ),
                              PopupMenuItem(
                                padding: EdgeInsets.zero,
                                child: AppTxtButton(
                                  title: 'Logout',
                                  onPressed: () {},
                                  isLeftIcon: true,
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.txtPrimaryColor,
                                      ),
                                  icon: const Icon(
                                    Icons.logout,
                                    color: AppColors.txtSecondaryColor,
                                  ),
                                ),
                              ),
                            ];
                          },
                          surfaceTintColor: Colors.white,
                          color: Colors.white,
                          offset: const Offset(10, 20),
                          elevation: 20,
                          child: const Icon(
                            Icons.more_vert,
                            size: 20,
                            color: AppColors.activeColor,
                          ),
                        ),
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
                            textStyle: Theme.of(context).textTheme.bodyMedium,
                          )),
                          const CircleAvatar(
                            radius: 12,
                            backgroundColor: AppColors.grey50Color,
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
                            textStyle: Theme.of(context).textTheme.bodyMedium,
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
                            Icons.event,
                            color: AppColors.activeColor,
                            size: 20,
                          ),
                          gapW8,
                          Expanded(
                            child: AppText(
                              'New EVENT',
                              textStyle: Theme.of(context).textTheme.bodyMedium,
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
                            titleTextStyle: menuOptions[index].titleTextStyle,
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
      ],
    );
  }
}

class EventCreateWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.center,
            child: AppText(
              'Event Details',
              textStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.txtPrimaryColor,
                  ),
            ),
          ),
          AppText(
            'EVENT TYPE',
            textStyle: Theme.of(context).textTheme.labelSmall,
          ),
          gapH16,
          AppDropdownInput<String>(
            hintText: 'Select here',
            labelText: 'Event Type',
            getLabel: (value) => value,
            value: null,
            options: const ['Meetup', 'Conference', 'Contest'],
            onChanged: (value) {},
          ),
          gapH24,
          AppText(
            'EVENT PRICING',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700, color: AppColors.txtPrimaryColor),
          ),
          gapH16,
          Row(
            children: [
              Expanded(
                child: AppButton(
                  'Free',
                  textStyle: Theme.of(context)
                      .textTheme
                      .labelSmall
                      ?.copyWith(color: AppColors.primaryColor),
                  backgroundColor: const Color(0xFFFAF6FD),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                      side: const BorderSide(color: AppColors.primaryColor)),
                  onPressed: () {},
                  minimumSize: const Size(100, 40),
                ),
              ),
              gapW16,
              Expanded(
                child: AppButton(
                  'Paid',
                  minimumSize: const Size(100, 40),
                  onPressed: () {},
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                      side: const BorderSide(color: AppColors.primaryColor)),
                ),
              ),
            ],
          ),
          gapH24,
          AppText(
            'EVENT DETAILS',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700, color: AppColors.txtPrimaryColor),
          ),
          gapH16,
          AppTextFormField(
            hintText: 'Enter here',
            labelText: 'Event Title',
            controller: TextEditingController(),
          ),
          gapH16,
          AppTextFormField(
            hintText: 'Tell us more about your event...',
            labelText: 'Description',
            controller: TextEditingController(),
            maxLines: 5,
          ),
          gapH24,
          AppText(
            'SCHEDULE THE EVENT',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700, color: AppColors.txtPrimaryColor),
          ),
          gapH16,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AppDatePicker(
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                  hintText: 'MM/dd/YYYY',
                  labelText: 'Event Start',
                  controller: TextEditingController(),
                ),
              ),
              gapW16,
              Expanded(
                child: AppTimePicker(
                  hintText: 'HH:mm',
                  labelText: 'Start time',
                  controller: TextEditingController(),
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
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                  hintText: 'MM/dd/YYYY',
                  labelText: 'Event end',
                  controller: TextEditingController(),
                ),
              ),
              gapW16,
              Expanded(
                child: AppTimePicker(
                  hintText: 'HH:mm',
                  labelText: 'Start time',
                  controller: TextEditingController(),
                ),
              ),
            ],
          ),
          gapH24,
          AppText(
            'VENUE DETAILS',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700, color: AppColors.txtPrimaryColor),
          ),
          gapH16,
          AppTextFormField(
            hintText: 'Select',
            labelText: 'View on map ',
            controller: TextEditingController(),
            prefixIcon: Icon(Icons.location_on),
          ),
          gapH16,
          AppTextFormField(
            hintText: 'Enter here',
            labelText: 'Address',
            controller: TextEditingController(),
          ),
          gapH24,
          AppText(
            'WHAT DO YOU WANT TO INCLUDE?',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700, color: AppColors.txtPrimaryColor),
          ),
          gapH24,
          const SelectableButtons(),
          gapH24,
          AppText(
            'CONTACT DETAILS',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700, color: AppColors.txtPrimaryColor),
          ),
          gapH16,
          Row(
            children: [
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'Contact number',
                  controller: TextEditingController(),
                ),
              ),
              gapW16,
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'Email address',
                  controller: TextEditingController(),
                ),
              ),
            ],
          ),
          gapH24,
          AppText(
            'ADD SOCIAL LINKS',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700, color: AppColors.txtPrimaryColor),
          ),
          gapH16,
          AppTextFormField(
            hintText: 'Add URL',
            labelText: 'Website Link',
            controller: TextEditingController(),
            prefixIcon: const Padding(
              padding: EdgeInsets.only(left: 8.0, right: 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.link),
                  gapW8,
                  Text(
                    'https://x.com/',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16.0,
                    ),
                  ),
                ],
              ),
            ),
          ),
          gapH16,
          AppTextFormField(
            hintText: 'Add URL',
            labelText: 'Twitter Handle',
            controller: TextEditingController(),
            prefixIcon: const Padding(
              padding: EdgeInsets.only(left: 8.0, right: 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.link),
                  gapW8,
                  Text(
                    'https://x.com/',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16.0,
                    ),
                  ),
                ],
              ),
            ),
          ),
          gapH16,
          AppTextFormField(
            hintText: 'Add URL',
            labelText: 'Linkdin URL',
            controller: TextEditingController(),
            prefixIcon: const Padding(
              padding: EdgeInsets.only(left: 8.0, right: 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.link),
                  gapW8,
                  Text(
                    'https://in.linkdin.com/',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16.0,
                    ),
                  ),
                ],
              ),
            ),
          ),
          gapH16,
          AppTextFormField(
            hintText: 'Add URL',
            labelText: 'Youtube URL',
            controller: TextEditingController(),
            prefixIcon: const Padding(
              padding: EdgeInsets.only(left: 8.0, right: 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.link),
                  gapW8,
                  Text(
                    'https://youtube.com/',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16.0,
                    ),
                  ),
                ],
              ),
            ),
          ),
          gapH24,
          AppText(
            'ADD EVENT AMBASSADORS',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700, color: AppColors.txtPrimaryColor),
          ),
          gapH24,
          AppTextFormField(
            hintText: 'Enter here',
            labelText: 'Name',
            controller: TextEditingController(),
          ),
          gapH24,
          AppTextFormField(
            hintText: 'Enter here',
            labelText: 'Organization',
            controller: TextEditingController(),
          ),
          gapH24,
          Row(
            children: [
              Expanded(
                child: AppTextFormField(
                  hintText: 'Enter here',
                  labelText: 'Industry',
                  controller: TextEditingController(),
                ),
              ),
              gapW16,
              Expanded(
                child: AppTextFormField(
                  hintText: 'Enter here',
                  labelText: 'Years of experiance',
                  controller: TextEditingController(),
                ),
              ),
            ],
          ),
          gapH24,
          AppTxtButton(
            title: 'Add ambassador',
            isLeftIcon: true,
            icon: const Icon(
              Icons.add,
            ),
            onPressed: () {},
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Sizes.p8),
                side: const BorderSide(color: AppColors.primaryColor)),
          ),
          gapH24,
          AppText(
            'EVENT LOGO',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700, color: AppColors.txtPrimaryColor),
          ),
          gapH16,
          AppContainer(
            bgColor: AppColors.grey50Color,
            padding: const EdgeInsets.symmetric(
                horizontal: Sizes.p12, vertical: Sizes.p24),
            child: Row(
              children: [
                const AppContainer(
                  padding: EdgeInsets.all(Sizes.p12),
                  showShadow: false,
                  child: Icon(
                    Icons.image_outlined,
                  ),
                ),
                gapW12,
                Expanded(
                  child: AppText(
                    'Upload a logo. Recommended size is 256x256px, JPG, PNG, max 3MB.',
                    textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppColors.txtSecondaryColor),
                  ),
                ),
                gapW12,
                AppTxtButton(
                  title: 'Upload',
                  minimumSize: const Size(66, 35),
                  textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.primaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w500),
                  onPressed: () {},
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: const BorderSide(color: AppColors.primaryColor),
                  ),
                )
              ],
            ),
          ),
          gapH24,
          AppText(
            'EVENT COVER IMAGE',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700, color: AppColors.txtPrimaryColor),
          ),
          gapH24,
          Row(
            children: [
              Expanded(
                child: AppContainer(
                    padding: const EdgeInsets.all(Sizes.p48),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.cloud_upload_outlined,
                          size: Sizes.p64,
                          color: AppColors.greyIcon,
                        ),
                        gapH32,
                        AppText(
                          'Drag and drop an image',
                          textStyle:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        gapH8,
                        AppText(
                          'Upload a cover image in JPG or PNG format, no larger than 10MB.',
                          textStyle:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    fontWeight: FontWeight.w400,
                                  ),
                        ),
                        gapH24,
                        AppTxtButton(
                          title: 'Upload',
                          minimumSize: const Size(66, 35),
                          textStyle: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(
                                  color: AppColors.primaryColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500),
                          onPressed: () {},
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side:
                                const BorderSide(color: AppColors.primaryColor),
                          ),
                        )
                      ],
                    )),
              ),
            ],
          ),
          gapH24,
          gapH64,
        ],
      ).paddingAll(Sizes.p48),
    );
  }
}

class BottomPanel extends StatelessWidget {
  const BottomPanel({
    super.key,
    required this.onClickSave,
    required this.onClickBack,
  });

  final Function() onClickSave;
  final Function() onClickBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            AppTxtButton(
              title: 'Back',
              onPressed: onClickBack,
            ),
            gapW16,
            AppButton(
              'Save & Continue',
              onPressed: onClickSave,
            ),
            gapW64,
          ],
        ),
        const Divider(),
        gapH4,
      ],
    );
  }
}

class CreateTicketWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        gapH64,
         Align(
            alignment: Alignment.center, child: AppText('Ticket Details',textStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.txtPrimaryColor,
        ),)),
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
          child: ReorderableListView(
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
                shape: RoundedRectangleBorder(
                  side:
                      const BorderSide(color: AppColors.primaryColor, width: 4),
                  borderRadius: BorderRadius.circular(Sizes.p8),
                ),
                child: child,
              );
            },
            buildDefaultDragHandles: false,
            children: List.generate(
              4,
              (index) => TicketItem(
                key: Key('$index'),
                index: index,
              ),
            ),
          ),
        ),
        /* gapH12,
                      AdditinoalDetailsWidget(),
                      gapH48,*/
      ],
    );
  }
}

class ProfileFormSetupWidget extends StatelessWidget {
  const ProfileFormSetupWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gapH64,
          Align(
            alignment: Alignment.center,
            child: AppText(
              'Attendee profile form',
              textStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.txtPrimaryColor,
                  ),
            ),
          ),
          gapH16,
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
                        horizontal: Sizes.p16, vertical: Sizes.p20),
                    child: AppText(
                      'PERSONAL DETAILS',
                      textStyle:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.txtPrimaryColor,
                              ),
                    ),
                  ),
                  const Divider(
                    height: 1,
                  ),
                  gapH24,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: AppTextFormField(
                                hintText: 'Email address',
                                labelText: '',
                                readOnly: true,
                                controller: TextEditingController(),
                                suffixIcon: AppIconButton(
                                  icon: const Icon(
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
                                controller: TextEditingController(),
                                suffixIcon: AppIconButton(
                                  icon: const Icon(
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
                                controller: TextEditingController(),
                                suffixIcon: AppIconButton(
                                  icon: const Icon(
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
                                controller: TextEditingController(),
                                suffixIcon: AppIconButton(
                                  icon: const Icon(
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
                                controller: TextEditingController(),
                                suffixIcon: AppIconButton(
                                  icon: const Icon(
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
                                controller: TextEditingController(),
                                suffixIcon: AppIconButton(
                                  icon: const Icon(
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
                                controller: TextEditingController(),
                                suffixIcon: AppIconButton(
                                  icon: const Icon(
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
                                controller: TextEditingController(),
                                suffixIcon: AppIconButton(
                                  icon: const Icon(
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
                                controller: TextEditingController(),
                                suffixIcon: AppIconButton(
                                  icon: const Icon(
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
                        horizontal: Sizes.p16, vertical: Sizes.p20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText(
                          'PROFESSIONAL DETAILS',
                          textStyle:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.txtPrimaryColor,
                                  ),
                        ),
                        Theme(
                          data: ThemeData.light(useMaterial3: false),
                          child: Switch(
                            value: true,
                            onChanged: (value) {},
                            activeColor: AppColors.primaryColor,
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
                    padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: AppTextFormField(
                                hintText: 'Organization',
                                labelText: '',
                                readOnly: true,
                                controller: TextEditingController(),
                                suffixIcon: AppIconButton(
                                  icon: const Icon(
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
                                controller: TextEditingController(),
                                suffixIcon: AppIconButton(
                                  icon: const Icon(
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
                                controller: TextEditingController(),
                                suffixIcon: AppIconButton(
                                  icon: const Icon(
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
                          textStyle:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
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
                            icon: const Icon(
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
                        horizontal: Sizes.p16, vertical: Sizes.p20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText(
                          'NETWORKING DETAILS',
                          textStyle:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.txtPrimaryColor,
                                  ),
                        ),
                        Theme(
                          data: ThemeData.light(useMaterial3: false),
                          child: Switch(
                            value: true,
                            onChanged: (value) {},
                            activeColor: AppColors.primaryColor,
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
                    padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: AppTextFormField(
                                hintText: 'Enter Details',
                                labelText: '',
                                readOnly: true,
                                controller: TextEditingController(),
                                suffixIcon: AppIconButton(
                                  icon: const Icon(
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
                                controller: TextEditingController(),
                              ),
                            ),
                            gapW16,
                            Expanded(
                              child: AppTextFormField(
                                hintText: 'Add GST',
                                labelText: 'Enter %',
                                readOnly: true,
                                controller: TextEditingController(),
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
                        horizontal: Sizes.p16, vertical: Sizes.p20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText(
                          'GST DETAILS',
                          textStyle:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.txtPrimaryColor,
                                  ),
                        ),
                        Theme(
                          data: ThemeData.light(useMaterial3: false),
                          child: Switch(
                            value: true,
                            onChanged: (value) {},
                            activeColor: AppColors.primaryColor,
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
                    padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: AppTextFormField(
                                hintText: 'Organization name',
                                labelText: '',
                                readOnly: true,
                                controller: TextEditingController(),
                              ),
                            ),
                            gapW16,
                            Expanded(
                              child: AppTextFormField(
                                hintText: 'GST number',
                                labelText: '',
                                readOnly: true,
                                controller: TextEditingController(),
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
                                controller: TextEditingController(),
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
    );
  }
}

class HotemFormSetupWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gapH64,
          AppText(
            'ACCOMODATION DETAILS',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.txtPrimaryColor,
                ),
          ),
          gapH32,
          AppTextFormField(
            hintText: 'Enter here...',
            labelText: 'Hotel name',
            controller: TextEditingController(),
          ),
          gapH24,
          AppTextFormField(
            hintText: 'Enter here...',
            labelText: 'Add location',
            controller: TextEditingController(),
          ),
          gapH24,
          AppText(
            'SINGLE OCCUPANCY DETAILS',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.txtPrimaryColor,
                ),
          ),
          gapH24,
          Row(
            children: [
              Expanded(
                child: AppDropdownInput<String>(
                  hintText: 'Select here',
                  labelText: 'Currency',
                  getLabel: (value) => value,
                  value: null,
                  options: const ['INR', 'USD'],
                  onChanged: (value) {},
                ),
              ),
              gapW16,
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'Room Coast',
                  controller: TextEditingController(),
                ),
              ),
            ],
          ),
          gapH24,
          Row(
            children: [
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'No of rooms available',
                  controller: TextEditingController(),
                ),
              ),
              gapW16,
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'Add room numbers',
                  controller: TextEditingController(),
                ),
              ),
            ],
          ),
          gapH24,
          Row(
            children: [
              Expanded(
                child: AppDropdownInput<String>(
                  labelText: 'No of guests allowed',
                  hintText: 'Select here',
                  getLabel: (value) => value,
                  value: null,
                  options: List.generate(4, (index) => '${index + 1}'),
                  onChanged: (value) {},
                ),
              ),
              gapW16,
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'Show gust name while selection',
                  controller: TextEditingController(),
                ),
              ),
            ],
          ),
          gapH32,
          AppText(
            'DOUBLE OCCUPANCY DETAILS',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.txtPrimaryColor,
                ),
          ),
          gapH24,
          Row(
            children: [
              Expanded(
                child: AppDropdownInput<String>(
                  labelText: 'Currency',
                  hintText: 'Select here',
                  getLabel: (value) => value,
                  value: null,
                  options: const ['INR', 'USD'],
                  onChanged: (value) {},
                ),
              ),
              gapW16,
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'Room Coat',
                  controller: TextEditingController(),
                ),
              ),
            ],
          ),
          gapH24,
          Row(
            children: [
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'No of rooms available',
                  controller: TextEditingController(),
                ),
              ),
              gapW16,
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'Add room numbers',
                  controller: TextEditingController(),
                ),
              ),
            ],
          ),
          gapH24,
          Row(
            children: [
              Expanded(
                child: AppDropdownInput<String>(
                  labelText: 'No of guests allowed',
                  hintText: 'Select here',
                  getLabel: (value) => value,
                  value: null,
                  options: const ['1', '2'],
                  onChanged: (value) {},
                ),
              ),
              gapW16,
              Expanded(
                child: AppDropdownInput<String>(
                  labelText: 'Show gust name while selection',
                  hintText: 'Select here',
                  getLabel: (value) => value,
                  value: 'Yes',
                  options: const ['Yes', 'No'],
                  onChanged: (value) {},
                ),
              ),
            ],
          ),
          gapH32,
          AppText(
            'TAXES & COMMISSION',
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
                  hintText: '',
                  labelText: 'GST',
                  controller: TextEditingController(),
                ),
              ),
              gapW16,
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'Gateway Fees',
                  controller: TextEditingController(),
                ),
              ),
            ],
          ),
          gapH32,
          AppText(
            'CHECK-IN AND CHECK-OUT DETAILS',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.txtPrimaryColor,
                ),
          ),
          gapH24,
          Row(
            children: [
              Expanded(
                child: AppTimePicker(
                  hintText: '',
                  labelText: 'Check-in time',
                  controller: TextEditingController(),
                ),
              ),
              gapW16,
              Expanded(
                child: AppTimePicker(
                  hintText: '',
                  labelText: 'Check-out time',
                  controller: TextEditingController(),
                ),
              ),
            ],
          ),
          gapH24,
          AppTextFormField(
            hintText: '',
            labelText: 'Description',
            controller: TextEditingController(),
          ),
          gapH32,
          AppText(
            'TERMS & CONDITIONS',
            textStyle: Theme.of(context).textTheme.labelSmall,
          ),
          gapH24,
          AppTextFormField(
            hintText: '',
            labelText: 'Description',
            controller: TextEditingController(),
          ),
          gapH32,
          AppText(
            'HOTEL AND ROOM IMAGES',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.txtPrimaryColor,
                ),
          ),
          gapH24,
          SizedBox(
            height: 400,
            child: Row(
              children: [
                Expanded(
                  child: AppContainer(
                    bgColor: AppColors.bgGreyColor,
                    child: Center(
                      child: Icon(Icons.image_outlined),
                    ),
                  ),
                ),
                gapW16,
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Expanded(
                                child: AppContainer(
                              bgColor: AppColors.bgGreyColor,
                              child: Center(
                                child: Icon(Icons.image_outlined),
                              ),
                            )),
                            gapH16,
                            Expanded(
                                child: AppContainer(
                              bgColor: AppColors.bgGreyColor,
                              child: Center(
                                child: Icon(Icons.image_outlined),
                              ),
                            )),
                          ],
                        ),
                      ),
                      gapW16,
                      Expanded(
                        child: Column(
                          children: [
                            Expanded(
                                child: AppContainer(
                              bgColor: AppColors.bgGreyColor,
                              child: Center(
                                child: Icon(Icons.image_outlined),
                              ),
                            )),
                            gapH16,
                            Expanded(
                                child: AppContainer(
                              bgColor: AppColors.bgGreyColor,
                              child: Center(
                                child: Icon(Icons.image_outlined),
                              ),
                            )),
                          ],
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          gapH64,
        ],
      ),
    );
  }
}

class InvoiceFormSetupWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gapH64,
          AppText(
            'ADD INVOICE LOGO',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.txtPrimaryColor,
            ),
          ),
          gapH24,
          AppContainer(
            bgColor: AppColors.grey50Color,
            padding: const EdgeInsets.symmetric(
                horizontal: Sizes.p12, vertical: Sizes.p24),
            child: Row(
              children: [
                const AppContainer(
                  padding: EdgeInsets.all(Sizes.p12),
                  showShadow: false,
                  child: Icon(
                    Icons.image_outlined,
                  ),
                ),
                gapW12,
                Expanded(
                  child: AppText(
                    'Upload a logo. Recommended size is 256x256px, JPG, PNG, max 3MB.',
                    textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppColors.txtSecondaryColor),
                  ),
                ),
                gapW12,
                AppTxtButton(
                  title: 'Upload',
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: const BorderSide(color: AppColors.primaryColor),
                  ),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          gapH32,
          AppText(
            'INVOICE DETAILS',
            textStyle: Theme.of(context).textTheme.labelSmall,
          ),
          gapH24,
          Row(
            children: [
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'Invoice Sequence No',
                  controller: TextEditingController(),
                ),
              ),
              gapW16,
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'Date',
                  controller: TextEditingController(),
                ),
              ),
            ],
          ),
          gapH32,
          AppText(
            'SENDER LEGAL ADDRESS',
            textStyle: Theme.of(context).textTheme.labelSmall,
          ),
          gapH24,
          AppTextFormField(
            hintText: '',
            labelText: 'Organization name',
            controller: TextEditingController(),
          ),
          gapH24,
          AppTextFormField(
            hintText: '',
            labelText: 'Add location',
            controller: TextEditingController(),
          ),
          gapH24,
          Row(
            children: [
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'Add location',
                  controller: TextEditingController(),
                ),
              ),
              gapW16,
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'Add location',
                  controller: TextEditingController(),
                ),
              ),
            ],
          ),
          gapH24,
          Row(
            children: [
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'Phone number',
                  controller: TextEditingController(),
                ),
              ),
              gapW16,
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'Email address',
                  controller: TextEditingController(),
                ),
              ),
            ],
          ),
          gapH24,
          Row(
            children: [
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'Website',
                  controller: TextEditingController(),
                ),
              ),
              gapW16,
              Expanded(
                child: AppTextFormField(
                  hintText: '',
                  labelText: 'GST number',
                  controller: TextEditingController(),
                ),
              ),
            ],
          ),
          gapH32,
          AppText(
            'PRODUCT DESCRIPTION',
            textStyle: Theme.of(context).textTheme.labelSmall,
          ),
          gapH24,
          AppTextFormField(
            hintText: '',
            labelText: '',
            controller: TextEditingController(),
          ),
          gapH24,
          AppTextFormField(
            hintText: '',
            labelText: 'Organized by',
            controller: TextEditingController(),
          ),
          gapH24,
          AppTextFormField(
            hintText: '',
            labelText: 'Disclaimer',
            controller: TextEditingController(),
          ),
          gapH24,
          gapH64,
        ],
      ),
    );
  }
}
