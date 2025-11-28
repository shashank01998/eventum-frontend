import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ShareWidget extends StatelessWidget {
  const ShareWidget({
    super.key,
    required this.assetName, this.onTap,
  });

  final String assetName;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 64,
        width: 64,
        decoration: BoxDecoration(
          color: AppColors.grey50Color,
          borderRadius: BorderRadius.circular(Sizes.p8),
        ),
        child: Center(
          child: SizedBox(
            child: SvgPicture.asset(
              assetName,
              width: 24,
              height: 24,
            ),
          ),
        ),
      ),
    );
  }
}
