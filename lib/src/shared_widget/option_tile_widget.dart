import 'package:components/common_widget/app_text.dart';
import 'package:flutter/material.dart';

class OptionTileWidget extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  const OptionTileWidget({
    super.key,
    required this.icon,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey),
            const SizedBox(width: 10),
            AppText(
              text,
              textStyle: const TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
