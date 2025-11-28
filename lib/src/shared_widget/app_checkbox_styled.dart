import 'package:components/common_widget/app_text.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:components/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:styled_text/styled_text.dart';

class AppCheckBoxStyled extends StatelessWidget {
  const AppCheckBoxStyled({
    super.key,
    required this.title,
    required this.value,
    this.onChanged,
    this.tags,
  });

  final String title;
  final bool value;
  final Function(bool?)? onChanged;
  final Map<String, StyledTextTagBase>? tags;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(value: value, onChanged: onChanged),
        gapW8,
        Expanded(
          child: StyledText(
            text: title,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColors.txtSecondaryColor),
            tags: tags,
          ),
        ),
      ],
    );
  }
}
