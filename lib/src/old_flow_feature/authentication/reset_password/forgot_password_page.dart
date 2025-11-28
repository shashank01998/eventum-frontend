import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/core/extension/email_extension.dart';
import 'package:eventum_app/src/old_flow_feature/authentication/reset_password/controller/forgot_password_controller.dart';
import 'package:eventum_app/src/old_flow_feature/authentication/reset_password/reset_password_page.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class ForgotPasswordPage extends StatefulWidget {
  ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();

  final controller = Get.find<ForgotPasswordController>();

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
                          'Forgot your password?',
                          textStyle:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        gapH32,
                        AppText(
                          'Enter your email address you provided during the registration process below and we\'ll get you back on track',
                          textStyle:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                  // fontWeight: FontWeight.w600,
                                  ),
                        ),
                        gapH32,
                        AppTextFormField(
                          hintText: 'Enter here',
                          labelText: 'Email address',
                          controller: controller.emailCtr,
                          validator: (value) => validateEmail(value),
                        ),
                        gapH32,
                        Obx(
                          () => Visibility(
                            visible: !controller.isLoading.value,
                            replacement: const Center(
                              child: CommonLoader(),
                            ),
                            child: AppButton(
                              'SEND THE RESET PASSWORD INSTRUCTIONS',
                              onPressed: () => onClickSend(),
                            ),
                          ),
                        ),
                        gapH8,
                        AppTxtButton(
                          title: 'Back to Login',
                          onPressed: () {
                            if (context.canPop()) {
                              context.pop();
                            } else {
                              context.goNamed(AppRoute.auth.name);
                            }
                          },
                        ),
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

  void onClickSend() async {
    if (_formKey.currentState?.validate() ?? false) {
      bool res = await controller.sendEmail(controller.emailCtr.text.trim());
      if (res) {
      //  context.goNamed(AppRoute.resetPasswordPage.name);
      }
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
}
