import 'dart:typed_data';
import 'package:components/common_widget/info_view.dart';
import 'package:country_picker/country_picker.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:eventum_app/src/old_flow_feature/speaker_dashboard/widget/co-speaker-card.dart';
import 'package:eventum_app/src/old_flow_feature/speaker_dashboard/widget/profile_image_widget.dart';
import 'package:eventum_app/src/old_flow_feature/startup_pitch_form/startup_pitch_form_controller.dart';
import 'package:eventum_app/src/old_flow_feature/startup_pitch_form/startup_pitch_form_page.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:http/http.dart' as http;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart';
import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_chcekbox.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_date_picket.dart';
import 'package:components/common_widget/app_drop_down_field.dart';
import 'package:components/common_widget/app_icon_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_field.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:eventum_app/src/core/helper/shared_pref_helper.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/widget/left_slider.dart';
import 'package:eventum_app/src/old_flow_feature/speaker_dashboard/controller/speaker_dashboard_controller.dart';
import 'package:eventum_app/src/old_flow_feature/speaker_dashboard/modal/talk_format.dart';
import 'package:eventum_app/src/old_flow_feature/speaker_dashboard/widget/input_editor_field.dart';
import 'package:eventum_app/src/old_flow_feature/speaker_dashboard/widget/timeline_widget.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart'
    show
        CursorType,
        DragOperation,
        DropzoneFileInterface,
        DropzoneView,
        DropzoneViewController;
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart'
    show
        InternationalPhoneNumberInput,
        PhoneInputSelectorType,
        PhoneNumber,
        SelectorConfig;

import '../../config/config.dart';
import '../../core/navigation_controller.dart';
import '../../core/response_model/talk_response.dart';
import '../dashboard/controller/dashboard_controller.dart';

class StartupPitchDashboardPage extends StatefulWidget {
  const StartupPitchDashboardPage({super.key, this.talkId});

  final String? talkId;

  @override
  State<StartupPitchDashboardPage> createState() =>
      _SpeakerDashboardPageState();
}

class _SpeakerDashboardPageState extends State<StartupPitchDashboardPage> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  final speakerDashboardController = Get.put(StartupPitchFormController());

  List<MenuOption> menuOptions = [
    MenuOption(
      leading: const Icon(Icons.event),
      title: const AppText('Ticket'),
      selected: true,
    ),
    MenuOption(
      leading: const Icon(Icons.event),
      title: const AppText('Design Pitch'),
      selected: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    speakerDashboardController.checkLoginStatus();
    speakerDashboardController.talkId = widget.talkId;
  }

  final dashboardController = Get.find<DashboardController>();
  final navigationController = Get.find<NavigationController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      appBar: AppBar(
        backgroundColor: AppColors.grey50Color,
        surfaceTintColor: AppColors.grey50Color,
        elevation: 10,
        shadowColor: Colors.black26,
        /*leading: Visibility(
          visible: !Responsive.isDesktop(context),
          child: AppIconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              _key.currentState?.openDrawer();
            },
          ),
        ),*/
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
                speakerDashboardController.isLogin.value = false;
                await SharedPrefHelper().clear();
                context.go('/');
              },
            ),
            child: AppTxtButton(
              title: 'Logout',
              onPressed: () async {
                speakerDashboardController.isLogin.value = false;
                await SharedPrefHelper().clear();
                context.go('/');
              },
            ),
          ),
        ],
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
          Expanded(
            child: StartupPitchFormPage(),
          )
        ],
      ),
    );
  }

  void onMenuTap(int index) {
    switch (index) {
      case 0:
        navigationController.selectedPage.value = 0;
        dashboardController.getEvent();
        context.goNamed(AppRoute.dashboardPage.name);
        break;
      case 1:
        navigationController.selectedPage.value = 1;
        context.goNamed(AppRoute.dashboardPage.name);
        break;
    }
    navigationController.update();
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
