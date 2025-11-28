import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_icon_button.dart';
import 'package:components/common_widget/app_styled_text.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/core/helper/shared_pref_helper.dart';
import 'package:eventum_app/src/core/locator.dart';
import 'package:eventum_app/src/core/response_model/dashboard_response_model.dart';
import 'package:eventum_app/src/core/response_model/generated_ticket_response_model.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/controller/dashboard_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/widget/grid_item.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/widget/left_slider.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/widget/ticket_form_widget.dart';
import 'package:eventum_app/src/old_flow_feature/event_details/controller/event_details_controller.dart';
import 'package:eventum_app/src/old_flow_feature/talk/talk_page.dart';
import 'package:eventum_app/src/shared_widget/app_network_image.dart';
import 'package:eventum_app/src/shared_widget/common_day_widget.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:styled_text/styled_text.dart';
import 'package:styled_text/tags/styled_text_tag_action.dart';
import 'dart:html' as html;
import 'package:widgets_to_image/widgets_to_image.dart';

import '../../core/navigation_controller.dart';
import '../../routing/auth_helper_controller.dart';
// import '../startup_pitch_form/startup_pitch_form_page.dart'; // File doesn't exist

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  final dashboardController = Get.find<DashboardController>();
  final navigationController = Get.find<NavigationController>();

  List<MenuOption> menuOptions = [
    MenuOption(
      leading: const Icon(Icons.event),
      title: const AppText('Ticket'),
      selected: true,
    ),
    /*MenuOption(
      leading: const Icon(Icons.event),
      title: const AppText('Design Pitch'),
      selected: true,
    ),*/
  ];

  @override
  void initState() {
    dashboardController.getEvent();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      appBar: AppBar(
        backgroundColor: AppColors.grey50Color,
        //foregroundColor: Colors.grey,
        surfaceTintColor: AppColors.grey50Color,
        elevation: 10,
        shadowColor: Colors.black26,
        //  leadingWidth: Responsive.isDesktop(context)?250:null,
        leading: !Responsive.isDesktop(context)
            ? Visibility(
                visible: !Responsive.isDesktop(context),
                child: AppIconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () {
                    _key.currentState?.openDrawer();
                  },
                ),
              )
            : null,
        automaticallyImplyLeading: false,
        centerTitle: !Responsive.isDesktop(context),
        title: const LogoWidget(),
        actions: [
          Visibility(
            visible: Responsive.isDesktop(context),
            replacement: AppIconButton(
              icon: const Icon(Icons.home),
              onPressed: () {
                context.go('/');
              },
            ),
            child: AppTxtButton(
              title: 'Home',
              onPressed: () {
                context.go('/');
              },
            ),
          ),
          Visibility(
            visible: Responsive.isDesktop(context),
            replacement: AppIconButton(
              icon: const Icon(Icons.logout),
              onPressed: () async {
                final authCtrl = Get.find<AuthHelperController>();
                authCtrl.isLogin.value = false;
                dashboardController.isLogin.value = false;
                await SharedPrefHelper().clear();
                /*await Get.deleteAll(force: true);

                context.go('/');*/

                // 1) remove all your GetX controllers/services
                Get.deleteAll(force: true);
                await initServices();
                // 2) navigate to login and remove all previous routes
                context.go('/auth');
                // 3) (optional) overwrite the browser’s history entry so there's
                //    literally nothing to go “back” to:
                html.window.history.replaceState(null, '', '/auth');
              },
            ),
            child: AppTxtButton(
              title: 'Logout',
              onPressed: () async {
                final authCtrl = Get.find<AuthHelperController>();
                authCtrl.isLogin.value = false;
                dashboardController.isLogin.value = false;
                await SharedPrefHelper().clear();
                /*await Get.deleteAll(force: true);

                context.go('/');*/

                // 1) remove all your GetX controllers/services
                Get.deleteAll(force: true);
                await initServices();
                // 2) navigate to login and remove all previous routes
                context.go('/auth');
                // 3) (optional) overwrite the browser’s history entry so there's
                //    literally nothing to go “back” to:
                html.window.history.replaceState(null, '', '/auth');
              },
            ),
          ),
        ],
      ),
      drawer: Obx(
        () => LeftSidebar(
          profileName:
              dashboardController.dashboardResponseModel?.value.name ?? '',
          profileEmail:
              dashboardController.dashboardResponseModel?.value.email ?? '',
          profileImageUrl: 'https://picsum.photos/200',
          menuOptions: menuOptions,
          onMenuTap: (index) => onMenuTap(index),
          menuOptionsAccount: [],
          onMenuAccountTap: (index) {},
        ),
      ),
      body: Row(
        children: [
          Visibility(
            visible: Responsive.isDesktop(context),
            child: Obx(
              () => LeftSidebar(
                profileName:
                    dashboardController.dashboardResponseModel?.value.name ??
                        '',
                profileEmail:
                    dashboardController.dashboardResponseModel?.value.email ??
                        '',
                profileImageUrl: 'https://picsum.photos/200',
                menuOptions: menuOptions,
                menuOptionsAccount: [],
                onMenuAccountTap: (index) {},
                onMenuTap: (index) => onMenuTap(index),
              ),
            ),
          ),
          Obx(
            () => Expanded(
              child: navigationController.selectedPage.value == 0
                  ? UserEventList()
                  : TalkPage(),
            ),
          ),
        ],
      ),
    );
  }

  void onMenuTap(int index) {
    switch (index) {
      case 0:
        navigationController.selectedPage.value = 0;
        dashboardController.getEvent();
        break;
      case 1:
        navigationController.selectedPage.value = 1;
        break;
    }
    navigationController.update();
  }
}

