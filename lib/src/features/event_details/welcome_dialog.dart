import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_field.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:components/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WelcomeDialog extends StatelessWidget {
  const WelcomeDialog({
    super.key,
    this.onContinuePressed,
  });

  final void Function()? onContinuePressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 88,
            width: 88,
            decoration: const ShapeDecoration(
              color: Color(0xFFF5F5F5),
              shape: OvalBorder(),
            ),
            child: Center(
              child: SvgPicture.asset(
                'assets/icons/email_enter.svg',
              ),
            ),
          ),
          gapH16,
          AppText(
            'Welcome to Eventum',
            textStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          gapH24,
          AppTextField(
            hintText: 'Email address',
            controller: TextEditingController(),
          ),
          gapH16,
          Row(
            children: [
              Expanded(
                child: AppButton(
                  'Continue with email',
                  onPressed: onContinuePressed,
                ),
              ),
            ],
          ),
          gapH16,
          AppText(
            'By signing up, you agree to the Terms of Service and Data Processing Agreement.',
            textAlign: TextAlign.center,
            textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.txtSecondaryColor,
                ),
          ),
          gapH32,
          const Divider(),
          gapH32,
          RichText(
            text: const TextSpan(
              text: 'Already have an account? ',
              style: TextStyle(
                color: AppColors.txtPrimaryColor,
              ),
              children: [
                TextSpan(
                  text: 'Login',
                  style: TextStyle(
                    color: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
