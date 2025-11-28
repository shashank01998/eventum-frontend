import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/shared_widget/app_network_image.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class GridItem extends StatelessWidget {
  final String imageUrl;
  final String title;
  final VoidCallback onAction1;
  final VoidCallback onAction2;

  const GridItem({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.onAction1,
    required this.onAction2,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      surfaceTintColor: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: AppNetworkImage(imageUrl: imageUrl),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: Sizes.p16, vertical: Sizes.p8),
            child: Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            color: AppColors.grey50Color,
            child: ButtonBar(
              buttonPadding: const EdgeInsets.all(Sizes.p4),
              alignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: onAction1,
                  child: const Text('Website'),
                ),
                TextButton(
                  onPressed: onAction2,
                  child: const Text('Ticket'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
