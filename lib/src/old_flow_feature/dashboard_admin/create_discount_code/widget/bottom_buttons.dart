import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:flutter/material.dart';

class BottomButtonsWidget extends StatelessWidget {
  const BottomButtonsWidget({super.key, this.onCancelTap, this.onSaveTap,});
  final Function()? onCancelTap;
  final Function()? onSaveTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppTxtButton(
            title: 'Cancel',
            onPressed: onCancelTap,
          ),
        ),
        gapW24,
        Expanded(
          child: AppButton(
            'Save',
            onPressed: onSaveTap,
          ),
        )
      ],
    );
  }
}
