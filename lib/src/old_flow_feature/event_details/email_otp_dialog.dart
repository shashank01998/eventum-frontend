import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:components/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:styled_text/tags/styled_text_tag.dart';
import 'package:styled_text/widgets/styled_text.dart';

class EmailOtpDialog extends StatelessWidget {
  const EmailOtpDialog({
    super.key,
    this.onVerifyPressed,
  });

  final void Function()? onVerifyPressed;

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
            'Check your email',
            textStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          gapH8,
          StyledText(
            text:
                'We’ve sent a 6 digit code to <bold>jondoe200@umo.com</bold> to activate your account.',
            tags: {
              'bold': StyledTextTag(
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: AppColors.txtPrimaryColor,
                ),
              ),
            },
            style: TextStyle(
              color: AppColors.txtSecondaryColor,
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
          gapH24,
          AppTextField(
            hintText: 'Enter 6 digit code',
            controller: TextEditingController(),
          ),
          gapH16,
          Row(
            children: [
              Expanded(
                child: AppTxtButton(
                  title: 'Resend code',
                  onPressed: () {},
                ),
              ),
              gapW20,
              Expanded(
                child: AppButton(
                  'Verify',
                  onPressed: onVerifyPressed,
                ),
              ),
            ],
          ),
          gapH16,
          const Divider(),
          gapH32,
          RichText(
            text: const TextSpan(
              text: 'Wrong email address? ',
              style: TextStyle(
                color: AppColors.txtPrimaryColor,
              ),
              children: [
                TextSpan(
                  text: 'Edit email',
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
