import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/common_widget/info_view.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/dxs/participents/account_setup/widget/attendee_item_dxs_widget.dart';
import 'package:eventum_app/src/dxs/participents/account_setup/widget/base_container.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddParticipentsDxs extends StatelessWidget {
  const AddParticipentsDxs({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: SizedBox(
        width: 600,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Sizes.p16),
          child: BaseContainer(
            child: Padding(
              padding: const EdgeInsets.all(Sizes.p16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AttendeeItemDxsWidget(
                    title: '1st member',
                    onSave: (AttendeeDetails) {},
                  ),
                  const InviteAttandeeWidget(
                    title: '2nd Member',
                  ),
                  const InviteAttandeeWidget(
                    title: '3rd Member',
                  ),
                  const InviteAttandeeWidget(
                    title: '4th Member',
                  ),
                  gapH16,
                  Align(
                    alignment: Alignment.centerRight,
                    child: AppButton(
                      'Register',
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class InviteAttandeeWidget extends StatefulWidget {
  final String title;

  const InviteAttandeeWidget({super.key, required this.title});

  @override
  State<InviteAttandeeWidget> createState() => _InviteAttandeeWidgetState();
}

class _InviteAttandeeWidgetState extends State<InviteAttandeeWidget> {
  bool _isExpanded = false;
  final expansionController = ExpansionTileController();

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      padding: EdgeInsets.zero,
      showShadow: false,
      bgColor: Color(0xFFF6F6F7),
      child: ExpansionTile(
        controller: expansionController,
        title: Row(
          children: [
            AppContainer(
              bgColor: AppColors.bgGreyColor,
              padding: EdgeInsets.zero,
              showShadow: false,
              width: 82,
              height: 72,
              child: Image.asset('assets/dummy/guy_in_a_sweatshirt.png'),
            ),
            gapW12,
            Expanded(
              child: AppText(
                widget.title,
                textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.txtPrimaryColor,
                    ),
              ),
            ),
          ],
        ),
        trailing: AnimatedRotation(
          turns: _isExpanded ? .5 : 0,
          duration: const Duration(milliseconds: 300),
          child: const Icon(
            Icons.arrow_drop_down,
            color: AppColors.activeColor,
          ),
        ),
        onExpansionChanged: (value) {
          setState(() {
            _isExpanded = value;
          });
        },
        tilePadding: const EdgeInsets.symmetric(
          horizontal: Sizes.p16,
          vertical: 0,
        ),
        shape: const Border(),
        //childrenPadding: const EdgeInsets.all(Sizes.p20),
        children: [
          const Divider(),
          Padding(
            padding: EdgeInsets.all(Sizes.p16),
            child: Column(
              children: [
                AppTextFormField(
                  hintText: 'Enter here',
                  labelText: 'Email address*',
                  controller: TextEditingController(),
                ),
                gapH16,
                InfoView(
                  bgColor: AppColors.infoBgColor,
                  leadingIcon: const Icon(
                    Icons.info_outline,
                    color: AppColors.infoIconColor,
                  ),
                  titleTxt: AppText(
                    'We will send an invitation to your team member and they will be onboarding on the platform. All members of this team will have a shared page.',
                    textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: const Color(0xFF014361),
                          fontSize: Sizes.p12,
                        ),
                  ),
                ),
                gapH8,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AppTxtButton(
                      title: 'Cancel',
                      textStyle:
                          Theme.of(context).textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: AppColors.errorColor,
                              ),
                      onPressed: () {},
                    ),
                    AppTxtButton(
                      title: 'Invite',
                      textStyle:
                          Theme.of(context).textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: AppColors.txtPrimaryColor,
                              ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ).paddingOnly(bottom: Sizes.p24);
  }
}
