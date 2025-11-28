// Organization-aware App Bar Widget

import 'package:eventum_app/src/core/helper/org_context_helper.dart';
import 'package:eventum_app/src/core/locator.dart';
import 'package:flutter/material.dart';

class OrgAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool showOrgName;

  const OrgAppBar({
    super.key,
    this.title,
    this.actions,
    this.leading,
    this.showOrgName = true,
  });

  @override
  Widget build(BuildContext context) {
    final orgHelper = locator<OrgContextHelper>();
    final org = orgHelper.getCurrentOrganization();

    return AppBar(
      leading: leading,
      title: title != null
          ? Text(title!)
          : (showOrgName && org != null)
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Organization logo placeholder
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Color(int.parse(
                            org.primaryColor.replaceFirst('#', '0xFF'))),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Center(
                        child: Text(
                          org.name.substring(0, 1).toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      org.name,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                )
              : const Text('Eventum'),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

/// Organization Logo Widget
class OrgLogo extends StatelessWidget {
  final double size;

  const OrgLogo({super.key, this.size = 32});

  @override
  Widget build(BuildContext context) {
    final orgHelper = locator<OrgContextHelper>();
    final org = orgHelper.getCurrentOrganization();

    if (org == null) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(4),
        ),
        child: const Icon(
          Icons.business,
          color: Colors.white,
          size: 20,
        ),
      );
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Color(int.parse(org.primaryColor.replaceFirst('#', '0xFF'))),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Center(
        child: Text(
          org.name.substring(0, 1).toUpperCase(),
          style: TextStyle(
            color: Colors.white,
            fontSize: size * 0.5,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

/// Organization Name Text Widget
class OrgNameText extends StatelessWidget {
  final TextStyle? style;

  const OrgNameText({super.key, this.style});

  @override
  Widget build(BuildContext context) {
    final orgHelper = locator<OrgContextHelper>();
    final org = orgHelper.getCurrentOrganization();

    return Text(
      org?.name ?? 'Eventum',
      style: style ?? Theme.of(context).textTheme.titleLarge,
    );
  }
}
