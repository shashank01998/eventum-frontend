import 'package:components/common_widget/app_text.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/core/navigation_controller.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/admin_dashboard_page.dart';
import 'package:eventum_app/src/shared_widget/option_tile_widget.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LeftSidebar extends StatelessWidget {
  final String profileName;
  final String profileEmail;
  final String profileImageUrl;
  final List<MenuOption> menuOptions;
  final List<MenuOption> menuOptionsAccount;
  final Function(int index) onMenuTap;
  final Function(int index) onMenuAccountTap;

  const LeftSidebar({
    super.key,
    required this.profileName,
    required this.profileEmail,
    required this.profileImageUrl,
    required this.menuOptions,
    required this.menuOptionsAccount,
    required this.onMenuTap,
    required this.onMenuAccountTap,
  });

  @override
  Widget build(BuildContext context) {
    final NavigationController navigationController = Get.find<NavigationController>();
    return Drawer(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
      width: 230,
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(Sizes.p16),
        color: Colors.white,
        child: GetBuilder<NavigationController>(builder: (controller){
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /*ListTile(
                leading: const CircleAvatar(
                  radius: 10,
                  child: Center(
                    child: Icon(Icons.person, size: 12),
                  ),
                ),
                title: AppText(
                  profileName,
                  textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.txtPrimaryColor,
                      ),
                ),
              ),*/
                /*Image.asset(
                'assets/icons/ux_logo_color.png',
                height: 14,
                width: 130,
              ),
              gapH24,*/
                Align(
                  alignment: Alignment.centerLeft,
                  child: AppText(
                    '',
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.txtSecondaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                gapH16,
                Row(
                  children: [
                    const Icon(Icons.event),
                    gapW16,
                    AppText(
                      'UXINDIA25',
                      textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.txtPrimaryColor,
                      ),
                    ),
                  ],
                ),
                gapH8,
                Padding(
                  padding: const EdgeInsets.only(left: Sizes.p24),
                  child: ListView.builder(
                    itemBuilder: (context, index) {
                      return ListTile(
                        minVerticalPadding: 0,
                        minLeadingWidth: 8,
                        visualDensity:
                        const VisualDensity(horizontal: 0, vertical: -4),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: Sizes.p8, vertical: 0),
                       // leading: menuOptions[index].leading,
                        title: menuOptions[index].title,
                        selected:
                        navigationController.selectedPage.value == index,
                        onTap: () => onMenuTap(index),
                        titleTextStyle: menuOptions[index].titleTextStyle,
                      );
                    },
                    itemCount: menuOptions.length,
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                  ),
                ),
                gapH16,
                Visibility(
                  visible: menuOptionsAccount.isNotEmpty,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: AppText(
                          'Pages',
                          textStyle:
                          Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.txtSecondaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      gapH8,
                      gapH16,
                      Row(
                        children: [
                          const Icon(Icons.keyboard_arrow_right),
                          gapW16,
                          AppText(
                            'Account',
                            textStyle:
                            Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.txtPrimaryColor,
                            ),
                          ),
                        ],
                      ),
                      gapH8,
                      Padding(
                        padding: const EdgeInsets.only(left: Sizes.p24),
                        child: ListView.builder(
                          itemBuilder: (context, index) {
                            return ListTile(
                              minVerticalPadding: 0,
                              minLeadingWidth: 8,
                              visualDensity: const VisualDensity(
                                  horizontal: 0, vertical: -4),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: Sizes.p8, vertical: 0),
                              leading: menuOptionsAccount[index].leading,
                              title: menuOptionsAccount[index].title,
                              selected: false,
                              // navigationController.selectedPage.value == index,
                              onTap: () => onMenuAccountTap(index),
                              titleTextStyle:
                              menuOptionsAccount[index].titleTextStyle,
                            );
                          },
                          itemCount: menuOptionsAccount.length,
                          shrinkWrap: true,
                          physics: const ClampingScrollPhysics(),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        })
      ),
    );
  }
}

class MenuOption {
  final Widget leading;
  final Widget title;
  final bool selected;
  final List<MenuOption>? subMenuList;
  final TextStyle? titleTextStyle;

  MenuOption({
    required this.leading,
    required this.title,
    required this.selected,
    this.titleTextStyle,
    this.subMenuList,
  });
}
