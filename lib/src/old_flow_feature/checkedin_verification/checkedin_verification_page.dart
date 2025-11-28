import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:components/theme/app_colors.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/old_flow_feature/checkedin_verification/checkedin_verification_controller.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckedinVerificationPage extends StatefulWidget {
  CheckedinVerificationPage({super.key});

  @override
  State<CheckedinVerificationPage> createState() =>
      _CheckedinVerificationPageState();
}

class _CheckedinVerificationPageState extends State<CheckedinVerificationPage> {
  final bookingIdCtr = TextEditingController();

  final lastNameCtr = TextEditingController();
  bool checkInSuccess = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Center(
        child: SizedBox(
          width: 500,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: GetBuilder<CheckedinVerificationController>(
                    builder: (controller) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(Sizes.p24),
                    child: Visibility(
                      visible: !controller.isLoading,
                      replacement: const Center(
                        child: CommonLoader(),
                      ),
                      child: Visibility(
                        visible: !checkInSuccess,
                        replacement: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.green[50],
                              radius: 40,
                              child: const Icon(
                                Icons.check,
                                color: AppColors.greenColor,
                                size: 44,
                              ),
                            ),
                            gapH32,
                            const AppText(
                              'Check-In Successful !',
                              textStyle: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 24,
                                color: AppColors.greenColor,
                              ),
                            ),
                            gapH24,
                            const AppText(
                              'Proceed to the specified desk number & collect your ID & lanyard',
                              textAlign: TextAlign.center,
                            ),
                            gapH24,
                            const AppText(
                              'Desk',
                              textStyle: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 20,
                                color: AppColors.txtPrimaryColor,
                              ),
                            ),
                            gapH4,
                            AppText(
                               (controller.particientValidateModel?.deskName ??
                                      '')
                                  .replaceAll('desk', '')
                              ,
                              textStyle: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 60,
                                color: AppColors.primaryColor,
                              ),
                            )
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            gapH20,
                            Image.asset(
                              'assets/icons/ux_logo_color.png',
                              width: 145,
                              height: 22,
                            ),
                            gapH64,
                            const AppText(
                              'Please enter the Code that was sent to your registered email address to check in.',
                              textStyle: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: AppColors.txtPrimaryColor,
                              ),
                            ),
                            gapH32,
                            AppTextFormField(
                              hintText: 'Enter here',
                              labelText: 'Enter the code',
                              maxLines: 1,
                              controller: bookingIdCtr,
                              //validator: (value) => validateEmail(value),
                            ),
                            gapH24,
                            AppButton(
                              'Check In',
                              minimumSize: const Size(500, 50),
                              onPressed: () async {
                                if (bookingIdCtr.text.trim().isNotEmpty) {
                                  await controller
                                      .validateCode(bookingIdCtr.text.trim());
                                  if (controller.particientValidateModel !=
                                          null &&
                                      controller.particientValidateModel
                                              ?.status ==
                                          200) {
                                    if (controller.particientValidateModel
                                            ?.deskName?.isNotEmpty ??
                                        false) {
                                      setState(() {
                                        checkInSuccess = true;
                                      });
                                    } else {
                                      //show error
                                    }
                                  } else {
                                    //show error
                                  }
                                }
                              },
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
              AppContainer(
                  child: InkWell(
                onTap: () {
                  //tel:
                  LaunchUrlHelper.launch('tel:+918096204373');
                },
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      'Conference Helpline',
                      textStyle: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.txtSecondaryColor,
                      ),
                    ),
                    AppText(
                      '+91 8096204373',
                      textStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.txtPrimaryColor,
                      ),
                    ),
                  ],
                ),
              ))
            ],
          ),
        ),
      ),
    );
  }
}
