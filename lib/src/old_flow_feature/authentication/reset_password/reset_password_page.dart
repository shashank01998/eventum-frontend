import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/old_flow_feature/authentication/reset_password/controller/forgot_password_controller.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/src/utils/password_validator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key, required this.token});

  final String token;

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();

  final controller = Get.find<ForgotPasswordController>();

  final passCtr = TextEditingController();

  final confirmPassCtr = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Center(
          child: SizedBox(
            width: 600,
            child: Column(
              children: [
                gapH64,
                AppContainer(
                  width: 600,
                  padding: const EdgeInsets.all(Sizes.p32),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          'Reset your password',
                          textStyle:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        gapH32,
                        AppTextFormField(
                          hintText: 'Enter here',
                          labelText: 'New Password',
                          obscureText: true,
                          maxLines: 1,
                          controller: passCtr,
                          validator: (value) =>
                              PasswordValidator.validate(value ?? ''),
                        ),
                        gapH24,
                        AppTextFormField(
                          hintText: 'Enter here',
                          labelText: 'Confirm New Password',
                          obscureText: true,
                          controller: confirmPassCtr,
                          maxLines: 1,
                          validator: (value) => validateConfirmPassword(
                              value, passCtr.text.trim()),
                        ),
                        gapH32,
                        Align(
                          alignment: Alignment.center,
                          child: Obx(
                            () => Visibility(
                              visible: !controller.isLoading.value,
                              replacement: const Center(
                                child: CommonLoader(),
                              ),
                              child: AppButton(
                                'SUBMIT',
                                minimumSize: const Size(300, 50),
                                onPressed: () => onClickSubmit(),
                              ),
                            ),
                          ),
                        ),
                        gapH8,
                        gapH32,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required.';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters long.';
    }
    RegExp regex =
        RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$');
    if (!regex.hasMatch(value)) {
      return 'Password must be at least 8 characters long,\ninclude at least one letter, one number,\nand one special character';
    }
    return null;
  }

  String? validateConfirmPassword(String? value, String pass) {
    if (value == null || value.isEmpty) {
      return 'Please enter confirm password.';
    } else if (value != pass) {
      return 'Confirm password not match.';
    }
    return null;
  }

  void onClickSubmit() async {
    if (_formKey.currentState?.validate() ?? false) {
      bool result =
          await controller.resetPassword(passCtr.text.trim(), widget.token);
      if (result) {
        context.goNamed(AppRoute.auth.name);
      }
    } else {}
  }
}
