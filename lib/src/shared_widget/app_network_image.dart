import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:image_network/image_network.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.imageUrl,
    this.height = 200,
    this.width = 400,
  });

  final String imageUrl;
  final double height, width;

  @override
  Widget build(BuildContext context) {
    return ImageNetwork(
      image: imageUrl,
      fitWeb: BoxFitWeb.fill,
      height: height,
      width: width,
      onLoading: const Center(child: CircularProgressIndicator()),
      onError: const Icon(Icons.error),
    );
  }
}
