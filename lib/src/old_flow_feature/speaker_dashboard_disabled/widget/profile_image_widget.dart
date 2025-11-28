import 'package:dotted_border/dotted_border.dart';
import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/old_flow_feature/speaker_dashboard/controller/speaker_dashboard_controller.dart';
import 'package:flutter/material.dart';

class ImageSelectionPage extends StatelessWidget {
  final List<MyFiles> images;

  const ImageSelectionPage({
    super.key,
    required this.images,
    required this.pickImage,
    required this.removeImage,
    required this.viewOnly,
  });

  final Function pickImage;
  final Function(int index) removeImage;
  final bool viewOnly;

  @override
  Widget build(BuildContext context) {
    // build one entry per selected image, plus one "+" if still under the limit
    final tiles = <Widget>[
      for (var i = 0; i < images.length; i++) _buildImageTile(i),
      if (images.length < 5 && !viewOnly) _buildAddTile(),
    ];
    print('image added build');
    print('image added build ${tiles.length}');
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: tiles,
      ),
    );
  }

  Widget _buildImageTile(int index) {
    final imgWidget = images[index].talkDocument != null
        ? Image.network(
            '${Config.profileFileUrl}${images[index].talkDocument?.fileName}',
            width: 100,
            height: 100,
            fit: BoxFit.cover)
        : images[index].file == null
            ? SizedBox.shrink()
            : Image.memory(images[index].file!,
                width: 100, height: 100, fit: BoxFit.cover);

    return DottedBorder(
      borderType: BorderType.RRect,
      radius: const Radius.circular(8),
      dashPattern: const [6, 3],
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: imgWidget,
          ),

          // semi‐transparent overlay + delete button
          Positioned.fill(
            child: Visibility(
              visible: !viewOnly,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      removeImage(index);
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddTile() {
    return InkWell(
      onTap: () => pickImage(),
      child: DottedBorder(
        borderType: BorderType.RRect,
        radius: const Radius.circular(8),
        dashPattern: const [6, 3],
        color: Colors.black.withValues(alpha: 12),
        child: Container(
          width: 100,
          height: 100,
          color: Colors.white,
          child: const Center(
            child:
                Icon(Icons.add_a_photo_outlined, size: 32, color: Colors.grey),
          ),
        ),
      ),
    );
  }
}
