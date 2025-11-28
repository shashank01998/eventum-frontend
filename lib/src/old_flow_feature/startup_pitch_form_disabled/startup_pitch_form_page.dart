import 'package:components/common_widget/app_styled_text.dart';
import 'package:components/common_widget/info_view.dart';
import 'package:country_picker/country_picker.dart';
import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:eventum_app/src/old_flow_feature/speaker_dashboard/widget/co-speaker-card.dart';
import 'package:eventum_app/src/old_flow_feature/speaker_dashboard/widget/profile_image_widget.dart';
import 'package:eventum_app/src/old_flow_feature/startup_pitch_form/startup_pitch_form_controller.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
import 'package:eventum_app/src/old_flow_feature/speaker_dashboard/controller/speaker_dashboard_controller.dart';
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
import 'package:intl_phone_number_input/intl_phone_number_input.dart'
    show
        InternationalPhoneNumberInput,
        PhoneInputSelectorType,
        PhoneNumber,
        SelectorConfig;
import 'package:styled_text/tags/styled_text_tag_action.dart';

import '../../core/response_model/talk_response.dart';

class StartupPitchFormPage extends StatelessWidget {
  StartupPitchFormPage({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final controller = Get.find<StartupPitchFormController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StartupPitchFormController>(builder: (controller) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                                  gapH32,

                                  // Speaker submission timeline section
                                  _buildExpandableSection(
                                    context: context,
                                    title: 'Entry submission timeline',
                                    isExpanded: true,
                                    child: const SpeakerTimeline(
                                      //  currentStage: controller.currentStage.value,
                                      stages: [
                                        Stage(
                                          date: "19th Jul",
                                          title: "Proposal",
                                          description:
                                              "Submit your\nproposal by 19th July",
                                        ),
                                        Stage(
                                            date: "26th Jul",
                                            title: "Curation",
                                            description:
                                                "The submission is being\ncurated"),
                                        Stage(
                                            date: "28th Jul",
                                            title: "Result",
                                            description:
                                                "Result of your submission will\nbe announced"),
                                        Stage(
                                            date: "23rd Aug",
                                            title: "Update",
                                            description:
                                                "Update your final submission\nbefore the deadline"),
                                        Stage(
                                            date: "30th Aug",
                                            title: "Final submission",
                                            description:
                                                "Edit changes to your final\nsubmission before the deadline"),
                                      ],
                                    ),
                                  ),
                                  gapH24,

                                  ///TODO list here
                                  Column(
                                    children: makeListInSequence(context),
                                  ),

                                  Row(
                                    children: [
                                      Checkbox(
                                          value: controller.tcSelected.value,
                                          onChanged: (value) {
                                            controller.tcSelected.value =
                                                value ?? false;
                                          }),
                                      AppStyledText(
                                        'By submitting, you agree to our <link href="${Config.startupPitchPrivacyUrl}">terms and conditions</link> and confirm that all provided details are accurate.',
                                        tags: {
                                          'link': StyledTextActionTag(
                                            (String? text,
                                                Map<String?, String?> attrs) {
                                              final String? link =
                                                  attrs['href'];
                                              LaunchUrlHelper.launch(
                                                  link ?? '');
                                            },
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                  decoration:
                                                      TextDecoration.underline,
                                                  color: AppColors.primaryColor,
                                                ),
                                          ),
                                        },
                                      ),
                                    ],
                                  ),
                                 /* AppCheckBox(
                                    title:
                                        'By submitting, you agree to our terms and conditions and confirm that all provided details are accurate.',
                                    value: controller.tcSelected.value,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    onChanged: (value) {
                                      controller.tcSelected.value =
                                          value ?? false;
                                    },
                                    titleTextStyle: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: AppColors.txtSecondaryColor,
                                        ),
                                  ),*/
                                  gapH32,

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
                                  gapH32,

                                  // About UXINDIA25 section
                                  _buildExpandableSection(
                                    context: context,
                                    title: 'About DESIGN PITCH’25',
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
                                                'Design Pitch is a startup contest for designers and creatives, organized by UMO Design Foundation. It invites individuals and teams to submit bold, design-led solutions to real-world problems—whether in sustainability, healthcare, education, urban living, or digital wellness. Participants share a Figma prototype and a short pitch brief, with top ideas earning the chance to pitch live at UXINDIA25. No startup experience needed—just creativity, purpose, and a business-viable idea.',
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
                                                'assets/speaker/about_design_pitch.svg',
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
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(Sizes.p8),
                                      side: const BorderSide(
                                          color: AppColors.primaryColor)),
                                ),
                              ),
                              gapW16,
                              Visibility(
                                visible: controller.isEditable.value,
                                child: AppButton(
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
                                ),
                                replacement: AppTxtButton(
                                  title:  'Edit',
                                  shape: RoundedRectangleBorder(
                                    side: BorderSide(color: AppColors.primaryColor),
                                    borderRadius: BorderRadius.circular(Sizes.p8)
                                  ),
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
                                ),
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
              width: 300,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(Sizes.p16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    loginSpeakerCard(context),
                   // infoToPrimarySpeaker(context),
                  //  const Divider(),
                  //  coContributorToAdd(),
                    //  inviteCoSpeaker(context),
                  //  coSpeakerList(context),
                  ],
                ),
              ))
        ],
      );
    });
  }

  Widget loginSpeakerCard(BuildContext context) {
    return CoSpeakerCard(
      name: controller.talkDetails?.loggedInUser.firstName ?? '',
      email: controller.talkDetails?.loggedInUser.emailId ?? "",
      designation: '',
      location: '',
      status: 'Primary',
      // avatarUrl: '',
    );
  }

  Widget coContributorToAdd() {
    return Obx(() {
      return Column(
        children: [
          AppCheckBox(
            title: 'I have co-contributors to add.',
            value: controller.haveCoContributor.value,
            crossAxisAlignment: CrossAxisAlignment.center,
            onChanged: (value) =>
                controller.haveCoContributor.value = value ?? false,
          ),
          gapH8,
          Visibility(
            visible: controller.haveCoContributor.value,
            child: AppContainer(
              showShadow: false,
              bgColor: AppColors.speakerBG,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppText(
                    'Enter your co-contributor’s email addresses below. They’ll receive an invite to complete their details after you save or submit this form.',
                  ),
                  gapH16,
                  AppTextField(
                    labelText: 'Add Co-contributor email-Ids',
                    hintText: '',
                    controller: controller.coContributorCtr,
                  ),
                  gapH16,
                  AppButton(
                    'Invite',
                    onPressed: () {
                      if (controller.talkId?.isNotEmpty ?? false) {
                        String? valid = controller.validateEmail(
                            controller.coContributorCtr.text.trim());
                        if (valid == null) {
                          controller.sentCoContributorInvite(
                              controller.coContributorCtr.text.trim());
                        }
                      } else {
                        SnackBarHelper().showSnackBar(
                            'Please set up your design pitch before adding a co-contributor.');
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget infoToPrimarySpeaker(BuildContext context) {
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
              'As the primary contributor, you\'re responsible for submitting the entry and your details. If you have co-contributors, invite them by entering their email addresses so they can complete their profiles. Your submission will be marked complete only when all required information is submitted.',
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
  }

  /* Widget inviteCoSpeaker(BuildContext context) {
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
*/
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
            /* onRemove: () {
              controller.removeCoSpeaker(user.userId.toString());
            },
            onResend: isPrimarySpeaker
                ? () {
                    controller
                        .resendCoSpeakerInvitation(user.userId.toString());
                  }
                : null,*/
          );
        }));
  }

  List<Widget> makeListInSequence(BuildContext context) {
    if (controller.userType.value is SpeakerUser) {
      return [
        // Final Talk details section
        _buildExpandableSection(
          context: context,
          title: 'Proposed Entry details',
          isExpanded: true,
          child: AppContainer(
            bgColor: AppColors.speakerBG,
            borderRadius: 8,
            padding: const EdgeInsets.all(Sizes.p24),
            child: Visibility(
              visible: controller.shouldTalkDetailsEditable(),
              replacement: _finalTalkDetailsFormViewOnly(context),
              child: _finalTalkDetailsForm(context),
            ),
          ),
        ),
        gapH24,
        // Primary Speaker details section
        _buildExpandableSection(
          context: context,
          title: 'Primary Contributor details',
          isExpanded: true,
          child: AppContainer(
            bgColor: AppColors.speakerBG,
            borderRadius: 8,
            padding: const EdgeInsets.all(Sizes.p24),
            child: Visibility(
              visible: controller.isEditable.value,
              replacement: _primarySpeakerDetailsFormViewOnly(context),
              child: _primarySpeakerDetailsForm(context),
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
              replacement: _primarySpeakerDetailsFormViewOnly(context),
              child: _primarySpeakerDetailsForm(context),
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
            child: _finalTalkDetailsFormViewOnly(context),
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

  Widget _finalTalkDetailsForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextFormField(
          hintText: '',
          labelText: 'Startup / Idea Name (if any)',
          controller: controller.titleOfTalkCtr,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          validator: (value) => controller.validateTalkTitle(value),
        ),
        gapH24,
        AppTextFormField(
          hintText: '',
          labelText: 'One-line Pitch (max 150 characters)',
          controller: controller.talkDescriptionCtr,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          validator: (value) => controller.validateTalkDescription(value),
          inputFormatters: [LengthLimitingTextInputFormatter(150)],
        ),
        AppText(
          'e.g., "A mobile app that connects farmers directly to local markets."',
          textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w400,
                color: AppColors.txtSecondaryColor,
              ),
        ),
        gapH24,
        Row(
          children: [
            Expanded(
              child: AppDropdownInput<String>(
                hintText: 'Stage of the idea',
                labelText: 'Stage of the idea',
                getLabel: (value) => value,
                value: controller.selectedFormat.value.isEmpty
                    ? null
                    : controller.selectedFormat.value,
                options: const [
                  'Just an idea',
                  'Prototype (Figma, MVP, etc.)',
                  'Beta users / Pilot running',
                  'Launched product/service',
                ],
                onChanged: (value) {
                  controller.selectedFormat.value = value ?? '';
                  print(controller.selectedFormat);
                },
                validator: (value) => controller.validateTrack(value),
                floatingLabelBehavior: FloatingLabelBehavior.always,
              ),
            ),
            gapW16,
            const Expanded(
              child: SizedBox.shrink(),
            ),
          ],
        ),
        gapH24,
        AppText(
          'What Problem Are You Solving?',
          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF151515),
              ),
        ),
        gapH4,
        AppText(
          'Briefly explain the pain point you’re addressing – max 200 words',
          textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.txtSecondaryColor,
              ),
        ),
        gapH16,
        SizedBox(
          height: 300,
          child: TalkDescriptionEditor(
            controller: controller.keyTakeaways1Ctr,
            wordLimit: 200,
            height: 300,
          ),
        ),
        gapH24,
        AppText(
          'Your Solution',
          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF151515),
              ),
        ),
        gapH4,
        AppText(
          'Describe your product, service, or prototype – max 200 words',
          textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.txtSecondaryColor,
              ),
        ),
        gapH16,
        SizedBox(
          height: 300,
          child: TalkDescriptionEditor(
            controller: controller.keyTakeaways2Ctr,
            wordLimit: 200,
            height: 300,
          ),
        ),
        gapH24,
        AppText(
          'What Is the Social and/or Business Impact?',
          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF151515),
              ),
        ),
        gapH4,
        AppText(
          'Share expected or existing outcomes – max 150 words',
          textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.txtSecondaryColor,
              ),
        ),
        gapH16,
        SizedBox(
          height: 300,
          child: TalkDescriptionEditor(
            controller: controller.keyTakeaways3Ctr,
            wordLimit: 150,
            height: 300,
          ),
        ),
        gapH24,
        AppText(
          'How Did You Use Design Thinking or UX Methods?',
          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF151515),
              ),
        ),
        gapH4,
        AppText(
          'Highlight user research, testing, prototyping, etc. – max 150 words',
          textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.txtSecondaryColor,
              ),
        ),
        gapH16,
        SizedBox(
          height: 300,
          child: TalkDescriptionEditor(
            controller: controller.keyTakeaways4Ctr,
            wordLimit: 150,
            height: 300,
          ),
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
          'You may share links to your prototype or live product in the presentation',
          textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w400, color: AppColors.txtSecondaryColor),
        ),
        gapH24,
        AppTextFormField(
          hintText: '',
          labelText: 'Deck URL or Drive link (Provide public access)',
          controller: controller.deckUrlCtr,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          // validator: (value) => controller.validateDeckLink(value),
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
                        Expanded(
                          child: AppText(
                            'Drag & drop or choose file to upload. Max file size 50 MB',
                            textStyle: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF3E4040),
                                ),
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
                      enabled: true,
                      prefixIcon: const Icon(Icons.file_copy_outlined),
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              if (controller
                                      .presentationFile.first.talkDocument !=
                                  null) {
                                controller.deleteTalkDocument(
                                    '${controller.presentationFile.first.talkDocument?.talkId ?? ''}');
                              }
                              controller.presentationFile.clear();
                            },
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              controller.pickFilePresentation();
                            },
                            icon: const Icon(
                              Icons.edit,
                              color: Colors.blue,
                            ),
                          )
                        ],
                      ),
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

  Widget _finalTalkDetailsFormViewOnly(BuildContext context) {
    String presentationFileName = '';
    if (controller.presentationFile.isNotEmpty) {
      presentationFileName = controller.presentationFile.first.fileName;
    }
    return Padding(
      padding: const EdgeInsets.all(Sizes.p8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          keyValueItem(context, 'Startup / Idea Name (if any)',
              controller.talkDetails?.title ?? ''),
          gapH24,
          keyValueItem(context, 'One-line Pitch (max 150 characters)',
              controller.talkDetails?.description ?? ''),
          gapH24,
          keyValueItem(context, 'Stage of the idea',
              controller.talkDetails?.format ?? ''),
          divider(),
          keyValueItem(context, 'What Problem Are You Solving?',
              controller.keyTakeaways1Ctr.document.toPlainText().trim()),
          gapH24,
          keyValueItem(context, 'Your Solution',
              controller.keyTakeaways2Ctr.document.toPlainText().trim()),
          gapH24,
          keyValueItem(context, 'What Is the Social and/or Business Impact?',
              controller.keyTakeaways3Ctr.document.toPlainText().trim()),
          gapH24,
          keyValueItem(
              context,
              'How Did You Use Design Thinking or UX Methods?',
              controller.keyTakeaways4Ctr.document.toPlainText().trim()),
          divider(),
          // keyTakeawaysItem(context, 'Three Key Takeaways', takeawaysList()),
          // divider(),
          Visibility(
            visible: controller.deckUrlCtr.text.isNotEmpty,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  'Presentation deck',
                  textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.txtPrimaryColor,
                      ),
                ),
                gapH12,
                AppTextField(
                  hintText: '',
                  controller: controller.deckUrlCtr,
                  readOnly: true,
                  enabled: true,
                  onTap: () {
                    LaunchUrlHelper.launch(controller.deckUrlCtr.text.trim());
                  },
                  /*suffixIcon: AppTxtButton(
                    title: 'View',
                    textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF1964FF),
                        ),
                    onPressed: () {
                      LaunchUrlHelper.launch(controller.deckUrlCtr.text.trim());
                    },
                  ),*/
                  textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.primaryColor,
                      ),
                ),
              ],
            ),
          ),
          gapH24,
          Visibility(
            visible: controller.presentationFile.isNotEmpty,
            child: Column(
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
                        enabled: true,
                        suffixIcon: AppTxtButton(
                          title: 'View',
                          textStyle:
                              Theme.of(context).textTheme.labelLarge?.copyWith(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF1964FF),
                                  ),
                          onPressed: () {
                            LaunchUrlHelper.launch(
                                '${Config.presentationFileUrl}$presentationFileName');
                          },
                        ),
                      ),
                    ),
                    //  const Expanded(child: SizedBox.shrink())
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _primarySpeakerDetailsFormViewOnly(BuildContext context) {
    Speaker? speaker = controller.talkDetails?.speakers
        .firstWhereOrNull((value) => value.role == SpeakerRole.primarySpeaker);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          'Personal details',
          textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
        ),
        const Divider(),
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
        gapH8,
        AppText(
          value,
          textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.txtSecondaryColor,
              ),
        ),
      ],
    );
  }

  /*List<String> takeawaysList() {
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
*/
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

  Widget _primarySpeakerDetailsForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          'Primary contributor details ',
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
                labelText: 'Personal Email address',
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
                //  textFieldController: controller.mobileCtr,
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
                dateFormat: 'dd/MM/yyyy',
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
                suffixIcon: const Icon(Icons.arrow_drop_down),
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
              child: AppTextFormField(
                hintText: 'Add URL',
                labelText: 'LinkedIn URL',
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
          'Upload your images *',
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
                  if (valid == null) {}
                },
              ),
            )
          ],
        ),
      ],
    );
  }
}
