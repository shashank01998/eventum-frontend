import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_list_tile.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/common_widget/logo_app_bar.dart';
import 'package:components/common_widget/profile_header.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/features/profile/edit_profile/edit_profile_page.dart';
import 'package:eventum_app/src/features/profile/my_event/my_event_page.dart';
import 'package:eventum_app/src/features/profile/my_tickets/my_tickets_page.dart';
import 'package:eventum_app/src/features/profile/setting/setting_page.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final List<ProfileItem> list = [
    ProfileItem(
        'My Events',
        const Icon(
          Icons.event_available_outlined,
          color: AppColors.greyIconColor,
        )),
    ProfileItem(
        'Settings',
        const Icon(
          Icons.settings_outlined,
          color: AppColors.greyIconColor,
        )),
    ProfileItem(
        'Support',
        const Icon(
          Icons.support_agent_outlined,
          color: AppColors.greyIconColor,
        )),
  ];
  ProfileItem signOut = ProfileItem(
    'Sign out',
    const Icon(
      Icons.logout,
      color: AppColors.errorColor,
    ),
  );
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    bool isDesktop = Responsive.isDesktop(context);
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      appBar: AppBar(
        title: const LogoAppBar(),
      ),
      body: isDesktop
          ? Center(
              child: SizedBox(
                width: 1200,
                child: Row(
                  children: [
                    SizedBox(
                      width: 300,
                      child: Column(
                        children: [
                          const ProfileHeaderWidget(),
                          ListView.separated(
                            padding: const EdgeInsets.all(Sizes.p16),
                            shrinkWrap: true,
                            physics: const ClampingScrollPhysics(),
                            itemBuilder: (context, index) {
                              return listItem(context, list[index], index);
                            },
                            separatorBuilder: (_, __) => gapH8,
                            itemCount: list.length,
                          )
                        ],
                      ),
                    ),
                    gapW16,
                    Expanded(
                      child: selectedIndex == 0
                          ? ProfilePageWidget()
                          : selectedIndex == 1
                              ? const MyEventPage()
                              : selectedIndex == 2
                                  ? const MyTicketsPage()
                                  : selectedIndex == 3
                                      ? const SettingPage()
                                      : Container(),
                    ),
                  ],
                ),
              ),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  profileItem(context),
                  Padding(
                    padding: const EdgeInsets.all(Sizes.p16),
                    child: AppContainer(
                      padding: const EdgeInsets.all(0),
                      child: ListView.separated(
                        shrinkWrap: true,
                        physics: const ClampingScrollPhysics(),
                        itemBuilder: (context, index) {
                          return listItem(context, list[index], index);
                        },
                        separatorBuilder: (_, __) => const Divider(
                          height: 1,
                          color: AppColors.greyColor,
                        ),
                        itemCount: list.length,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(Sizes.p16),
                    child: AppListTile(
                      title: AppText(
                        signOut.title,
                        textStyle:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                ),
                      ),
                      trailing: signOut.icon,
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget profileItem(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Sizes.p16),
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const EditProfilePage(),
          ),
        ),
        child: AppContainer(
          bgColor: const Color(0xFFECE4F3),
          padding: EdgeInsets.zero,
          child: AppListTile(
            contentPadding: const EdgeInsets.all(Sizes.p16),
            leading: const CircleAvatar(
              backgroundColor: Color(0xFF00BFA5),
              child: Icon(
                Icons.person,
                color: Colors.white,
              ),
              radius: 24,
            ),
            title: AppText(
              'John Doe',
              textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.txtPrimaryColor,
                  ),
            ),
            trailing: const Icon(
              Icons.chevron_right,
              color: AppColors.greyIconColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget listItem(BuildContext context, ProfileItem item, int index) {
    bool isDesktop = Responsive.isDesktop(context);
    return InkWell(
      onTap: () {
        if (isDesktop) {
          setState(() {
            selectedIndex = index;
          });
          return;
        }
        switch (index) {
          case 1:
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const MyEventPage(),
              ),
            );
            break;
          case 2:
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const MyTicketsPage(),
              ),
            );
            break;
          case 3:
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SettingPage(),
              ),
            );
            break;
          case 4:
            break;
          case 5:
            break;
        }
      },
      child: AppListTile(
        leading: item.icon,
        title: AppText(
          item.title,
          textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: AppColors.greyIconColor,
        ),
      ),
    );
  }
}

class ProfileItem {
  final String title;
  final Icon icon;

  ProfileItem(this.title, this.icon);
}

class ProfilePageWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        gapH24,
        AppContainer(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: AppText(
                      'Personal information',
                      textStyle:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: AppColors.txtPrimaryColor,
                              ),
                    ),
                  ),
                  AppTxtButton(
                    title: 'Edit profile',
                    onPressed: () {},
                  ),
                ],
              ),
              gapH24,
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      hintText: 'First Name',
                      labelText: 'First Name',
                      controller: TextEditingController(),
                    ),
                  ),
                  gapW24,
                  Expanded(
                    child: AppTextField(
                      hintText: 'Last Name',
                      labelText: 'Last Name',
                      controller: TextEditingController(),
                    ),
                  ),
                ],
              ),
              gapH24,
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      hintText: 'Birthday',
                      labelText: 'Birthday',
                      controller: TextEditingController(),
                    ),
                  ),
                  gapW24,
                  Expanded(
                    child: AppTextField(
                      hintText: 'Gender',
                      labelText: 'Gender',
                      controller: TextEditingController(),
                    ),
                  ),
                ],
              ),
              gapH24,
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      hintText: 'Phone number',
                      labelText: 'Phone number',
                      controller: TextEditingController(),
                    ),
                  ),
                  gapW24,
                  const Expanded(
                    child: SizedBox.shrink(),
                  ),
                ],
              ),
              gapH24,
              AppTextField(
                hintText: 'Street address etc...',
                labelText: 'Address',
                controller: TextEditingController(),
              )
            ],
          ),
        ),
        gapH24,
        AppContainer(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: AppText(
                      'Professional information',
                      textStyle:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: AppColors.txtPrimaryColor,
                              ),
                    ),
                  ),
                ],
              ),
              gapH24,
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      hintText: 'Industry',
                      labelText: 'Industry',
                      controller: TextEditingController(),
                    ),
                  ),
                  gapW24,
                  Expanded(
                    child: AppTextField(
                      hintText: 'Organisation',
                      labelText: 'Organisation',
                      controller: TextEditingController(),
                    ),
                  ),
                ],
              ),
              gapH24,
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      hintText: 'Years of experience',
                      labelText: 'Years of experience',
                      controller: TextEditingController(),
                    ),
                  ),
                  gapW24,
                  Expanded(
                    child: AppTextField(
                      hintText: 'Designation',
                      labelText: 'Designation',
                      controller: TextEditingController(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