class UserEventList extends StatefulWidget {
  const UserEventList({super.key});

  @override
  State<UserEventList> createState() => _UserEventListState();
}

class _UserEventListState extends State<UserEventList> {
  WidgetsToImageController imageController = WidgetsToImageController();

  @override
  Widget build(BuildContext context) {
    final dashboardController = Get.find<DashboardController>();
    return Obx(
      () => Visibility(
        visible: !dashboardController.showTicket.value,
        replacement: Visibility(
          visible: !dashboardController.isLoading.value,
          replacement: const Center(
            child: CommonLoader(),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                gapH24,
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: Sizes.p16, vertical: Sizes.p8),
                  child: AppText(
                    'Your Ticket',
                    textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppColors.txtPrimaryColor,
                        ),
                  ),
                ),
                SizedBox(
                  width: 620,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      AppTxtButton(
                        title: 'Download',
                        isRightIcon: true,
                        icon: const Icon(Icons.download, size: 20),
                        onPressed: () {
                          LaunchUrlHelper.launch(
                              '${Config.pdfUrl}${dashboardController.generatedTicketResponseModel.value.bookingDetails?.ticketNumber ?? ''}_TICKET');
                        },
                      )
                    ],
                  ),
                ),
                gapH4,
                /*TicketWidgetNew(),*/
                Visibility(
                  visible: Responsive.isDesktop(context),
                  replacement: TicketMobileWidget(
                    generatedTicketResponseModel:
                        dashboardController.generatedTicketResponseModel.value,
                  ),
                  child: TicketWidgetNew(
                      generatedTicketResponseModel: dashboardController
                          .generatedTicketResponseModel.value),
                ),
                /*TicketWidget(
                    responseModel:
                        dashboardController.generatedTicketResponseModel.value),*/
                gapH16,
                /*SizedBox(
                  width: 620,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      AppButton(
                        'Download',
                        textStyle:
                        Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 15,
                          color: Colors.white,
                        ),
                        onPressed: () async {
                          LaunchUrlHelper.launch(
                              '${Config.pdfUrl}${dashboardController.generatedTicketResponseModel.value.bookingDetails?.ticketNumber ?? ''}_TICKET.pdf.pdf');
                        },
                        isLeftIcon: true,
                        icon: const Icon(
                          Icons.file_download_outlined,
                          color: Colors.white,
                        ),
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(
                              color: AppColors.primaryColor, width: 0.5),
                          borderRadius: BorderRadius.circular(Sizes.p12),
                        ),
                        minimumSize: const Size(192, 50),
                      ),
                    ],
                  ),
                ),*/
                gapH64,
                gapH64,
              ],
            ),
          ),
        ),
        child: Visibility(
          visible: !dashboardController.isLoading.value,
          replacement: const Center(
            child: CommonLoader(),
          ),
          child: Visibility(
            visible: dashboardController.dashboardResponseModel?.value.status ??
                false,
            replacement: const Center(
              child: AppText('You don\'t have any ticket'),
            ),
            child: GridView.builder(
              padding: const EdgeInsets.all(Sizes.p16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: Responsive.isDesktop(context)
                    ? MediaQuery.of(context).size.width > 1000
                        ? 3
                        : 2
                    : Responsive.isMobile(context)
                        ? 1
                        : 2,
                childAspectRatio: 3 / 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: dashboardController
                      .dashboardResponseModel?.value.tickets?.length ??
                  0,
              itemBuilder: (context, index) {
                Ticket? ticket = dashboardController
                    .dashboardResponseModel?.value.tickets?[index];
                return GridItem(
                  imageUrl: ticket?.eventImage ?? '',
                  title: ticket?.eventName ?? '',
                  onAction1: () {
                    LaunchUrlHelper.launch(
                        Config.dashboardEventWebsiteRedirect);
                  },
                  onAction2: () {
                    dashboardController
                        .getTicket(ticket?.bookingUniqueCode ?? '');
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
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
                        'Attending: <b>${eventDetailsController.getTicketDateStr(responseModel.bookingDetails?.eventDetails?.ticketValidFrom ?? DateTime.now(), responseModel.bookingDetails?.eventDetails?.ticketValidTill ?? DateTime.now())}</b>',
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                  fontSize: 12,
                                ),
                        tags: {
                          'b': StyledTextTag(
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.txtSecondaryColor,
                                    ),
                          ),
                        },
                      ),
                      AppStyledText(
                        'Participants: <b>${responseModel.bookingDetails?.attendeesDetails?.length ?? 0}</b>',
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                  fontSize: 12,
                                ),
                        tags: {
                          'b': StyledTextTag(
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.txtSecondaryColor,
                                    ),
                          ),
                        },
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
                      AppStyledText(
                        '<link href="https://www.umo.design">www.umo.design</link>',
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                  fontSize: 12,
                                ),
                        tags: {
                          'link': StyledTextActionTag(
                            (String? text, Map<String?, String?> attrs) {
                              final String? link = attrs['href'];
                              LaunchUrlHelper.launch(link ?? '');
                            },
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppColors.txtSecondaryColor,
                                      fontSize: 12,
                                    ),
                          ),
                        },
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
                      )
                    ],
                  ),
                ),
                gapW16,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        'assets/icons/umo_logo_bottom.png',
                        height: 24,
                      ),
                      gapH4,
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
                      AppStyledText(
                        '<link href="mailto:uxindia@umo.design">uxindia@umo.design</link>',
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                  fontSize: 12,
                                ),
                        tags: {
                          'link': StyledTextActionTag(
                            (String? text, Map<String?, String?> attrs) {
                              final String? link = attrs['href'];
                              LaunchUrlHelper.launch(link ?? '');
                            },
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppColors.txtSecondaryColor,
                                      fontSize: 12,
                                    ),
                          ),
                        },
                      ),
                      gapH8,
                      AppStyledText(
                        'Help Line: <link href="tel:+91-8096204373">+91-8096204373</link>',
                        textStyle: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(
                                color: AppColors.txtPrimaryColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w700),
                        tags: {
                          'link': StyledTextActionTag(
                            (String? text, Map<String?, String?> attrs) {
                              final String? link = attrs['href'];
                              LaunchUrlHelper.launch(link ?? '');
                            },
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    decoration: TextDecoration.underline,
                                    color: AppColors.txtPrimaryColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700),
                          ),
                        },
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
        // hoverColor: Colors.transparent,
        // splashColor: Colors.transparent,
        onTap: () {
          LaunchUrlHelper.launch(Config.dashboardEventWebsiteRedirect);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              'assets/eventum_logo.svg',
            ),
            /* Row(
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
            ),*/
          ],
        ),
      ),
    );
  }
}

