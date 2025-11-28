import 'dart:typed_data';
import 'package:components/common_widget/info_view.dart';
import 'package:country_picker/country_picker.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:eventum_app/src/old_flow_feature/speaker_dashboard/widget/co-speaker-card.dart';
import 'package:eventum_app/src/old_flow_feature/speaker_dashboard/widget/profile_image_widget.dart';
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
import '../../core/response_model/talk_response.dart';

class SpeakerDashboardPage extends StatefulWidget {
  const SpeakerDashboardPage({super.key, this.talkId});

  final String? talkId;

  @override
  State<SpeakerDashboardPage> createState() => _SpeakerDashboardPageState();
}

class _SpeakerDashboardPageState extends State<SpeakerDashboardPage> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  final speakerDashboardController = Get.put(SpeakerDashboardController());

  List<MenuOption> menuOptions = [
    MenuOption(
      leading: const Icon(Icons.event),
      title: const AppText('Dashboard'),
      selected: true,
    ),
    MenuOption(
      leading: const Icon(Icons.person),
      title: const AppText('Profile'),
      selected: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    speakerDashboardController.checkLoginStatus();
    speakerDashboardController.talkId = widget.talkId;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      appBar: AppBar(
        backgroundColor: AppColors.grey50Color,
        surfaceTintColor: AppColors.grey50Color,
        elevation: 10,
        shadowColor: Colors.black26,
        leading: Visibility(
          visible: !Responsive.isDesktop(context),
          child: AppIconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              _key.currentState?.openDrawer();
            },
          ),
        ),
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
          Expanded(
            child: SpeakerDashboardContent(),
          )
        ],
      ),
    );
  }

  void onMenuTap(int index) {
    // Reset selection for all menu options
    for (var i = 0; i < menuOptions.length; i++) {
      menuOptions[i] = MenuOption(
        leading: menuOptions[i].leading,
        title: menuOptions[i].title,
        selected: i == index,
      );
    }
    setState(() {});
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

class SpeakerDashboardContent extends StatelessWidget {
  SpeakerDashboardContent({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final controller = Get.find<SpeakerDashboardController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SpeakerDashboardController>(builder: (controller) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            width: 150,
          ),
          /*LeftSidebar(
              profileName: 'profileName',
              profileEmail: 'profileEmail',
              profileImageUrl: 'profileImageUrl',
              menuOptions: [],
              menuOptionsAccount: [],
              onMenuTap: (value) {},
              onMenuAccountTap: (value) {},
            ),*/
          Expanded(
            child: Obx(
              () => Visibility(
                visible: !controller.isLoading.value,
                replacement: const Center(child: CommonLoader()),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(Sizes.p24),
                        child: Form(
                          key: _formKey,
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 1200),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Welcome section
                                  AppText(
                                    'Welcome, ${controller.welcomeTxt}',
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                          fontSize: 32,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  gapH24,

                                  // Speaker submission timeline section
                                  _buildExpandableSection(
                                    context: context,
                                    title: 'Speaker submission timeline',
                                    isExpanded: true,
                                    child: const SpeakerTimeline(
                                      //  currentStage: controller.currentStage.value,
                                      stages: [
                                        Stage(
                                            date: "5th April",
                                            title: "Proposal",
                                            description:
                                                "please submit your talk proposal"),
                                        Stage(
                                            date: "23rd April",
                                            title: "Curation",
                                            description:
                                                "The talk is being curated, Thank you for your patience"),
                                        Stage(
                                            date: "24th April",
                                            title: "Status",
                                            description:
                                                "Your talk is shortlisted"),
                                        Stage(
                                            date: "31st May",
                                            title: "Update",
                                            description:
                                                "Update your final talk before the deadline"),
                                        Stage(
                                            date: "31st Aug",
                                            title: "Final submission",
                                            description:
                                                "Congratulations! lets meet at the grand event"),
                                      ],
                                    ),
                                  ),
                                  gapH24,

                                  ///TODO list here
                                  Column(
                                    children: makeListInSequence(context),
                                  ),

                                  AppCheckBox(
                                    title:
                                        'By submitting, you agree to our terms and conditions and confirm that all provided details are accurate.',
                                    value: controller.tcSelected.value,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    onChanged: (value) {
                                      controller.tcSelected.value =
                                          value ?? false;
                                    },
                                  ),
                                  gapH24,

                                  // Theme section
                                  _buildExpandableSection(
                                    context: context,
                                    title: 'Theme',
                                    isExpanded: true,
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              // Theme title
                                              AppText(
                                                'Theme: ${controller.themeTitle}',
                                                textStyle: Theme.of(context)
                                                    .textTheme
                                                    .titleSmall
                                                    ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                              ),
                                              gapH16,
                                              // Theme description
                                              AppText(
                                                controller
                                                    .themeDescription.value,
                                                textStyle: Theme.of(context)
                                                    .textTheme
                                                    .bodySmall,
                                              ),
                                              gapH24,
                                              AppText(
                                                'Be A Part of the World\'s Biggest Design Experience at UXINDIA',
                                                textStyle: Theme.of(context)
                                                    .textTheme
                                                    .bodySmall,
                                              ),
                                            ],
                                          ),
                                        ),
                                        if (Responsive.isDesktop(context)) ...[
                                          gapW24,
                                          Expanded(
                                            flex: 2,
                                            child: Center(
                                              child: SvgPicture.asset(
                                                'assets/speaker/theme_1.svg',
                                                width: 100,
                                                height: 100,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                  gapH24,

                                  // About UXINDIA25 section
                                  _buildExpandableSection(
                                    context: context,
                                    title: 'About UXINDIA25',
                                    isExpanded: true,
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              AppText(
                                                'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vestibulum ac feugiat magna. Nulla facilisi. Mauris varius metus at enim gravida, sed faucibus velit consectetur. Curabitur euismod orci vel nulla pharetra, at pretium ligula vulputate. Integer lacinia leo ac turpis convallis, at laoreet ante aliquam. Aenean vehicula velit ac ex fermentum, sit amet facilisis elit tincidunt. Proin nec enim eu neque consequat consequat. Vivamus sed libero turpis. Cras quis magna at nulla consectetur interdum. Suspendisse potenti. Phasellus id magna vitae leo ultricies condimentum. Quisque convallis nisi non urna pharetra, ac aliquet lectus feugiat.',
                                                textStyle: Theme.of(context)
                                                    .textTheme
                                                    .bodySmall,
                                              ),
                                            ],
                                          ),
                                        ),
                                        if (Responsive.isDesktop(context)) ...[
                                          gapW24,
                                          Expanded(
                                            flex: 2,
                                            child: Center(
                                              child: SvgPicture.asset(
                                                'assets/speaker/about_logo.svg',
                                                width: 100,
                                                height: 100,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                  gapH32,
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    //Bottom row, sticky
                    Padding(
                      padding: const EdgeInsets.all(Sizes.p8),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Visibility(
                                visible: controller.isEditable.value,
                                child: AppTxtButton(
                                  title: 'Save as Draft',
                                  onPressed: () {
                                    if (!controller.isEditable.value) {
                                      controller.isEditable.value = true;
                                      return;
                                    }
                                    if (_formKey.currentState?.validate() ??
                                        false) {
                                      if (controller.tcSelected.value) {
                                        controller.createTalk('save');
                                      } else {
                                        SnackBarHelper().showSnackBar(
                                            'Please accept Terms & Conditions to continue.');
                                      }
                                    } else {
                                      SnackBarHelper().showSnackBar(
                                          'Insert required fields.');
                                    }
                                  },
                                ),
                              ),
                              gapW16,
                              AppButton(
                                controller.isEditable.value ? 'Submit' : 'Edit',
                                onPressed: () {
                                  if (!controller.isEditable.value) {
                                    controller.isEditable.value = true;
                                    return;
                                  }
                                  if (_formKey.currentState?.validate() ??
                                      false) {
                                    controller.createTalk('submit');
                                  } else {
                                    SnackBarHelper().showSnackBar(
                                        'Insert required fields.');
                                  }
                                },
                              )
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
              width: 370,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(Sizes.p16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    loginSpeakerCard(context),
                    infoToPrimarySpeaker(context),
                    inviteCoSpeaker(context),
                    coSpeakerList(context),
                  ],
                ),
              ))
        ],
      );
    });
  }

  Widget loginSpeakerCard(BuildContext context) {
    Speaker? coSpeaker = controller.talkDetails?.speakers.firstWhereOrNull(
        (value) =>
            value.user.userId == controller.talkDetails?.loggedInUser.userId);
    if (coSpeaker == null) {
      return const SizedBox.shrink();
    }
    User user = coSpeaker.user;
    bool isPrimary = coSpeaker.role == SpeakerRole.primarySpeaker;
    return CoSpeakerCard(
      name: '${user.firstName} ${user.lastName}',
      email: user.emailId,
      designation: user.designation ?? '',
      location: user.address ?? '',
      status: isPrimary ? 'Primary' : '',
      // avatarUrl: '',
      onEmailTap: (user.emailId?.isNotEmpty ?? false)
          ? () {
              // LaunchUrlHelper.launch(user.twitterUrl??'');
            }
          : null,
      onLinkedInTap: (user.linkedinUrl?.isNotEmpty ?? false)
          ? () {
              LaunchUrlHelper.launch(user.linkedinUrl ?? '');
            }
          : null,
      onXTap: (user.twitterUrl?.isNotEmpty ?? false)
          ? () {
              LaunchUrlHelper.launch(user.twitterUrl ?? '');
            }
          : null,
    );
  }

  Widget infoToPrimarySpeaker(BuildContext context) {
    Speaker? speaker = controller.talkDetails?.speakers
        .firstWhereOrNull((value) => value.role == SpeakerRole.primarySpeaker);
    if (speaker?.user.userId == controller.talkDetails?.loggedInUser.userId) {
      if (controller.selectedFormat.value?.coSpeakerAllowed != 0) {
        return Column(
          children: [
            gapH24,
            InfoView(
              crossAxisAlignment: CrossAxisAlignment.start,
              bgColor: AppColors.infoBGLightColor,
              leadingIcon: const Icon(
                Icons.info_outline,
                color: AppColors.infoTxtColor,
              ),
              titleTxt: AppText(
                'Note:',
                textStyle: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(color: AppColors.infoTxtColor),
              ),
              descTxt: Padding(
                padding: const EdgeInsets.only(top: Sizes.p8),
                child: AppText(
                  'As the primary speaker, you\'re responsible for submitting the talk and your details. Add co-speaker emails (if applicable), so they can complete their profiles. Submission is complete only when all details are provided.',
                  textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.infoTxtColor,
                      ),
                ),
              ),
              trailing: const Icon(Icons.close, color: AppColors.infoTxtColor),
            ),
            gapH24,
          ],
        );
      } else {
        return const SizedBox.shrink();
      }
    }
    return const SizedBox.shrink();
  }

  Widget inviteCoSpeaker(BuildContext context) {
    Speaker? coSpeaker = controller.talkDetails?.speakers
        .firstWhereOrNull((value) => value.role == SpeakerRole.coSpeaker);
    return Visibility(
      visible: coSpeaker == null &&
          controller.selectedFormat.value?.coSpeakerAllowed != 0,
      child: AppContainer(
        bgColor: AppColors.speakerBG,
        borderRadius: 8,
        padding: const EdgeInsets.all(Sizes.p16),
        child: _InviteCoSpeakerForm(
            context,
            'Enter your co-speakers\' email addresses below. They’ll receive an invite to complete their details.',
            true),
      ),
    );
  }

  Widget coSpeakerList(BuildContext context) {
    return Column(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(controller.talkDetails?.speakers.length ?? 0,
            (index) {
          if (controller.talkDetails?.speakers[index].user.userId ==
              controller.talkDetails?.loggedInUser.userId) {
            return const SizedBox.shrink();
          }

          Speaker? primarySpeaker = controller.talkDetails?.speakers
              .firstWhereOrNull(
                  (value) => value.role == SpeakerRole.primarySpeaker);
          bool isPrimarySpeaker = false;
          if (primarySpeaker?.user.userId ==
              controller.talkDetails?.loggedInUser.userId) {
            isPrimarySpeaker = true;
          }

          Speaker? speaker = controller.talkDetails?.speakers[index];
          if (speaker == null) {
            return const SizedBox.shrink();
          }
          User? user = speaker.user;
          if (user == null) {
            return const SizedBox.shrink();
          }
          return CoSpeakerCard(
            name: '${user.firstName} ${user.lastName}',
            email: user.emailId,
            designation: user.designation ?? '',
            location: user.address ?? '',
            status: speaker.status ?? '',
            // avatarUrl: '',
            onEmailTap: () {},
            onLinkedInTap: (user.linkedinUrl?.isNotEmpty ?? false)
                ? () {
                    LaunchUrlHelper.launch(user.linkedinUrl ?? '');
                  }
                : null,
            onXTap: (user.twitterUrl?.isNotEmpty ?? false)
                ? () {
                    LaunchUrlHelper.launch(user.twitterUrl ?? '');
                  }
                : null,
            onRemove: () {
              controller.removeCoSpeaker(user.userId.toString());
            },
            onResend: isPrimarySpeaker
                ? () {
                    controller
                        .resendCoSpeakerInvitation(user.userId.toString());
                  }
                : null,
          );
        }));
  }

  List<Widget> makeListInSequence(BuildContext context) {
    if (controller.userType.value is SpeakerUser) {
      return [
        // Final Talk details section
        _buildExpandableSection(
          context: context,
          title: 'Final Talk details',
          isExpanded: true,
          child: AppContainer(
            bgColor: AppColors.speakerBG,
            borderRadius: 8,
            padding: const EdgeInsets.all(Sizes.p24),
            child: Visibility(
              visible: controller.shouldTalkDetailsEditable(),
              child: _FinalTalkDetailsForm(context),
              replacement: _FinalTalkDetailsFormViewOnly(context),
            ),
          ),
        ),
        gapH24,
        // Invite Co-Speakers section
        Visibility(
          visible: controller.talkDetails?.updatedAt == null &&
              controller.isEditable.value &&
              controller.selectedFormat.value?.coSpeakerAllowed != 0,
          child: Column(
            children: [
              AppCheckBox(
                title: 'I have co-speakers to add',
                value: controller.haveCoSpeaker.value,
                crossAxisAlignment: CrossAxisAlignment.center,
                onChanged: (value) {
                  controller.haveCoSpeaker.value = value ?? false;
                },
              ),
              gapH24,
              Visibility(
                visible: controller.haveCoSpeaker.value &&
                    controller.selectedFormat.value?.coSpeakerAllowed != 0,
                child: AppContainer(
                  bgColor: AppColors.speakerBG,
                  borderRadius: 8,
                  padding: const EdgeInsets.all(Sizes.p24),
                  child: _InviteCoSpeakerForm(
                    context,
                    'Enter your co-speakers\' email addresses below. They’ll receive an invite to complete their details after you save or submit this form.',
                    false,
                  ),
                ),
              ),
              gapH24,
            ],
          ),
        ),
        // Primary Speaker details section
        _buildExpandableSection(
          context: context,
          title: 'Primary Speaker details',
          isExpanded: true,
          child: AppContainer(
            bgColor: AppColors.speakerBG,
            borderRadius: 8,
            padding: const EdgeInsets.all(Sizes.p24),
            child: Visibility(
              visible: controller.isEditable.value,
              child: _PrimarySpeakerDetailsForm(context),
              replacement: __PrimarySpeakerDetailsFormViewOnly(context),
            ),
          ),
        ),
        gapH24,
      ];
    } else {
      return [
        // Final Talk details section
        // Primary Speaker details section
        _buildExpandableSection(
          context: context,
          title: 'Co - Speaker details',
          isExpanded: true,
          child: AppContainer(
            bgColor: AppColors.speakerBG,
            borderRadius: 8,
            padding: const EdgeInsets.all(Sizes.p24),
            child: Visibility(
              visible: controller.isEditable.value,
              child: _PrimarySpeakerDetailsForm(context),
              replacement: __PrimarySpeakerDetailsFormViewOnly(context),
            ),
          ),
        ),
        gapH24,
        _buildExpandableSection(
          context: context,
          title: 'Final Talk details',
          isExpanded: true,
          child: AppContainer(
            bgColor: AppColors.speakerBG,
            borderRadius: 8,
            padding: const EdgeInsets.all(Sizes.p24),
            child: _FinalTalkDetailsFormViewOnly(context),
          ),
        ),
        gapH24,
      ];
    }
  }

  Widget _buildExpandableSection({
    required BuildContext context,
    required String title,
    required Widget child,
    bool isExpanded = false,
  }) {
    return Obx(() {
      // Create a RxBool for tracking expansion state
      RxBool expanded = isExpanded.obs;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header with expand/collapse toggle
          InkWell(
            onTap: () => expanded.toggle(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
              child: Row(
                children: [
                  Icon(
                    expanded.value
                        ? Icons.keyboard_arrow_down
                        : Icons.keyboard_arrow_right,
                    size: 24,
                  ),
                  gapW8,
                  AppText(
                    title,
                    textStyle:
                        Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.speakerTxtBlack,
                            ),
                  ),
                ],
              ),
            ),
          ),
          // Section content
          AnimatedCrossFade(
            firstChild: const SizedBox(height: 0),
            secondChild: Padding(
              padding: const EdgeInsets.only(
                top: Sizes.p16,
              ),
              child: child,
            ),
            crossFadeState: expanded.value
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),
        ],
      );
    });
  }

  Widget _FinalTalkDetailsForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: AppDropdownInput<String>(
                hintText: 'Choose track',
                labelText: 'Choose track',
                getLabel: (value) => value,
                value: controller.selectedTrack.value.isEmpty
                    ? null
                    : controller.selectedTrack.value,
                options: const [
                  'User Experience',
                  'Customer Experience',
                  'All Things Design',
                  'Design Entrepreneurship',
                ],
                onChanged: (value) {
                  controller.selectedTrack.value = value ?? '';
                  print(controller.selectedTrack);
                },
                validator: (value) => controller.validateTrack(value),
                floatingLabelBehavior: FloatingLabelBehavior.always,
              ),
            ),
            gapW16,
            Expanded(
              child: AppDropdownInput<String>(
                hintText: 'Choose Format',
                labelText: 'Choose Format',
                getLabel: (value) => value,
                value: controller.selectedFormat.value?.title,
                options: talkFormats.map((value) => value.title).toList(),
                onChanged: (value) {
                  TalkFormat? format = talkFormats
                      .firstWhereOrNull((mapValue) => mapValue.title == value);
                  if (format != null) {
                    controller.selectedFormat.value = format;
                  }
                },
                validator: (value) => controller.validateFormat(value),
                floatingLabelBehavior: FloatingLabelBehavior.auto,
              ),
            ),
          ],
        ),
        gapH24,
        Row(
          children: [
            Expanded(
              child: AppDropdownInput<String>(
                hintText: 'Target Audience',
                labelText: 'Target Audience',
                getLabel: (value) => value,
                value: controller.selectedAudience.value.isEmpty
                    ? null
                    : controller.selectedAudience.value,
                options: const [
                  'Beginners',
                  'Mid Level Designers',
                  'Design Leaders',
                ],
                onChanged: (value) {
                  controller.selectedAudience.value = value ?? '';
                },
                validator: (value) => controller.validateAudience(value),
              ),
            ),
            gapW16,
            const Expanded(
              child: SizedBox.shrink(),
            ),
          ],
        ),
        gapH24,
        AppTextFormField(
          hintText: '',
          labelText: 'Title of the talk',
          controller: controller.titleOfTalkCtr,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          validator: (value) => controller.validateTalkTitle(value),
          inputFormatters: [LengthLimitingTextInputFormatter(100)],
        ),
        gapH24,
        AppText(
          'Talk Description',
          textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
        gapH4,
        AppText(
          'Summarize your talk\'s topic, purpose, value and impact.',
          textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w400,
              ),
        ),
        gapH24,
        SizedBox(
          height: 300,
          child: TalkDescriptionEditor(
            controller: controller.talkDescriptionCtr,
            wordLimit: 150,
            height: 300,
          ),
        ),
        gapH24,
        AppText(
          'Key Takeaways',
          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w400, color: const Color(0xFF151515)),
        ),
        gapH4,
        AppText(
          'Highlight three key insights or learnings attendees will walk away with, from your talk.',
          textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w400,
                color: AppColors.txtSecondaryColor,
              ),
        ),
        gapH16,
        AppTextFormField(
          hintText: '',
          labelText: 'Key Takeaway 1*',
          controller: controller.keyTakeaways1Ctr,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          validator: (value) => controller.validateTakeaways(value),
          inputFormatters: [LengthLimitingTextInputFormatter(100)],
        ),
        gapH24,
        AppTextFormField(
          hintText: '',
          labelText: 'Key Takeaway 2 (Optional)',
          controller: controller.keyTakeaways2Ctr,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          inputFormatters: [LengthLimitingTextInputFormatter(100)],
        ),
        gapH24,
        AppTextFormField(
          hintText: '',
          labelText: 'Key Takeaway 3 (Optional)',
          controller: controller.keyTakeaways3Ctr,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          inputFormatters: [LengthLimitingTextInputFormatter(100)],
        ),
        gapH24,
        AppText(
          'Please upload a 30-second promo video introducing yourself and your talk.',
          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
                color: AppColors.txtPrimaryColor,
              ),
        ),
        gapH4,
        AppText(
          'Supported format: MP4, MOV, M4V (max 10 GB). The video will be featured on social media to promote your session.',
          textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w400, color: AppColors.txtSecondaryColor),
        ),
        gapH16,
        AppTextFormField(
          hintText: '',
          labelText: 'Drive link (Provide public access)',
          controller: controller.driveLinkCtr,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          validator: (value) => controller.validateDriveLink(value),
        ),
        gapH24,
        AppText(
          'Upload your presentation',
          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
                color: AppColors.txtPrimaryColor,
              ),
        ),
        gapH4,
        AppText(
          'You can edit your presentation deck up to a week before the conference.',
          textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w400, color: AppColors.txtSecondaryColor),
        ),
        gapH24,
        AppTextFormField(
          hintText: '',
          labelText: 'Deck URL or Drive link (Provide public access)',
          controller: controller.deckUrlCtr,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          validator: (value) => controller.validateDeckLink(value),
        ),
        gapH4,
        AppText(
          'Supported formats: PDF, PPTX and PPT',
          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 12,
              ),
        ),
        gapH12,
        Align(
          alignment: Alignment.center,
          child: AppText(
            textAlign: TextAlign.center,
            'Or upload files directly from your computer',
            textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w400,
                color: AppColors.txtSecondaryColor),
          ),
        ),
        gapH12,
        gapH8,
        SizedBox(
          height: 56,
          child: DottedBorder(
            radius: const Radius.circular(6),
            borderType: BorderType.RRect,
            child: Stack(
              children: [
                DropzoneView(
                  operation: DragOperation.copy,
                  cursor: CursorType.grab,
                  onCreated: (DropzoneViewController ctrl) {
                    controller.dropzoneViewController = ctrl;
                  },
                  onLoaded: () => print('Zone loaded'),
                  onError: (String? ev) => print('Error: $ev'),
                  onHover: () => print('Zone hovered'),
                  onDropFile: (DropzoneFileInterface file) async {
                    MyFiles myFile = MyFiles(
                        (await controller.dropzoneViewWebsiteController
                            ?.getFileData(file)),
                        (await controller.dropzoneViewWebsiteController
                            ?.getFilename(file))!,
                        (await controller.dropzoneViewWebsiteController
                            ?.getFileSize(file))!);
                    controller.presentationFile.clear();
                    controller.presentationFile.add(myFile);
                  },
                  onDropString: (String s) => print('Drop: $s'),
                  onDropFiles: (List<DropzoneFileInterface>? files) =>
                      print('Drop multiple: $files'),
                  onDropStrings: (List<String>? strings) =>
                      print('Drop multiple: $strings'),
                  onLeave: () => print('Zone left'),
                ),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Sizes.p20,
                      vertical: Sizes.p12,
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.file_present),
                        gapW16,
                        const Expanded(
                          child: AppText(
                            'Drag & drop or choose file to upload. Max file size 50 MB',
                          ),
                        ),
                        gapW16,
                        AppButton(
                          'Choose files',
                          textStyle:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: Colors.black,
                                  ),
                          backgroundColor: const Color(0xFFF6F6F7),
                          onPressed: () {
                            controller.pickFilePresentation();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        gapH4,
        AppText(
          'Supported formats: PDF, PPTX and PPT',
          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 12,
              ),
        ),
        Visibility(
          visible: controller.presentationFile.isNotEmpty,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              gapH24,
              Row(
                children: [
                  Expanded(
                    child: AppTextFormField(
                      hintText: '',
                      controller: TextEditingController(
                          text: controller.presentationFile.isEmpty
                              ? ''
                              : controller.presentationFile.first.fileName),
                      readOnly: true,
                      enabled: false,
                      prefixIcon: Icon(Icons.file_copy_outlined),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        gapH24,
      ],
    );
  }

  Widget _FinalTalkDetailsFormViewOnly(BuildContext context) {
    List<TalkDocument>? presentationList = controller.talkDetails?.documents
        .where((value) => value.fileType == 'presentation')
        .toList();
    String presentationFileName = '';
    if (presentationList != null && presentationList.isNotEmpty) {
      presentationFileName = presentationList.first.fileName;
    }
    return Padding(
      padding: const EdgeInsets.all(Sizes.p8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              keyValueItem(
                  context, 'Track', controller.talkDetails?.track ?? ''),
              keyValueItem(
                  context, 'Format', controller.talkDetails?.format ?? ''),
              keyValueItem(context, 'Target Audience',
                  controller.talkDetails?.targetAudience ?? ''),
            ],
          ),
          divider(),
          keyValueItem(
              context, 'Talk Title', controller.talkDetails?.title ?? ''),
          gapH24,
          keyValueItem(context, 'Talk Description',
              controller.talkDescriptionCtr.document.toPlainText() ?? ''),
          divider(),
          keyTakeawaysItem(context, 'Three Key Takeaways', takeawaysList()),
          divider(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                'Pitch of your talk',
                textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.txtPrimaryColor,
                    ),
              ),
              gapH12,
              AppTextField(
                hintText: '',
                controller: controller.driveLinkCtr,
                readOnly: true,
                enabled: false,
                onTap: () {
                  LaunchUrlHelper.launch(controller.driveLinkCtr.text.trim());
                },
                textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.primaryColor,
                    ),
              ),
            ],
          ),
          gapH24,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                'Presentation Deck',
                textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.txtPrimaryColor,
                    ),
              ),
              gapH12,
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      hintText: '',
                      controller:
                          TextEditingController(text: presentationFileName),
                      readOnly: true,
                      enabled: false,
                    ),
                  ),
                  //  const Expanded(child: SizedBox.shrink())
                ],
              )
            ],
          )
        ],
      ),
    );
  }

  Widget __PrimarySpeakerDetailsFormViewOnly(BuildContext context) {
    Speaker? speaker = controller.talkDetails?.speakers
        .firstWhereOrNull((value) => value.role == SpeakerRole.primarySpeaker);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child:
                  keyValueItem(context, 'Name', speaker?.user.firstName ?? ''),
            ),
            Expanded(
              child: keyValueItem(
                  context, 'Email address', speaker?.user.emailId ?? ''),
            ),
            Expanded(
              child: keyValueItem(
                  context, 'Mobile number', speaker?.user.phoneNumber ?? ''),
            ),
          ],
        ),
        gapH24,
        Row(
          children: [
            Expanded(
              child: keyValueItem(context, 'Gender',
                  controller.getGenderString(speaker?.user.gender ?? 0)),
            ),
            Expanded(
              child: keyValueItem(context, 'City', speaker?.user.city ?? ''),
            ),
            Expanded(
              child:
                  keyValueItem(context, 'Country', speaker?.user.country ?? ''),
            ),
          ],
        ),
        gapH16,
        keyValueItem(
            context, 'Your Bio', controller.bioCtr.document.toPlainText()),
        divider(),
        AppText(
          'Professional details',
          textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
        ),
        divider(),
        Row(
          children: [
            Expanded(
              child: keyValueItem(
                  context, 'Work email address', speaker?.user.workEmail ?? ''),
            ),
            Expanded(
              child: keyValueItem(context, 'Current profile/Designation',
                  speaker?.user.designation ?? ''),
            ),
            Expanded(
              child: keyValueItem(
                  context, 'Organization', speaker?.user.orgName ?? ''),
            ),
          ],
        ),
        gapH24,
        Row(
          children: [
            Expanded(
              child: keyValueItem(
                  context, 'Industry', speaker?.user.industry ?? ''),
            ),
            Expanded(
              child: keyValueItem(context, 'Years of experience',
                  speaker?.user.yearsOfExperience ?? ''),
            ),
            Expanded(
              child: keyValueItem(
                  context, 'LinkedIn', speaker?.user.linkedinUrl ?? ''),
            ),
          ],
        ),
        gapH24,
        keyValueItem(context, 'X handle', speaker?.user.twitterUrl ?? ''),
        divider(),
        AppText(
          'Image for website',
          textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
        ),
        gapH16,
        ImageSelectionPage(
          images: controller.websiteFile,
          pickImage: () {
            controller.pickFileWebsite();
          },
          removeImage: (index) {
            if (controller.websiteFile[index].talkDocument != null) {
              controller.deleteTalkDocument(
                  '${controller.websiteFile[index].talkDocument?.talkDocumentId ?? ''}');
            }
            controller.websiteFile.removeAt(index);
          },
          viewOnly: true,
        ),
      ],
    );
  }

  Widget divider() {
    return const Column(
      children: [
        gapH24,
        Divider(
          height: 1,
        ),
        gapH24,
      ],
    );
  }

  Widget keyValueItem(BuildContext context, String key, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          key,
          textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
        ),
        gapH12,
        AppText(
          value,
          textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.txtSecondaryColor,
              ),
        ),
      ],
    );
  }

  List<String> takeawaysList() {
    List<String> list = [];
    if (controller.keyTakeaways1Ctr.text.isNotEmpty) {
      list.add(controller.keyTakeaways1Ctr.text.trim());
    }
    if (controller.keyTakeaways2Ctr.text.isNotEmpty) {
      list.add(controller.keyTakeaways2Ctr.text.trim());
    }
    if (controller.keyTakeaways3Ctr.text.isNotEmpty) {
      list.add(controller.keyTakeaways3Ctr.text.trim());
    }
    return list;
  }

  Widget keyTakeawaysItem(
      BuildContext context, String key, List<String> values) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          key,
          textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
        ),
        gapH12,
        Column(
          children: List.generate(values.length, (index) {
            return Column(
              children: [
                Row(
                  children: [
                    AppText(
                      'Key Takeaway ${index + 1}:',
                      textStyle:
                          Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.txtSecondaryColor,
                              ),
                    ),
                    Expanded(
                      child: AppText(
                        values[index],
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                ),
                      ),
                    ),
                  ],
                ),
                gapH24,
              ],
            );
          }),
        ),
      ],
    );
  }

  Widget _PrimarySpeakerDetailsForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          'Personal details',
          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
                color: AppColors.txtPrimaryColor,
              ),
        ),
        gapH16,
        Row(
          children: [
            Expanded(
              child: AppTextFormField(
                hintText: '',
                labelText: 'First name',
                controller: controller.firstNameCtr,
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                validator: (value) => controller.validateFirstName(value),
              ),
            ),
            gapW16,
            Expanded(
              child: AppTextFormField(
                hintText: '',
                labelText: 'Last name',
                controller: controller.lastNameCtr,
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                validator: (value) => controller.validateLastName(value),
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
                labelText: 'Email address',
                controller: controller.emailCtr,
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                validator: (value) => controller.validateEmail(value),
                enabled: false,
              ),
            ),
            gapW16,
            Expanded(
              child: InternationalPhoneNumberInput(
                onInputChanged: (PhoneNumber number) {
                  print(number.phoneNumber);
                  controller.number = number;
                },
                onInputValidated: (bool value) {
                  print(value);
                },
                selectorConfig: const SelectorConfig(
                    selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
                    showFlags: false,
                    leadingPadding: 0,
                    trailingSpace: false,
                    setSelectorButtonAsPrefixIcon: true),
                textFieldController: controller.mobileCtr,
                textStyle: Theme.of(context).textTheme.bodySmall,
                ignoreBlank: false,
                autoValidateMode: AutovalidateMode.onUserInteraction,
                selectorTextStyle: Theme.of(context).textTheme.bodySmall,
                formatInput: true,
                initialValue: controller.number,
                keyboardType: const TextInputType.numberWithOptions(
                    signed: true, decimal: true),
                // inputBorder: OutlineInputBorder(),
                onSaved: (PhoneNumber number) {
                  print('On Saved: $number');
                },
                inputBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      width: 10,
                      color: Colors.red,
                    ),
                    borderRadius: BorderRadius.circular(Sizes.p8)),
                inputDecoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: const BorderSide(
                          width: 0.01,
                          color: AppColors.borderColor,
                        ),
                        borderRadius: BorderRadius.circular(Sizes.p8)),
                    hintText: '000-000-0000',
                    labelText: 'Mobile number',
                    hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.txtSecondaryColor,
                        ),
                    labelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.txtSecondaryColor,
                          fontWeight: FontWeight.w400,
                        ),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 16, horizontal: 10),
                    floatingLabelBehavior: FloatingLabelBehavior.always),
              ),
            ),
          ],
        ),
        gapH24,
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AppDropdownInput<String>(
                labelText: 'Gender',
                hintText: 'Gender',
                getLabel: (value) => value,
                value: controller.selectedGender.value.isEmpty
                    ? null
                    : controller.selectedGender.value,
                onChanged: (String? value) {
                  controller.selectedGender.value = value ?? '';
                },
                validator: (value) => controller.validateGender(value),
                options: const ['Male', 'Female', 'Other'],
              ),
            ),
            gapW16,
            Expanded(
              child: AppDatePicker(
                labelText: 'Date of birth (Optional)',
                hintText: 'DD/MM/YYYY',
                dateFormat: 'DD/MM/YYYY',
                controller: controller.dobCtr,
                firstDate: DateTime.now().subtract(
                  const Duration(days: 36500),
                ),
                lastDate: DateTime.now(),
                // validator: (value) => controller.validateDate(value),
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
                labelText: 'City',
                controller: controller.cityCtr,
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                validator: (value) => controller.validateCity(value),
              ),
            ),
            gapW16,
            Expanded(
              child: AppTextFormField(
                labelText: 'Country',
                readOnly: true,
                onTap: () {
                  showCountryPicker(
                    context: context,
                    onSelect: (onSelectedCountry) {
                      controller.countryCtr.text = onSelectedCountry.name;
                    },
                    showPhoneCode: false,
                  );
                },
                hintText: 'Select',
                controller: controller.countryCtr,
                validator: (value) => controller.validateCountry(value),
                floatingLabelBehavior: FloatingLabelBehavior.auto,
              ),
            ),
          ],
        ),
        gapH24,
        SizedBox(
          height: 200,
          child: TalkDescriptionEditor(
            controller: controller.bioCtr,
            wordLimit: 100,
            height: 200,
          ),
        ),
        gapH24,
        AppText(
          'Professional details',
          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w400,
            color: AppColors.txtPrimaryColor,
          ),
        ),
        gapH24,
        Row(
          children: [
            Expanded(
              child: AppTextFormField(
                hintText: '',
                labelText: 'Work email address',
                controller: controller.workEmailCtr,
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                validator: (value) => controller.validateEmail(value),
              ),
            ),
            gapW16,
            Expanded(
              child: AppTextFormField(
                hintText: '',
                labelText: 'Current profile/Designation',
                controller: controller.designationCtr,
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                validator: (value) => controller.validateDesignation(value),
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
                labelText: 'Organization',
                controller: controller.organizationCtr,
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                validator: (value) => controller.validateOrganization(value),
              ),
            ),
            gapW16,
            Expanded(
              child: AppDropdownInput<String>(
                labelText: 'Industry (Optional)',
                hintText: 'Select',
                getLabel: (value) => value,
                value: controller.selectedIndustry.value.isEmpty
                    ? null
                    : controller.selectedIndustry.value,
                onChanged: (String? value) {
                  controller.selectedIndustry.value = value ?? '';
                },
                options: controller.industries,
              ),
            ),
          ],
        ),
        gapH24,
        Row(
          children: [
            Expanded(
              child: AppDropdownInput<String>(
                labelText: 'Years of experience',
                hintText: 'Select',
                getLabel: (value) => value,
                value: controller.selectedExperience.value.isEmpty
                    ? null
                    : controller.selectedExperience.value,
                onChanged: (String? value) {
                  controller.selectedExperience.value = value ?? '';
                },
                validator: (value) => controller.validateExperience(value),
                options: const [
                  'Student',
                  '0-2',
                  '3-5',
                  '5-10',
                  '10-15',
                  '15-20',
                  '20 and above'
                ],
              ),
            ),
            gapW16,
            Expanded(
              child:  AppTextFormField(
                hintText: 'Add URL',
                labelText: 'Linkdin URL',
                controller: controller.linkedInCtr,
                floatingLabelBehavior: FloatingLabelBehavior.auto,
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
            ),
          ],
        ),
        gapH24,
        AppTextFormField(
          hintText: '',
          labelText: 'X (Twitter) handle',
          controller: controller.xCtr,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
        ),
        gapH24,
        AppText(
          'Upload images for website*',
          textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
        gapH4,
        AppText(
          'Supported formats: JPG and PNG (maximum 10MB per image). At least one photo is required for the website.',
          textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w400,
              ),
        ),
        ImageSelectionPage(
          images: controller.websiteFile,
          pickImage: () {
            controller.pickFileWebsite();
          },
          removeImage: (index) {
            if (controller.websiteFile[index].talkDocument != null) {
              controller.deleteTalkDocument(
                  '${controller.websiteFile[index].talkDocument?.talkDocumentId ?? ''}');
            }
            controller.websiteFile.removeAt(index);
            controller.update();
          },
          viewOnly: false,
        ),
        /*Visibility(
          visible: controller.websiteFile.isEmpty,
          child: SizedBox(
            height: 56,
            child: DottedBorder(
              radius: const Radius.circular(6),
              borderType: BorderType.RRect,
              child: Stack(
                children: [
                  DropzoneView(
                    operation: DragOperation.copy,
                    cursor: CursorType.grab,
                    onCreated: (DropzoneViewController ctrl) {
                      controller.dropzoneViewWebsiteController = ctrl;
                    },
                    onLoaded: () => print('Zone loaded'),
                    onError: (String? ev) => print('Error: $ev'),
                    onHover: () => print('Zone hovered'),
                    onDropFile: (DropzoneFileInterface file) async {
                      MyFiles myFile = MyFiles(
                          (await controller.dropzoneViewWebsiteController
                              ?.getFileData(file)),
                          (await controller.dropzoneViewWebsiteController
                              ?.getFilename(file))!,
                          (await controller.dropzoneViewWebsiteController
                              ?.getFileSize(file))!);
                      controller.websiteFile.add(myFile);
                    },
                    onDropString: (String s) => print('Drop: $s'),
                    onDropFiles: (List<DropzoneFileInterface>? files) =>
                        print('Drop multiple: $files'),
                    onDropStrings: (List<String>? strings) =>
                        print('Drop multiple: $strings'),
                    onLeave: () => print('Zone left'),
                  ),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Sizes.p20,
                        vertical: Sizes.p12,
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.file_present),
                          gapW16,
                          const Expanded(
                            child: AppText(
                              'Drag & drop or choose file to upload. Max file size 24 MB',
                            ),
                          ),
                          gapW16,
                          AppButton(
                            'Choose files',
                            textStyle:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      color: Colors.black,
                                    ),
                            backgroundColor: const Color(0xFFF6F6F7),
                            onPressed: () {
                              controller.pickFileWebsite();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),*/
      ],
    );
  }

  Widget _InviteCoSpeakerForm(
      BuildContext context, String title, bool showSendButton) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(title,
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w400,
                )),
        gapH24,
        Row(
          children: [
            Expanded(
              child: AppTextFormField(
                hintText: 'Add Co-speaker Email-ID',
                controller: controller.coSpeakerCtr,
                floatingLabelBehavior: FloatingLabelBehavior.auto,
              ),
            ),
            Visibility(
              visible: showSendButton,
              child: AppIconButton(
                icon: const Icon(Icons.send),
                onPressed: () {
                  String? valid = controller
                      .validateEmail(controller.coSpeakerCtr.text.trim());
                  print(valid);
                  if (valid == null) {
                    controller.sentCoSpeakerInvite(
                        controller.coSpeakerCtr.text.trim());
                  }
                },
              ),
            )
          ],
        ),
      ],
    );
  }
}

