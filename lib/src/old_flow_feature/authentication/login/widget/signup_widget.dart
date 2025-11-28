import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_styled_text.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/core/extension/email_extension.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/src/utils/password_validator.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:styled_text/tags/styled_text_tag_action.dart';

class SignupWidget extends StatefulWidget {
  const SignupWidget({
    super.key,
    required this.onSignup,
    this.showLoading = false,
  });

  final Function(
          String firstName, String lastName, String email, String password)
      onSignup;
  final bool showLoading;

  @override
  State<SignupWidget> createState() => _SignupWidgetState();
}

class _SignupWidgetState extends State<SignupWidget> {
  final _formKey = GlobalKey<FormState>();

  final firstNameCtr = TextEditingController();

  final lastNameCtr = TextEditingController();

  final emailCtr = TextEditingController();

  final passwordCtr = TextEditingController();
  final confirmPasswordCtr = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 400,
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              gapH32,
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
              gapH24,
              AppTextFormField(
                hintText: 'your@email.com',
                labelText: 'Email address',
                maxLines: 1,
                controller: emailCtr,
                validator: (value) => validateEmail(value),
              ),
              gapH24,
              AppTextFormField(
                hintText: 'Enter here',
                labelText: 'First name',
                maxLines: 1,
                controller: firstNameCtr,
                validator: (value) => validateName(value),
              ),
              gapH24,
              AppTextFormField(
                hintText: 'Enter here',
                labelText: 'Last name',
                maxLines: 1,
                controller: lastNameCtr,
                validator: (value) => validateName(value),
              ),
              gapH24,
              AppTextFormField(
                hintText: 'Enter here',
                labelText: 'Password',
                obscureText: true,
                maxLines: 1,
                controller: passwordCtr,
                validator: (value) => PasswordValidator.validate(value ?? ''),
              ),
              gapH24,
              AppTextFormField(
                hintText: 'Enter here',
                labelText: 'Confirm password',
                obscureText: true,
                maxLines: 1,
                controller: confirmPasswordCtr,
                validator: (value) =>
                    confirmPassword(value ?? '', passwordCtr.text.trim()),
              ),
              gapH24,
              Visibility(
                visible: !widget.showLoading,
                replacement: const Center(
                  child: CommonLoader(),
                ),
                child: AppButton(
                  'Sign up',
                  onPressed: () => onCreateAccountClick(),
                  minimumSize: const Size(250, 50),
                ),
              ),
              gapH24,
              AppStyledText(
                'By creating an account you agree to <link href="${Config.privacyUrl}">Customer Privacy Policy</link> and <link href="${Config.termsUrl}">Fair User Policy</link>',
                tags: {
                  'link': StyledTextActionTag(
                    (String? text, Map<String?, String?> attrs) {
                      final String? link = attrs['href'];
                      LaunchUrlHelper.launch(link ?? '');
                    },
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          decoration: TextDecoration.underline,
                          color: AppColors.primaryColor,
                        ),
                  ),
                },
              ),
              gapH24,
              Divider(height: 1),
              gapH24,
              AppStyledText(
                'Already have an account? <link>Login</link>',
                textStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppColors.txtPrimaryColor,
                    ),
                tags: {
                  'link': StyledTextActionTag(
                    (String? text, Map<String?, String?> attrs) {
                      context.goNamed(AppRoute.auth.name);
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
      ),
    );
  }

  void onCreateAccountClick() {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onSignup(firstNameCtr.text.trim(), lastNameCtr.text.trim(),
          emailCtr.text.trim(), passwordCtr.text.trim());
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

  String? confirmPassword(String password, String confirmPaa) {
    if (password != confirmPaa) {
      return 'Password not match';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters long';
    }
    RegExp regex =
        RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$');
    if (!regex.hasMatch(value)) {
      return 'Password must be at least 8 characters long,\ninclude at least one letter, one number,\nand one special character';
    }
    return null;
  }

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter name.';
    } else if (value.length < 3) {
      return 'Invalid name.';
    }
    return null;
  }
}
