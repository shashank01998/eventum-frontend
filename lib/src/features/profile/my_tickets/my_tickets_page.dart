import 'package:components/common_widget/app_list_tile.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/logo_app_bar.dart';
import 'package:components/common_widget/secondary_app_bar.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class MyTicketsPage extends StatelessWidget {
  const MyTicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDesktop = Responsive.isDesktop(context);
    return Scaffold(
      appBar: isDesktop
          ? null
          : AppBar(
              title: LogoAppBar(),
            ),
      backgroundColor: AppColors.bgGreyColor,
      body: Column(
        children: [
          Visibility(
              visible: !isDesktop,
              child: SecondaryAppBarWidget(title: 'My Tickets')),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.all(Sizes.p16),
              itemBuilder: (context, index) {
                return Card(
                  child: AppListTile(
                    leading: Container(
                      width: 56,
                      height: 56,
                      clipBehavior: Clip.antiAlias,
                      decoration: ShapeDecoration(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(Sizes.p8),
                        ),
                      ),
                      child: Image.asset(
                        'assets/dummy/event_img.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: AppText(
                      'Standard Pass',
                      textStyle:
                          Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppColors.txtPrimaryColor,
                              ),
                      maxLine: 1,
                    ),
                    subtitle: AppText(
                      'Super Early Bird',
                      textStyle:
                          Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.txtSecondaryColor,
                              ),
                      maxLine: 1,
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: AppColors.greyIconColor,
                    ),
                  ),
                );
              },
              separatorBuilder: (_, __) => gapH8,
              itemCount: 3,
            ),
          )
        ],
      ),
    );
  }
}
