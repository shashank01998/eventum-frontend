import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class LeftSidebar extends StatelessWidget {
  final String profileName;
  final String profileEmail;
  final String profileImageUrl;
  final List<MenuOption> menuOptions;
  final Function(int index) onMenuTap;

  const LeftSidebar({
    super.key,
    required this.profileName,
    required this.profileEmail,
    required this.profileImageUrl,
    required this.menuOptions,
    required this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        width: 250,
        padding: const EdgeInsets.all(Sizes.p16),
        color: AppColors.grey50Color,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 50,
                child: Center(
                  child: Icon(Icons.person),
                ),
              ),
              gapH16,
              Text(
                profileName,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              gapH8,
              Text(
                profileEmail,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                    ),
              ),
              gapH16,
              const Divider(),
              gapH24,
              ListView.builder(
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: menuOptions[index].leading,
                    title: menuOptions[index].title,
                    selected: menuOptions[index].selected,
                    onTap: onMenuTap(index),
                  );
                },
                itemCount: menuOptions.length,
                shrinkWrap: true,
                physics: const ClampingScrollPhysics(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MenuOption {
  final Widget leading;
  final Widget title;
  final bool selected;

  MenuOption({
    required this.leading,
    required this.title,
    required this.selected,
  });
}
