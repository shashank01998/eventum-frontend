import 'package:components/common_widget/app_bar_title_text.dart';
import 'package:components/common_widget/app_list_tile.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/logo_app_bar.dart';
import 'package:components/common_widget/secondary_app_bar.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/features/event_details/event_details_page.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class MyEventPage extends StatelessWidget {
  const MyEventPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDesktop = Responsive.isDesktop(context);
    if (isDesktop) {
      return body(context);
    }
    return Scaffold(
      appBar: AppBar(
        title: const LogoAppBar(),
      ),
      backgroundColor: AppColors.bgGreyColor,
      body: Column(
        children: [
          const SecondaryAppBarWidget(
            title: 'My Events',
          ),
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
                      'UXINDIA 2025: International Conference on User Experience Design',
                      textStyle:
                          Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppColors.txtPrimaryColor,
                              ),
                      maxLine: 1,
                    ),
                    subtitle: AppText(
                      '12th to 15th SEP | Hitex Exhibition Center, Hyderabad',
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
              separatorBuilder: (_, __) => gapH16,
              itemCount: 3,
              shrinkWrap: true,
              physics: ClampingScrollPhysics(),
            ),
          )
        ],
      ),
    );
  }

  Widget body(BuildContext context) {
    bool isDesktop = Responsive.isDesktop(context);
    return Column(
      children: [
        Visibility(
          visible: !isDesktop,
          child: const SecondaryAppBarWidget(
            title: 'My Events',
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.all(Sizes.p16),
            itemBuilder: (context, index) {
              return Card(
                child: InkWell(
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => EventDetailsPage())),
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
                      'UXINDIA 2025: International Conference on User Experience Design',
                      textStyle:
                          Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppColors.txtPrimaryColor,
                              ),
                      maxLine: 1,
                    ),
                    subtitle: AppText(
                      '12th to 15th SEP | Hitex Exhibition Center, Hyderabad',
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
                ),
              );
            },
            separatorBuilder: (_, __) => gapH16,
            itemCount: 3,
            shrinkWrap: true,
            physics: ClampingScrollPhysics(),
          ),
        )
      ],
    );
  }
}
