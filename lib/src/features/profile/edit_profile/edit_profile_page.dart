import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_list_tile.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: AppText(
          'Profile',
          textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: Sizes.p16,
          ),
          onPressed: () {},
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppContainer(
              padding: EdgeInsets.all(Sizes.p16),
              bgColor: Colors.white,
              child: AppListTile(
                leading: const CircleAvatar(
                  radius: Sizes.p16,
                  child: Icon(
                    Icons.person,
                    color: Colors.white,
                  ),
                ),
                title: AppText(
                  'Profile Picture',
                  textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.txtPrimaryColor,
                      ),
                ),
                subtitle: AppText(
                  'JPEG, PNG and less than 10 MB',
                  textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.txtPrimaryColor,
                        fontWeight: FontWeight.w400,
                      ),
                ),
                trailing: const Icon(
                  Icons.edit_outlined,
                  color: AppColors.activeColor,
                ),
              ),
            ),
            gapH16,
            Padding(
              padding: EdgeInsets.all(
                Sizes.p12,
              ),
              child: AppText('ABOUT'),
            ),
            Padding(
              padding: const EdgeInsets.all(Sizes.p16),
              child: AppContainer(
                padding: const EdgeInsets.all(0),
                child: Column(
                  children: [
                    AppListTile(
                      title: AppText('Full name'),
                      subtitle: AppText('John Doe'),
                      trailing: Icon(Icons.navigate_next),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
