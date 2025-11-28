import 'package:components/common_widget/app_list_tile.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/common_widget/logo_app_bar.dart';
import 'package:components/common_widget/secondary_app_bar.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const LogoAppBar(),
      ),
      backgroundColor: AppColors.bgGreyColor,
      body: Column(
        children: [
          const SecondaryAppBarWidget(title: 'Settings'),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(Sizes.p16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Sizes.p12),
                    child: AppText(
                      'LOGIN INFORMATION',
                      textStyle:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.txtSecondaryColor,
                              ),
                    ),
                  ),
                  gapH8,
                  Card(
                    child: AppListTile(
                      leading: const Icon(
                        Icons.email_outlined,
                        color: AppColors.greyIconColor,
                      ),
                      title: const AppText('Email address'),
                      subtitle: const AppText('jamesdoe200@gmail.com'),
                      trailing: AppTxtButton(
                        title: 'Edit',
                        onPressed: () {},
                      ),
                    ),
                  ),
                  gapH8,
                  Card(
                    child: AppListTile(
                      leading: const Icon(
                        Icons.email_outlined,
                        color: AppColors.greyIconColor,
                      ),
                      title: const AppText('Email address'),
                      subtitle: const AppText('jamesdoe200@gmail.com'),
                      trailing: AppTxtButton(
                        title: 'Edit',
                        onPressed: () {},
                      ),
                    ),
                  ),
                  gapH16,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Sizes.p12),
                    child: AppText(
                      'GSTIN DETAILS',
                      textStyle:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.txtSecondaryColor,
                              ),
                    ),
                  ),
                  gapH8,
                  Card(
                    child: AppListTile(
                      leading: const Icon(
                        Icons.email_outlined,
                        color: AppColors.greyIconColor,
                      ),
                      title: const AppText('GSTIN'),
                      subtitle: const AppText('Not provided'),
                      trailing: AppTxtButton(
                        title: 'Add',
                        onPressed: () {},
                      ),
                    ),
                  ),
                  gapH16,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Sizes.p12),
                    child: AppText(
                      'ACCOUNT SETTING',
                      textStyle:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.txtSecondaryColor,
                              ),
                    ),
                  ),
                  gapH8,
                  Card(
                    child: AppListTile(
                      leading: const Icon(
                        Icons.delete_outline,
                        color: AppColors.greyIconColor,
                      ),
                      title: const AppText('Delete account'),
                      trailing: AppTxtButton(
                        title: 'Delete',
                        onPressed: () {},
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
