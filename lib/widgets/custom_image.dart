
import 'package:flutter/material.dart';

class CustomImage extends StatelessWidget {
  final String? imagePath;
  final bool isNetwork;
  final double height;
  final double width;

  const CustomImage({
    super.key,
    this.imagePath,
    this.isNetwork = false,
    this.height = 180,
    this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    if (imagePath == null || imagePath!.trim().isEmpty) {
      return _fallback();
    }

    if (isNetwork) {
      return Image.network(
        imagePath!,
        height: height,
        width: width,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _fallback();
        },
      );
    }

    return Image.asset(
      imagePath!,
      height: height,
      width: width,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return _fallback();
      },
    );
  }

  Widget _fallback() {
    return Container(
      height: height,
      width: width,
      color: Colors.grey.shade200,
      child: const Center(
        child: Icon(
          Icons.image_not_supported_outlined,
          size: 40,
          color: Colors.grey,
        ),
      ),
    );
  }
}
