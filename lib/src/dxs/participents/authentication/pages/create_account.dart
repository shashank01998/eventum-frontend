import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_styled_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/dxs/participents/authentication/widget/auth_title.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:styled_text/tags/styled_text_tag_action.dart';

class CreateAccount extends StatelessWidget {
  const CreateAccount({super.key});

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
                'Create Eventum Account',
                isPrimary: false,
              ),
              gapH48,
              AppTextFormField(
                hintText: 'Enter Email Address',
                labelText: 'Email',
                controller: TextEditingController(),
              ),
              gapH24,
              AppButton(
                'Create Account',
                minimumSize: Size(
                  1000,
                  50
                ),
                onPressed: () {},
              ),
              gapH16,
              AppStyledText(
                'Already have an account? <link href="sign_in">Sign in</link>',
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
              gapH64,
            ],
          ),
        ),
      ),
    );
  }
}
