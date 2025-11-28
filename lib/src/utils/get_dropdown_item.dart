import 'package:components/common_widget/app_text.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

extension DropDownExtension on List<int> {
  List<DropdownMenuItem<int>> getDropDownItem(BuildContext context) {
    return List.generate(
      length,
      (index) => DropdownMenuItem(
        value: this[index],
        child: AppText(
          '${this[index]}',
          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.txtPrimaryColor,
                fontWeight: FontWeight.w400,
              ),
        ),
      ),
    ).toList();
  }
}