class TicketWidgetNew extends StatelessWidget {
  const TicketWidgetNew(
      {super.key, required this.generatedTicketResponseModel});

  final GeneratedTicketResponseModel generatedTicketResponseModel;

  @override
  Widget build(BuildContext context) {
    final eventController = Get.find<EventDetailsController>();
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ClipPath(
        clipper: DolDurmaClipper(right: 150, holeRadius: 20),
        clipBehavior: Clip.antiAlias,
        child: Container(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(
              Radius.circular(15),
            ),
            gradient: LinearGradient(
              colors: [Color(0xFFB099FD), Color(0xFFF8F3FD)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
          width: MediaQuery.of(context).size.width > 900 ? 750 : 650,
          height: 180,
          //  padding: EdgeInsets.all(10),
          child: Row(
            children: [
              Container(
                width: MediaQuery.of(context).size.width > 900 ? 590 : 490,
                padding: const EdgeInsets.fromLTRB(
                    Sizes.p12, Sizes.p12, Sizes.p32, Sizes.p12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'UXINDIA25 International Conference',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                              gapH4,
                              Text(
                                generatedTicketResponseModel.bookingDetails
                                        ?.eventDetails?.ticketTicketName ??
                                    '',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                      color: AppColors.txtSecondaryColor,
                                    ),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    'Organised By:',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(
                                          color: AppColors.txtPrimaryColor,
                                        ),
                                  ),
                                  gapW4,
                                  Image.asset(
                                    'assets/icons/ux_logo_color.png',
                                    height: 16,
                                    width: 70,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            CommonDayWidget(
                                dayCount: eventController.getDaysToShow(
                                    start: generatedTicketResponseModel
                                        .bookingDetails
                                        ?.eventDetails
                                        ?.ticketValidFrom,
                                    end: generatedTicketResponseModel
                                        .bookingDetails
                                        ?.eventDetails
                                        ?.ticketValidTill)),
                            gapH4,
                            AppText(
                              eventController.getDescriptionDateTextStr(
                                generatedTicketResponseModel.bookingDetails
                                        ?.eventDetails?.ticketValidFrom ??
                                    DateTime.now(),
                                generatedTicketResponseModel.bookingDetails
                                        ?.eventDetails?.ticketValidTill ??
                                    DateTime.now(),
                              ),
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(
                                    fontSize: 12,
                                    color: AppColors.txtPrimaryColor,
                                  ),
                            )
                          ],
                        )
                      ],
                    ),
                    TicketDetailsWidget(
                      generatedTicketResponseModel:
                          generatedTicketResponseModel,
                    )
                  ],
                ),
              ),
              const DottedLine(),
              gapW12,
              Expanded(
                child: SizedBox(
                  width: 150,
                  child: Center(
                    child: QrImageView(
                      data:
                          '${Config.websiteUrl}/generateticket/${generatedTicketResponseModel.bookingDetails?.ticketNumber ?? ''}',
                      size: 100.0,
                      backgroundColor: Colors.white,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class TicketDetailsWidget extends StatelessWidget {
  const TicketDetailsWidget(
      {super.key, required this.generatedTicketResponseModel});

  final GeneratedTicketResponseModel generatedTicketResponseModel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ticket No.',
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(color: AppColors.txtPrimaryColor),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: const Color(0xFF7F17CF)),
                ),
                child: Text(
                  (generatedTicketResponseModel.bookingDetails
                              ?.attendeesDetails?[0].ticketId?.isNotEmpty ??
                          false)
                      ? generatedTicketResponseModel
                              .bookingDetails?.attendeesDetails![0].ticketId ??
                          ''
                      : generatedTicketResponseModel
                              .bookingDetails?.ticketNumber ??
                          '',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF7F17CF),
                  ),
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Participant',
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(color: AppColors.txtPrimaryColor),
              ),
              const SizedBox(height: 4),
              Text(
                '${generatedTicketResponseModel.bookingDetails?.attendeesDetails?[0].firstName ?? ''} ${generatedTicketResponseModel.bookingDetails?.attendeesDetails?[0].lastName ?? ''}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Column(
            children: [
              Image.asset(
                'assets/icons/networking_dinner.png',
                height: 24,
                width: 24,
              ),
              const SizedBox(height: 2),
              Text(
                (generatedTicketResponseModel.bookingDetails
                            ?.attendeesDetails![0].isAddOnNetworking ??
                        false)
                    ? 'Admit'
                    : 'N/A',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Column(
            children: [
              Image.asset(
                'assets/icons/tshirt.png',
                width: 24,
                height: 24,
              ),
              const SizedBox(height: 2),
              Text(
                generatedTicketResponseModel
                        .bookingDetails?.attendeesDetails?[0].tShirtSize ??
                    '',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Booking Id',
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(color: AppColors.txtPrimaryColor),
              ),
              const SizedBox(height: 4),
              Text(
                generatedTicketResponseModel.bookingDetails?.ticketNumber ?? '',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class DottedLine extends StatelessWidget {
  const DottedLine({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(1, 200),
      painter: DottedLinePainter(),
    );
  }
}

class DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    double dashHeight = 5, dashSpace = 5, startY = 0;
    final paint = Paint()
      ..color = AppColors.dashLineColor
      ..strokeWidth = 1;

    while (startY < size.height) {
      canvas.drawLine(
        Offset(0, startY),
        Offset(0, startY + dashHeight),
        paint,
      );
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class DolDurmaClipper extends CustomClipper<Path> {
  DolDurmaClipper({required this.right, required this.holeRadius});

  final double right;
  final double holeRadius;

  @override
  Path getClip(Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width - right - holeRadius, 0.0)
      ..arcToPoint(
        Offset(size.width - right, 0),
        clockwise: false,
        radius: const Radius.circular(1),
      )
      ..lineTo(size.width, 0.0)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width - right, size.height)
      ..arcToPoint(
        Offset(size.width - right - holeRadius, size.height),
        clockwise: false,
        radius: const Radius.circular(1),
      );

    path.lineTo(0.0, size.height);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(DolDurmaClipper oldClipper) => true;
}
