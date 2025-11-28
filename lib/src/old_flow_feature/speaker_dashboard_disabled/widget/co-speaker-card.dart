import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class CoSpeakerCard extends StatelessWidget {
  final String name;
  final String status;
  final String email;
  final String designation;
  final String location;
  final String? avatarUrl;
  final VoidCallback? onResend;
  final VoidCallback? onRemove;
  final VoidCallback? onEmailTap;
  final VoidCallback? onLinkedInTap;
  final VoidCallback? onXTap;

  const CoSpeakerCard({
    super.key,
    this.name = 'Co-speaker',
    this.status = 'Yet to start',
    this.email = 'abc@email.com',
    this.designation = 'Lead UX Designer at Publicis Sapient',
    this.location = 'Washington, DC',
    this.avatarUrl,
    this.onResend,
    this.onRemove,
    this.onEmailTap,
    this.onLinkedInTap,
    this.onXTap,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = Colors.grey.shade300;
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: borderColor),
      ),
      color: AppColors.speakerBG,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: avatar, name+status, menu
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage:
                      avatarUrl != null ? NetworkImage(avatarUrl!) : null,
                  child: avatarUrl == null
                      ? const Icon(Icons.person, size: 32, color: Colors.grey)
                      : null,
                  backgroundColor: Colors.grey.shade200,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        name,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(
                                              color: AppColors.txtPrimaryColor,
                                            ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Visibility(
                                      visible: status.isNotEmpty,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.blue.shade50,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          status,
                                          style: TextStyle(
                                            color: Colors.blue.shade700,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                // Email
                                GestureDetector(
                                  onTap: onEmailTap,
                                  child: Text(
                                    email,
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(
                                          fontSize: 12,
                                          color: AppColors.secondaryColor,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Visibility(
                            visible: onResend != null,
                            child: PopupMenuButton<String>(
                              icon: const Icon(Icons.more_vert),
                              onSelected: (val) {
                                if (val == 'resend' && onResend != null)
                                  onResend!();
                                if (val == 'remove' && onRemove != null)
                                  onRemove!();
                              },
                              itemBuilder: (_) => [
                                PopupMenuItem(
                                  value: 'resend',
                                  child: ListTile(
                                    leading: const Icon(Icons.send),
                                    title: const Text('Resend Invite'),
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                ),
                                const PopupMenuDivider(),
                                PopupMenuItem(
                                  value: 'remove',
                                  child: ListTile(
                                    leading:
                                        Icon(Icons.remove, color: Colors.red),
                                    title: Text(
                                      'Remove',
                                      style: TextStyle(color: Colors.red),
                                    ),
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 4),

                      // Designation + location
                      Visibility(
                          visible: designation.isNotEmpty,
                          child: Text(designation)),
                      Visibility(
                          visible: location.isNotEmpty,
                          child: Text(location,
                              style: TextStyle(color: Colors.grey.shade600))),
                      // Social icons
                      Row(
                        children: [
                          Visibility(
                            visible: onLinkedInTap != null,
                            child: IconButton(
                              icon: const FaIcon(FontAwesomeIcons.linkedin),
                              color: Colors.grey.shade700,
                              onPressed: onLinkedInTap,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Visibility(
                            visible: onXTap != null,
                            child: IconButton(
                              icon: const FaIcon(FontAwesomeIcons.twitter),
                              color: Colors.grey.shade700,
                              onPressed: onXTap,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
