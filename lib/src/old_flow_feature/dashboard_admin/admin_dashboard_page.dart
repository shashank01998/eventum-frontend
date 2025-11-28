import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_icon_button.dart';
import 'package:components/common_widget/app_styled_text.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/common_widget/component/app_bar_chart.dart';
import 'package:components/common_widget/component/app_line_chart.dart';
import 'package:components/common_widget/component/app_pie_chart.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/core/helper/shared_pref_helper.dart';
import 'package:eventum_app/src/core/navigation_controller.dart';
import 'package:eventum_app/src/core/response_model/dashboard_details_response_model.dart';
import 'package:eventum_app/src/core/response_model/generated_ticket_response_model.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/widget/app_bar_title.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/widget/left_slider.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/widget/right_slider.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/controller/admin_dashboard_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/widget/top_title_value_container.dart';
import 'package:eventum_app/src/old_flow_feature/event_details/controller/event_details_controller.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/src/shared_widget/app_network_image.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class DashboardSetting {
  final String title;
  final IconData icon;
  final bool showRightNav;

  DashboardSetting({
    this.title = 'Dashboard',
    this.icon = Icons.dashboard_outlined,
    this.showRightNav = false,
  });
}

class DashboardLayout extends StatelessWidget {
  DashboardLayout({
    super.key,
    required this.child,
    required this.setting,
  });

  final DashboardSetting setting;

  final GlobalKey<ScaffoldState> _key = GlobalKey();
  final dashboardController = Get.find<AdminDashboardController>();
  final Widget child;
  final List<MenuOption> menuOptions = [
    MenuOption(
      leading: const Icon(
        Icons.space_dashboard_outlined,
        size: 15,
      ),
      title: const AppText(
        'Dashboard',
      ),
      titleTextStyle: ThemeData.light().textTheme.bodySmall?.copyWith(
            color: AppColors.txtPrimaryColor,
          ),
      selected: false,
    ),
    MenuOption(
      leading: const Icon(
        Icons.people_alt_outlined,
        size: 15,
      ),
      title: const AppText('Registrations'),
      titleTextStyle: ThemeData.light().textTheme.bodySmall?.copyWith(
            color: AppColors.txtPrimaryColor,
          ),
      selected: false,
    ),
    MenuOption(
      leading: const Icon(
        Icons.confirmation_num_outlined,
        size: 15,
      ),
      title: const AppText('Discount codes'),
      titleTextStyle: ThemeData.light().textTheme.bodySmall?.copyWith(
            color: AppColors.txtPrimaryColor,
          ),
      selected: false,
    ),
    /* MenuOption(
      leading: const Icon(
        Icons.show_chart,
        size: 15,
      ),
      title: const AppText('Analytics'),
      titleTextStyle: ThemeData.light().textTheme.bodySmall?.copyWith(
            color: AppColors.txtPrimaryColor,
          ),
      selected: false,
    ),*/
  ];

