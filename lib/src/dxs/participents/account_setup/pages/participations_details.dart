import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_drop_down_field.dart';
import 'package:components/common_widget/app_styled_text.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/dxs/participents/account_setup/widget/base_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ParticipantsDetails extends StatelessWidget {
  const ParticipantsDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 500,
        child: BaseContainer(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: const [
                  Expanded(child: AppText('Participation Details')),
                  AppStyledText('*required fields'),
                ],
              ),
              gapH32,
              AppTextFormField(
                hintText: 'Team',
                labelText: 'Participating as*',
                controller: TextEditingController(),
              ),
              gapH24,
              AppDropdownInput<String>(
                hintText: 'Select',
                labelText: 'How many team members?*',
                getLabel: (value) => value,
                value: null,
                options: const ['3', '4', '5'],
                onChanged: (value) {},
              ),
              gapH24,
              AppTextFormField(
                hintText: 'Enter here',
                labelText: 'What is your team name?*',
                controller: TextEditingController(),
              ),
              gapH24,
              AppDropdownInput<String>(
                hintText: 'Select',
                labelText: 'Choose a category*',
                getLabel: (value) => value,
                value: null,
                options: const ['3', '4', '5'],
                onChanged: (value) {},
              ),
              gapH24,
              Align(
                alignment: Alignment.centerRight,
                child: AppButton(
                  'Next',
                  onPressed: () {},
                ),
              )
            ],
          ).paddingAll(Sizes.p16),
        ),
      ),
    );
  }
}
