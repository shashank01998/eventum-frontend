import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_chcekbox.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_icon_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class CreateOrganizationPage extends StatelessWidget {
  const CreateOrganizationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: SizedBox(
              width: 650,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    gapH48,
                    Align(
                      alignment: Alignment.center,
                      child: AppText(
                        'Create a new organization',
                        textStyle:
                            Theme.of(context).textTheme.titleLarge?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: AppText(
                        'Lorem ipsum dolor sit amet consectetur. Quam in posuere etiam sit ac.',
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                ),
                      ),
                    ),
                    gapH48,
                    AppText(
                      'ORGANIZATION DETAILS',
                      textStyle:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.txtPrimaryColor,
                                fontWeight: FontWeight.w700,
                              ),
                    ),
                    gapH24,
                    AppTextFormField(
                      hintText: 'Enter here',
                      labelText: 'Organization name',
                      controller: TextEditingController(),
                    ),
                    gapH24,
                    AppTextFormField(
                      hintText: 'Enter here',
                      labelText: 'Organization email',
                      controller: TextEditingController(),
                    ),
                    gapH24,
                    AppTextFormField(
                      hintText: 'Enter here',
                      labelText: 'Organization address',
                      controller: TextEditingController(),
                    ),
                    gapH24,
                    AppTextFormField(
                      hintText: 'Add link',
                      labelText: 'Website',
                      controller: TextEditingController(),
                    ),
                    gapH24,
                    AppText(
                      'LOGO',
                      textStyle:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.txtPrimaryColor,
                                fontWeight: FontWeight.w700,
                              ),
                    ),
                    gapH24,
                    AppContainer(
                      bgColor: AppColors.grey50Color,
                      padding: const EdgeInsets.symmetric(
                          horizontal: Sizes.p12, vertical: Sizes.p24),
                      child: Row(
                        children: [
                          const AppContainer(
                            padding: EdgeInsets.all(Sizes.p12),
                            showShadow: false,
                            child: Icon(
                              Icons.image_outlined,
                            ),
                          ),
                          gapW12,
                          Expanded(
                            child: AppText(
                              'Upload a logo. Recommended size is 256x256px, JPG, PNG, max 3MB.',
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.txtSecondaryColor),
                            ),
                          ),
                          gapW12,
                          SizedBox(
                            width: 80,
                            height: 30,
                            child: AppButton(
                              'Save',
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(color: Colors.white),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                                side: const BorderSide(
                                    color: AppColors.primaryColor),
                              ),
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ),
                    gapH24,
                    const Divider(),
                    AppText(
                      'LEGAL ENTITY DETAILS',
                      textStyle:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.txtPrimaryColor,
                                fontWeight: FontWeight.w700,
                              ),
                    ),
                    gapH24,
                    const AppCheckBox(
                        title:
                            'Use the same organization details as Legal Entity',
                        value: false),
                    gapH24,
                    AppTextFormField(
                      hintText: 'Enter here',
                      labelText: 'Organization name',
                      controller: TextEditingController(),
                    ),
                    gapH24,
                    AppTextFormField(
                      hintText: 'Enter here',
                      labelText: 'Organization email',
                      controller: TextEditingController(),
                    ),
                    gapH24,
                    AppTextFormField(
                      hintText: 'Enter here',
                      labelText: 'Organization address',
                      controller: TextEditingController(),
                    ),
                    gapH24,
                    AppTextFormField(
                      hintText: 'Add link',
                      labelText: 'Website',
                      controller: TextEditingController(),
                    ),
                    gapH24,
                    Row(
                      children: [
                        Expanded(
                          child: AppTextFormField(
                            hintText: '000-000-0000',
                            labelText: 'Phone number',
                            controller: TextEditingController(),
                          ),
                        ),
                        gapW16,
                        Expanded(
                          child: AppTextFormField(
                            hintText: 'Enter here',
                            labelText: 'GST Number',
                            controller: TextEditingController(),
                          ),
                        ),
                      ],
                    ),
                    gapH24,
                    const Divider(),
                    gapH24,
                    AppText(
                      'ADD AND CHOOSE BANK ACCOUNT',
                      textStyle:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.txtPrimaryColor,
                                fontWeight: FontWeight.w700,
                              ),
                    ),
                    gapH12,
                    const AppText(
                        'Add and manage payment methods to receive payment from your events.'),
                    gapH24,
                    BankItem(),
                    const Divider(),
                    BankItem(),
                    const Divider(),
                    gapH24,
                    AppTxtButton(
                      title: 'Add new account',
                      icon: const Icon(
                        Icons.add,
                        color: AppColors.primaryColor,
                      ),
                      isLeftIcon: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: const BorderSide(color: AppColors.primaryColor),
                      ),
                      onPressed: () {
                        showAddBankDialog(context);
                      },
                    ),
                    gapH24,
                    AppText(
                      'SELECT PAYMENT GATEWAY',
                      textStyle:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.txtPrimaryColor,
                                fontWeight: FontWeight.w700,
                              ),
                    ),
                    gapH24,
                    const PaymentCardItemWidget(
                      title: 'Payment using Razorpay Gateway',
                      image: 'assets/icons/razorpay_icon.svg',
                    ),
                    gapH24,
                    const PaymentCardItemWidget(
                      title: 'Payment using Stripe Gateway',
                      image: 'assets/icons/stripe.svg',
                    ),
                    gapH24,
                    const Divider(
                      height: 1,
                    ),
                    gapH24,
                    AppText(
                      'ADD CO-ORDINATOR DETAILS',
                      textStyle:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.txtPrimaryColor,
                                fontWeight: FontWeight.w700,
                              ),
                    ),
                    gapH24,
                    Row(
                      children: [
                        Expanded(
                          child: AppTextFormField(
                            hintText: 'Enter here',
                            labelText: 'Name',
                            controller: TextEditingController(),
                          ),
                        ),
                        gapW16,
                        Expanded(
                          child: AppTextFormField(
                            hintText: 'Enter here',
                            labelText: 'Name',
                            controller: TextEditingController(),
                          ),
                        ),
                      ],
                    ),
                    gapH24,
                    Row(
                      children: [
                        Expanded(
                          child: AppTextFormField(
                            hintText: 'Enter here',
                            labelText: 'Phone number',
                            controller: TextEditingController(),
                          ),
                        ),
                        gapW16,
                        Expanded(
                          child: AppTextFormField(
                            hintText: 'Enter here',
                            labelText: 'Email address',
                            controller: TextEditingController(),
                          ),
                        ),
                      ],
                    ),
                    gapH24,
                    AppTxtButton(
                      title: 'Add new co-ordinator',
                      icon: const Icon(
                        Icons.add,
                        color: AppColors.primaryColor,
                      ),
                      isLeftIcon: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: const BorderSide(color: AppColors.primaryColor),
                      ),
                      onPressed: () {
                        showAddBankDialog(context);
                      },
                    ),
                    gapH64,
                  ],
                ),
              ),
            ),
          ),
          Container(
            child: Column(
              children: [
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AppTxtButton(
                      title: 'Back',
                      onPressed: () {
                        context.pop();
                      },
                    ),
                    gapW16,
                    AppButton(
                      'Save',
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: const BorderSide(color: AppColors.primaryColor),
                      ),
                      onPressed: () {
                        context.goNamed(AppRoute.profileFormSetupPage.name);
                      },
                    ),
                    gapW64,
                    AppButton(
                      'Create Event',
                      onPressed: () {
                        context.goNamed(AppRoute.eventCreatePage.name);
                      },
                    ),
                    gapW64,
                  ],
                ),
                const Divider(),
                gapH4,
              ],
            ),
          ),
        ],
      ),
    );
  }

  showAddBankDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            contentPadding: EdgeInsets.zero,
            content: AddBankPage(),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Sizes.p8)),
          );
        });
  }
}

