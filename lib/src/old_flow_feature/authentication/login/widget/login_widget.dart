import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_styled_text.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/core/extension/email_extension.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/features/create_organization/create_organization_page.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:styled_text/tags/styled_text_tag_action.dart';

class LoginWidget extends StatefulWidget {
  const LoginWidget({
    super.key,
    this.showLoading = false,
    required this.onLogin,
    required this.onForgotPassword,
  });

  final Function(String email, String password) onLogin;
  final Function() onForgotPassword;
  final bool showLoading;

  @override
  State<LoginWidget> createState() => _LoginWidgetState();
}

class _LoginWidgetState extends State<LoginWidget> {
  final _formKey = GlobalKey<FormState>();

  final emailCtr = TextEditingController();
  final passwordCtr = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      padding: const EdgeInsets.all(8.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            gapH64,
            Align(
              alignment: Alignment.center,
              child: AppText(
                'Welcome to Eventum',
                textStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
            gapH12,
            Align(
              alignment: Alignment.center,
              child: AppText(
                'Create a new account or login to existing account',
                textStyle: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(color: AppColors.txtSecondaryColor),
              ),
            ),
            gapH32,
            AppTextFormField(
              hintText: '',
              labelText: 'Email address',
              maxLines: 1,
              controller: emailCtr,
              validator: (value) => validateEmail(value),
            ),
            gapH24,
            AppTextFormField(
              hintText: '',
              labelText: 'Password',
              obscureText: true,
              maxLines: 1,
              controller: passwordCtr,
              validator: (value) => validatePassword(value),
            ),
            gapH24,
            Visibility(
              visible: !widget.showLoading,
              replacement: const Center(
                child: CommonLoader(),
              ),
              child: AppButton(
                'LOG IN',
                onPressed: () => onLoginClick(),
                minimumSize: const Size(400, 50),
              ),
            ),
            gapH24,
            Divider(height: 1),
            gapH8,
            AppTxtButton(
              title: 'I forgot my password',
              onPressed: () => widget.onForgotPassword(),
            ),
            gapH8,
            AppStyledText(
              'Don\'t have an account? <link>Sign up</link>',
              textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.txtPrimaryColor,
                  ),
              tags: {
                'link': StyledTextActionTag(
                  (String? text, Map<String?, String?> attrs) {
                    context.goNamed(AppRoute.signupPage.name);
                  },
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppColors.primaryColor,
                      ),
                ),
              },
            ),
          ],
        ),
      ),
    );
  }

  void onLoginClick() {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onLogin(emailCtr.text.trim(), passwordCtr.text.tr);
    }
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter email.';
    } else if (!value.isValidEmail()) {
      return 'Enter valid email.';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter password.';
    }
    /*else if (!value.isValidEmail()) {
      return 'Enter valid email.';
    }*/
    return null;
  }
}
