import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_styled_text.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/dxs/participents/authentication/widget/auth_title.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:styled_text/tags/styled_text_tag_action.dart';

class LoginDXSAccount extends StatelessWidget {
  const LoginDXSAccount({super.key});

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
                'Glad to see you again',
                isPrimary: false,
              ),
              gapH8,
              AppText(
                'Welcome to Eventum, Sign in below',
                textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.txtSecondaryColor,
                    ),
              ),
              gapH48,
              AppTextFormField(
                hintText: 'Enter your email',
                labelText: 'Email address',
                controller: TextEditingController(),
              ),
              gapH24,
              AppTextFormField(
                hintText: '6+ characters',
                labelText: 'Password',
                controller: TextEditingController(),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: AppTxtButton(
                  title: 'Forgot password ?',
                  onPressed: () {},
                  minimumSize: const Size(110, 30),
                  textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppColors.txtSecondaryColor,
                        fontSize: 12,
                      ),
                ),
              ),
              gapH24,
              AppButton(
                'Sign in',
                onPressed: () {},
                minimumSize: Size(1000, 50),
              ),
              gapH16,
              AppStyledText(
                'Don’t have an account? <link href="sign_in">Register</link>',
                textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.txtPrimaryColor,
                    ),
                tags: {
                  'link': StyledTextActionTag(
                    (String? text, Map<String?, String?> attrs) {},
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: AppColors.secondaryColor,
                        ),
                  ),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
