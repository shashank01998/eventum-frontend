import 'package:components/common_widget/app_text.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:components/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BaseContainer extends StatelessWidget {
  const BaseContainer({
    super.key,
    required this.child,
    this.width = 500,
  });

  final Widget child;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 500,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(Sizes.p8),
                  bottomLeft: Radius.circular(Sizes.p8),
                ),
                color: Color(0xFFECFAFB)),
            child: Center(
              child: AppText(
                '1',
                textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: const Color(0xFF1964FF),
                    ),
              ),
            ),
          ).paddingOnly(top: Sizes.p16),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.borderColor),
                borderRadius: BorderRadius.circular(Sizes.p12),
                color: Colors.white,
              ),
              clipBehavior: Clip.antiAlias,
              child: child.paddingAll(1),
            ),
          ),
        ],
      ),
    );
  }
}
