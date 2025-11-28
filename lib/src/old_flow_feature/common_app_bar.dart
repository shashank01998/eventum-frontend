import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/controller/dashboard_controller.dart';
import 'package:eventum_app/src/shared_widget/common_indicator_widget.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CommonAppBar({
    super.key,
    required this.appBar,
    required this.index,
    this.showIndicator = true,
    this.onLeadingTap,
    this.onLoginClick,
  });

  final AppBar appBar;
  final int index;
  final bool showIndicator;
  final Function()? onLeadingTap;
  final Function(bool isLogin)? onLoginClick;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DashboardController>();
    return Container(
      decoration: const BoxDecoration(
          color: Colors
              .white /*, boxShadow: [
        BoxShadow(
            color: Colors.black12,
            offset: Offset(0, -0.2),
            blurRadius: 5,
            spreadRadius: 1)
      ]*/
          ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
          child: SizedBox(
            width: 1200,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: Sizes.p12),
                  child: SizedBox(
                    width: 150,
                    child: InkWell(
                      onTap: onLeadingTap,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset('assets/icons/uxi_logo.svg'),
                          Row(
                            children: [
                              AppText(
                                'Powered by ',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: AppColors.greyColor,
                                      fontSize: 10,
                                    ),
                              ),
                              AppText(
                                'Eventum',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: AppColors.primaryColor,
                                      fontSize: 10,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Visibility(
                    visible: (showIndicator && Responsive.isDesktop(context)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CommonIndicatorWidget(
                          isActive: index == 0,
                          title: 'Ticket',
                          number: '1',
                          isDone: index > 0,
                        ),
                        gapW8,
                        const SizedBox(width: 100, child: Divider()),
                        gapW8,
                        CommonIndicatorWidget(
                          isActive: index == 1,
                          title: 'Attendee details',
                          number: '2',
                          isDone: index > 1,
                        ),
                        gapW8,
                        const SizedBox(width: 100, child: Divider()),
                        CommonIndicatorWidget(
                          isActive: index == 2,
                          title: 'Checkout',
                          number: '3',
                          isDone: index > 2,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: Align(
                      alignment: Alignment.centerRight,
                      child: Obx(
                        () => AppTxtButton(
                          title:
                              controller.isLogin.value ? 'Dashboard' : 'Login',
                          minimumSize: const Size(80, 45),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(Sizes.p8),
                              side: const BorderSide(
                                  color: AppColors.primaryColor)),
                          textStyle:
                              Theme.of(context).textTheme.labelLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.primaryColor,
                                  ),
                          icon: const Icon(
                            Icons.person_outline,
                            color: AppColors.primaryColor,
                          ),
                          isLeftIcon: true,
                          onPressed: ()=> onLoginClick != null
                              ? onLoginClick!(controller.isLogin.value)
                              : null,
                        ),
                      )),
                ),
                gapW16,
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(appBar.preferredSize.height);
}