class AuthenticatedCachedImage extends StatelessWidget {
  final String imageUrl;
  final String apiToken;

  const AuthenticatedCachedImage({
    super.key,
    required this.imageUrl,
    required this.apiToken,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      httpHeaders: {
        'Access-Token': '$apiToken',
      },
      // on web we often need to force a GET so headers are sent:
      imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet,
      placeholder: (ctx, url) => const Center(
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
      errorWidget: (ctx, url, err) => const Icon(Icons.error_outline),
      fit: BoxFit.cover,
    );
  }
}

class AuthenticatedMemoryImage extends StatefulWidget {
  final String imageUrl;
  final String apiToken;

  const AuthenticatedMemoryImage({
    super.key,
    required this.imageUrl,
    required this.apiToken,
  });

  @override
  State<AuthenticatedMemoryImage> createState() =>
      _AuthenticatedMemoryImageState();
}

class _AuthenticatedMemoryImageState extends State<AuthenticatedMemoryImage> {
  late Future<Uint8List> _imageBytes;

  @override
  void initState() {
    super.initState();
    _imageBytes = _fetchImage();
    print(widget.apiToken);
  }

  Future<Uint8List> _fetchImage() async {
    final resp = await http.get(
      Uri.parse(widget.imageUrl),
      headers: {
        'Access-Token': '${widget.apiToken}',
      },
    );
    print(resp.statusCode);
    if (resp.statusCode == 200) {
      return resp.bodyBytes;
    }
    throw Exception('Failed to load image (${resp.statusCode})');
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List>(
      future: _imageBytes,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snap.hasError) {
          return const Icon(Icons.error_outline);
        }
        return Image.memory(
          snap.data!,
          fit: BoxFit.cover,
        );
      },
    );
  }
}