  final List<MenuOption> menuOptionsAccount = [
    MenuOption(
      leading: const Icon(
        Icons.person,
        size: 15,
      ),
      title: const AppText(
        'Avatar',
      ),
      titleTextStyle: ThemeData.light().textTheme.bodySmall?.copyWith(
            color: AppColors.txtPrimaryColor,
          ),
      selected: false,
    ),
    MenuOption(
      leading: const Icon(
        Icons.privacy_tip_outlined,
        size: 15,
      ),
      title: const AppText('Privacy'),
      titleTextStyle: ThemeData.light().textTheme.bodySmall?.copyWith(
            color: AppColors.txtPrimaryColor,
          ),
      selected: false,
    ),
    MenuOption(
      leading: const Icon(
        Icons.password_outlined,
        size: 15,
      ),
      title: const AppText('Change password'),
      titleTextStyle: ThemeData.light().textTheme.bodySmall?.copyWith(
            color: AppColors.txtPrimaryColor,
          ),
      selected: false,
    ),
    MenuOption(
      leading: const Icon(
        Icons.notifications_none_outlined,
        size: 15,
      ),
      title: const AppText('Notifications'),
      titleTextStyle: ThemeData.light().textTheme.bodySmall?.copyWith(
            color: AppColors.txtPrimaryColor,
          ),
      selected: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      drawer: Obx(
        () => LeftSidebar(
            profileName:
                dashboardController.dashboardResponseModel?.value.name ?? '',
            profileEmail:
                dashboardController.dashboardResponseModel?.value.email ?? '',
            profileImageUrl: 'https://picsum.photos/200',
            menuOptions: menuOptions,
            menuOptionsAccount: [],
            //menuOptionsAccount,
            onMenuTap: (index) => onMenuTap(index),
            onMenuAccountTap: (index) {}),
      ),
      body: Row(
        children: [
          Visibility(
            visible: Responsive.isDesktop(context),
            child: Obx(
              () => Container(
                padding: const EdgeInsets.only(right: 2),
                decoration: const BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(1, 1),
                      blurRadius: 2,
                      color: Colors.black12,
                    )
                  ],
                ),
                child: LeftSidebar(
                    profileName: dashboardController
                            .dashboardResponseModel?.value.name ??
                        '',
                    profileEmail: dashboardController
                            .dashboardResponseModel?.value.email ??
                        '',
                    profileImageUrl: 'https://picsum.photos/200',
                    menuOptions: menuOptions,
                    menuOptionsAccount: [],
                    //menuOptionsAccount,
                    onMenuTap: (index) => onMenuTap(index),
                    onMenuAccountTap: (index) {}),
              ),
            ),
          ),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppBar(
                backgroundColor: Colors.white,
                //foregroundColor: Colors.grey,
                surfaceTintColor: Colors.white,
                elevation: 3,
                shadowColor: Colors.black26,
                //  leadingWidth: Responsive.isDesktop(context)?250:null,
                leading: Visibility(
                  visible: !Responsive.isDesktop(context),
                  child: AppIconButton(
                    icon: const Icon(Icons.menu),
                    onPressed: () {
                      _key.currentState?.openDrawer();
                    },
                  ),
                ),
                centerTitle: false,
                title: AppBarTitle(
                  title: setting.title,
                  icon: setting.icon,
                ),
                actions: [
                  GetBuilder<AdminDashboardController>(builder: (controller) {
                    return PopupMenuButton(
                      itemBuilder: (context) {
                        return [
                          PopupMenuItem(
                            padding: EdgeInsets.zero,
                            child: AppContainer(
                              width: 280,
                              padding: EdgeInsets.zero,
                              showShadow: false,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(Sizes.p16),
                                    child: Column(
                                      children: [
                                        CircleAvatar(
                                          radius: Sizes.p16,
                                          child: Center(
                                            child: AppText(
                                              (dashboardController
                                                          .dashboardResponseModel
                                                          ?.value
                                                          .name
                                                          ?.isNotEmpty ??
                                                      false)
                                                  ? (dashboardController
                                                                  .dashboardResponseModel
                                                                  ?.value
                                                                  .name ??
                                                              '')
                                                          .split('')
                                                          .first
                                                          .capitalizeFirst ??
                                                      ''
                                                  : '',
                                              textStyle: Theme.of(context)
                                                  .textTheme
                                                  .labelLarge,
                                            ),
                                          ),
                                        ),
                                        gapH16,
                                        AppText(dashboardController
                                                .dashboardResponseModel
                                                ?.value
                                                .name ??
                                            ''),
                                        gapH8,
                                        AppText(dashboardController
                                                .dashboardResponseModel
                                                ?.value
                                                .email ??
                                            ''),
                                        gapH16,
                                      ],
                                    ),
                                  ),
                                  const Divider(),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: Sizes.p16),
                                          child: AppTxtButton(
                                            title: 'Logout',
                                            icon: const Icon(Icons.logout),
                                            isLeftIcon: true,
                                            onPressed: () async {
                                              dashboardController
                                                  .isLogin.value = false;
                                              await SharedPrefHelper().clear();
                                              if (context.mounted) {
                                                context.go('/');
                                              }
                                            },
                                          ),
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ];
                      },
                      surfaceTintColor: Colors.white,
                      color: Colors.white,
                      offset: const Offset(0, kToolbarHeight + 5),
                      elevation: 20,
                      child: Visibility(
                        visible: Responsive.isDesktop(context),
                        replacement: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            width: 60,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  radius: 12,
                                  child: Center(
                                    child: AppText(
                                      (dashboardController
                                                  .dashboardResponseModel
                                                  ?.value
                                                  .name
                                                  ?.isNotEmpty ??
                                              false)
                                          ? (dashboardController
                                                          .dashboardResponseModel
                                                          ?.value
                                                          .name ??
                                                      '')
                                                  .split('')
                                                  .first
                                                  .capitalizeFirst ??
                                              ''
                                          : '',
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(fontSize: 12),
                                    ),
                                  ),
                                ),
                                gapW8,
                                const Icon(Icons.arrow_drop_down),
                              ],
                            ),
                          ),
                        ),
                        child: SizedBox(
                          width: 280,
                          child: Padding(
                            padding: const EdgeInsets.all(Sizes.p16),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  radius: 12,
                                  child: Center(
                                    child: AppText(
                                      (dashboardController
                                                  .dashboardResponseModel
                                                  ?.value
                                                  .name
                                                  ?.isNotEmpty ??
                                              false)
                                          ? (dashboardController
                                                          .dashboardResponseModel
                                                          ?.value
                                                          .name ??
                                                      '')
                                                  .split('')
                                                  .first
                                                  .capitalizeFirst ??
                                              ''
                                          : '',
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(fontSize: 12),
                                    ),
                                  ),
                                ),
                                gapW24,
                                Expanded(
                                  child: AppText(
                                    (dashboardController.dashboardResponseModel
                                            ?.value.name ??
                                        ''),
                                    textStyle:
                                        Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ),
                                const Icon(Icons.arrow_drop_down),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  })
                ],
              ),
              gapH4,
              Expanded(
                  child: Row(
                children: [
                  Expanded(child: child),
                  Visibility(
                    visible:
                        Responsive.isDesktop(context) && setting.showRightNav,
                    child: Container(
                        decoration: const BoxDecoration(boxShadow: [
                          BoxShadow(
                              offset: Offset(0, 1),
                              blurRadius: 2,
                              color: Colors.black12)
                        ]),
                        child: const RightSlider()),
                  ),
                ],
              )),
            ],
          )),
        ],
      ),
    );
  }

  void onMenuTap(int index) {
    final NavigationController navigationController = Get.find();
    navigationController.selectPage(index);
    switch (index) {
      case 0:
        break;
      case 1:
        router.goNamed(AppRoute.registrationsListPage.name);
        break;
      case 2:
        router.goNamed(AppRoute.discountListPage.name);
        break;
      case 3:
        break;
    }
  }
}

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<AdminDashboardPage> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  final dashboardController = Get.find<AdminDashboardController>();

  @override
  void initState() {
    // dashboardController.getEvent();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      body: GetBuilder<AdminDashboardController>(builder: (controller) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(Sizes.p16),
          child: Column(
            children: [
              Wrap(
                direction: Axis.horizontal,
                spacing: Sizes.p12,
                runSpacing: Sizes.p12,
                children: [
                  TopTitleValueContainer(
                    title: 'Ticket Revenue',
                    value:
                        '₹${dashboardController.dashboardDetailsResponseModel.value.eventDetails?.revenueGenerated}',
                    growthPercentage: '',
                    isUp: true,
                    bgColor: const Color(0xFFE3F5FF),
                  ),
                  /*const TopTitleValueContainer(
                      title: 'Sponsorship Revenue',
                      value: '3200',
                      growthPercentage: '11.02%',
                      isUp: false,
                      bgColor: Color(0xFFE5ECF6),
                    ),
                    const TopTitleValueContainer(
                      title: 'Expenses',
                      value: '₹42,31,208.00',
                      growthPercentage: '11.02%',
                      isUp: true,
                      bgColor: Color(0xFFE3F5FF),
                    ),
                    const TopTitleValueContainer(
                      title: 'Gross Revenue',
                      value: '₹1,32,31,203.00',
                      growthPercentage: '11.02%',
                      isUp: false,
                      bgColor: Color(0xFFE5ECF6),
                    ),*/

                  ///below list
                  TopTitleValueContainer(
                    title: 'Total Ticket sales',
                    value:
                        '${(dashboardController.dashboardDetailsResponseModel.value.eventDetails?.freeTicktes ?? 0) + (dashboardController.dashboardDetailsResponseModel.value.eventDetails?.paidTickets ?? 0)}',
                    growthPercentage: '',
                    isUp: true,
                    bgColor: const Color(0xFFE3F5FF),
                  ),
                  TopTitleValueContainer(
                    title: 'Total GST',
                    value:
                        '₹${dashboardController.dashboardDetailsResponseModel.value.eventDetails?.collectedGst?.toStringAsFixed(2)}',
                    growthPercentage: '',
                    isUp: false,
                    bgColor: const Color(0xFFE5ECF6),
                  ),
                  TopTitleValueContainer(
                    title: 'Total Gateway fee',
                    value:
                        '₹${dashboardController.dashboardDetailsResponseModel.value.eventDetails?.collectedGateway?.toStringAsFixed(2)}',
                    growthPercentage: '',
                    isUp: true,
                    bgColor: const Color(0xFFE3F5FF),
                  ),
                  /* const TopTitleValueContainer(
                      title: 'Profit/Loss',
                      value: '₹1,32,31,203.00',
                      growthPercentage: '11.02%',
                      isUp: false,
                      bgColor: Color(0xFFE5ECF6),
                    ),*/
                ],
              ),
              gapH24,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(
                    child: AppLineChart(),
                  ),
                  gapW12,
                  Visibility(
                    visible: Responsive.isDesktop(context),
                    child: AppContainer(
                      width: 250,
                      height: 350,
                      bgColor: const Color(0xFFF7F9FB),
                      showShadow: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            'Attendance of VIP list',
                            textStyle: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                ),
                          ),
                          gapH12,
                          Expanded(
                            child: ListView.builder(
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: AppText(
                                          'Banglore',
                                          textStyle: Theme.of(context)
                                              .textTheme
                                              .labelLarge
                                              ?.copyWith(
                                                fontSize: 12,
                                                color:
                                                    AppColors.txtPrimaryColor,
                                              ),
                                        ),
                                      ),
                                      AppText(
                                        '1245',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .labelLarge
                                            ?.copyWith(
                                              fontSize: 12,
                                              color: AppColors.txtPrimaryColor,
                                            ),
                                      ),
                                      gapW20,
                                      AppText(
                                        '1245',
                                        textStyle: Theme.of(context)
                                            .textTheme
                                            .labelLarge
                                            ?.copyWith(
                                              fontSize: 12,
                                              color: AppColors.txtPrimaryColor,
                                            ),
                                      )
                                    ],
                                  ),
                                );
                              },
                              itemCount: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              gapH12,
              Row(
                children: [
                  Expanded(
                    child: AppContainer(
                      height: 300,
                      showShadow: false,
                      bgColor: const Color(0xffF7F9FB),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppText(
                                'Ticket Types',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                      color: AppColors.txtPrimaryColor,
                                    ),
                              ),
                              AppText(
                                'Sales',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                      color: AppColors.txtPrimaryColor,
                                    ),
                              ),
                            ],
                          ),
                          gapH32,
                          Expanded(
                            child: ListView.separated(
                              itemBuilder: (context, index) {
                                Package? item = dashboardController
                                    .dashboardDetailsResponseModel
                                    .value
                                    .eventDetails
                                    ?.packages![index];
                                return Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    AppText(
                                      item?.ticketName ?? '',
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(
                                            color: AppColors.txtPrimaryColor,
                                            fontSize: 12,
                                          ),
                                    ),
                                    AppText(
                                      '${(item?.maxQuantity ?? 0) - (item?.currentAvailableCount ?? 0)}',
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(
                                            color: AppColors.txtPrimaryColor,
                                            fontSize: 12,
                                          ),
                                    ),
                                  ],
                                );
                              },
                              separatorBuilder: (_, __) => gapH24,
                              shrinkWrap: true,
                              itemCount: dashboardController
                                      .dashboardDetailsResponseModel
                                      .value
                                      .eventDetails
                                      ?.packages
                                      ?.length ??
                                  0,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  gapW12,
                  Visibility(
                    visible: Responsive.isDesktop(context),
                    child:  Expanded(
                      child: AppPieChart(
                        yearsOfExperiance: controller
                            .dashboardDetailsResponseModel.value.eventDetails?.yearsOfExperience ??
                            [],
                      ),
                    ),
                  ),
                ],
              ),
              gapH64,
            ],
          ),
        );
      }),
    );
  }

  void onMenuTap(int index) {
    switch (index) {
      case 0:
        dashboardController.getEvent();
        break;
      case 1:
        break;
    }
  }
}