class PaymentCardItemWidget extends StatelessWidget {
  final String title;
  final String image;

  const PaymentCardItemWidget(
      {super.key, required this.title, required this.image});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(Sizes.p4)),
      child: Padding(
        padding: const EdgeInsets.all(Sizes.p16),
        child: Row(
          children: [
            Checkbox(
              value: false,
              onChanged: (value) {},
            ),
            gapW16,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    title,
                    textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppColors.txtPrimaryColor,
                        ),
                  ),
                  gapH8,
                  AppText(
                    'Netbanking, Credit Card & Debit Cards, UPI etc.',
                    textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.txtPrimaryColor,
                        ),
                  )
                ],
              ),
            ),
            SvgPicture.asset(image)
          ],
        ),
      ),
    );
  }
}

class AddBankPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 450,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Sizes.p8),
            child: Row(
              children: [
                Expanded(
                    child: AppText(
                  'ADD BANK ACCOUNT',
                  textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.txtPrimaryColor,
                        fontWeight: FontWeight.w700,
                      ),
                )),
                AppIconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    context.pop();
                  },
                )
              ],
            ),
          ),
          const Divider(height: 1),
          gapH24,
          Padding(
            padding: const EdgeInsets.all(Sizes.p16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTextFormField(
                  hintText: 'Enter here',
                  controller:
                      TextEditingController(text: 'UMO Design Foundation'),
                  labelText: 'Name on bank account',
                ),
                gapH24,
                AppTextFormField(
                  hintText: 'Enter here',
                  controller: TextEditingController(),
                  labelText: 'Bank Name',
                ),
                gapH24,
                AppTextFormField(
                  hintText: 'Enter here',
                  controller: TextEditingController(),
                  labelText: 'Account number',
                ),
                gapH24,
                AppTextFormField(
                  hintText: 'Enter here',
                  controller: TextEditingController(),
                  labelText: 'Re-type account number again',
                ),
                gapH24,
                AppTextFormField(
                  hintText: 'Enter here',
                  controller: TextEditingController(),
                  labelText: 'IFSC code',
                ),
                gapH24,
                AppTextFormField(
                  hintText: 'Enter here',
                  controller: TextEditingController(),
                  labelText: 'SWIFT BIC',
                ),
                gapH24,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AppTxtButton(
                      title: 'Cancel',
                      onPressed: () {
                        context.pop();
                      },
                    ),
                    gapW16,
                    AppButton(
                      'Save',
                      onPressed: () {
                        context.pop();
                      },
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class BankItem extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Theme(
          data: ThemeData.light(useMaterial3: false),
          child: Switch(
            value: false,
            onChanged: (value) {},
          ),
        ),
        gapW8,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                'Bank Transfer',
                textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.txtPrimaryColor,
                    ),
              ),
              AppText(
                'STATE BANK OF INDIA - **92 (INR)',
                textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.txtSecondaryColor,
                    ),
              )
            ],
          ),
        ),
        PopupMenuButton(
          itemBuilder: (context) {
            return [
              PopupMenuItem(
                child: Row(
                  children: [
                    const Icon(
                      Icons.edit,
                      color: AppColors.txtPrimaryColor,
                    ),
                    gapW16,
                    AppText(
                      'Edit',
                      textStyle:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.txtPrimaryColor,
                              ),
                    ),
                  ],
                ),
              ),
              const PopupMenuItem(
                child: Divider(
                  height: 1,
                ),
                height: 1,
              ),
              PopupMenuItem(
                child: Row(
                  children: [
                    const Icon(
                      Icons.delete,
                      color: AppColors.errorColor,
                    ),
                    gapW16,
                    AppText(
                      'Delete',
                      textStyle:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.errorColor,
                              ),
                    ),
                  ],
                ),
              )
            ];
          },
          surfaceTintColor: Colors.white,
          color: Colors.white,
          offset: const Offset(10, 20),
          elevation: 20,
          child: const Icon(
            Icons.more_vert,
            size: 20,
            color: AppColors.activeColor,
          ),
        ),
      ],
    );
  }
}
