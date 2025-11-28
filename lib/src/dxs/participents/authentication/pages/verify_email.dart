import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_styled_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/dxs/participents/authentication/widget/auth_title.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:styled_text/tags/styled_text_tag_action.dart';

class VerifyEmail extends StatelessWidget {
  const VerifyEmail({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 500,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Sizes.p16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const AuthTitle(
                'UMO Design X Social',
              ),
              gapH64,
              const AuthTitle(
                'Check your email',
                isPrimary: false,
              ),
              gapH48,
              AppStyledText(
                'We’ve sent a 6 digit code to <b>*******@umo.com</b> to activate your account.',
                textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.txtSecondaryColor,
                    ),
                tags: {
                  'b': StyledTextActionTag(
                    (String? text, Map<String?, String?> attrs) {},
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.txtPrimaryColor,
                        ),
                  ),
                },
              ),
              gapH24,
              AppTextFormField(
                hintText: 'Enter 6 digit code',
                labelText: 'OTP',
                controller: TextEditingController(),
                keyboardType: TextInputType.number,
              ),
              gapH24,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AppTxtButton(
                    title: 'Resend code',
                    onPressed: () {},
                  ),
                  AppButton(
                    'Verify',
                    onPressed: () {},
                  ),
                ],
              ),
              gapH24,
              Divider(),
              gapH24,
              AppStyledText(
                'Wrong email address? <link>Edit email</link>',
                textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.txtSecondaryColor,
                    ),
                tags: {
                  'link': StyledTextActionTag(
                    (String? text, Map<String?, String?> attrs) {},
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.secondaryColor,
                        ),
                  ),
                },
              ),
              gapH64,
            ],
          ),
        ),
      ),
    );
  }
}