class TicketWidget extends StatelessWidget {
  final GeneratedTicketResponseModel responseModel;

  TicketWidget({super.key, required this.responseModel});

  final eventDetailsController = Get.find<EventDetailsController>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Sizes.p20),
      child: AppContainer(
        width: 600,
        child: Column(
          children: [
            Align(
              alignment: Alignment.center,
              child: AppText(
                'UXINDIA 2025',
                textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.txtPrimaryColor,
                    ),
              ),
            ),
            const Divider(),
            gapH32,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: AppNetworkImage(
                          imageUrl: responseModel.bookingDetails?.eventDetails
                                  ?.ticketAlphabet ??
                              '',
                          height: 200,
                          width: 200,
                        ),
                      ),
                      gapH4,
                      AppText(
                        'TICKET NO.',
                        textStyle: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(
                                color: AppColors.txtSecondaryColor,
                                fontWeight: FontWeight.w500),
                      ),
                      AppText(
                        responseModel.bookingDetails?.ticketNumber ?? '',
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                  fontWeight: FontWeight.w700,
                                ),
                      ),
                    ],
                  ),
                ),
                gapW16,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppStyledText(
                        'Attending: <b>${eventDetailsController.getDescriptionDateTextStr(responseModel.bookingDetails?.eventDetails?.eventPackageStartDate ?? DateTime.now(), responseModel.bookingDetails?.eventDetails?.eventPackageEndDate ?? DateTime.now())}</b>',
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                  fontSize: 12,
                                ),
                      ),
                      AppStyledText(
                        'Participants: <bold>${responseModel.bookingDetails?.attendeesDetails?.length ?? 0}</bold>',
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                  fontSize: 12,
                                ),
                      ),
                      gapH24,
                      AppText(
                        'Name (s)',
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                  fontSize: 12,
                                ),
                      ),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const ClampingScrollPhysics(),
                        itemBuilder: (context, index) {
                          return AppText(
                            responseModel.bookingDetails
                                    ?.attendeesDetails?[index].firstName ??
                                '',
                            textStyle: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                ),
                          );
                        },
                        itemCount: responseModel
                                .bookingDetails?.attendeesDetails?.length ??
                            0,
                      )
                    ],
                  ),
                )
              ],
            ),
            gapH24,
            const Divider(),
            gapH24,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        'UXINDIA 2025',
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                      ),
                      gapH8,
                      AppText(
                        'www.umo.design',
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                  fontSize: 12,
                                ),
                      ),
                      AppText(
                        eventDetailsController.getDescriptionDateTextStr(
                            responseModel.bookingDetails?.eventDetails
                                    ?.eventPackageStartDate ??
                                DateTime.now(),
                            responseModel.bookingDetails?.eventDetails
                                    ?.eventPackageEndDate ??
                                DateTime.now()),
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                  fontSize: 12,
                                ),
                      ),
                    ],
                  ),
                ),
                gapW16,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        'Organized by',
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                  fontSize: 12,
                                ),
                      ),
                      gapH8,
                      AppText(
                        'UMO Design Foundation',
                        textStyle: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(
                                color: AppColors.txtPrimaryColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w700),
                      ),
                      gapH12,
                      AppText(
                        'uxindia@umo.design',
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                  fontSize: 12,
                                ),
                      ),
                      gapH8,
                      AppText(
                        'Help Line:+91-8096204373',
                        textStyle: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(
                                color: AppColors.txtPrimaryColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w700),
                      ),
                      gapH8,
                    ],
                  ),
                )
              ],
            ),
            gapH8,
            const Divider(),
            gapH8,
          ],
        ),
      ),
    );
  }
}

class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      child: InkWell(
        hoverColor: Colors.transparent,
        splashColor: Colors.transparent,
        onTap: () {
          LaunchUrlHelper.launch(Config.dashboardEventWebsiteRedirect);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset('assets/icons/uxi_logo.svg'),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                  'Powered by ',
                  textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.greyColor,
                        fontSize: 10,
                      ),
                ),
                AppText(
                  'Eventum',
                  textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.primaryColor,
                        fontSize: 10,
                      ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
