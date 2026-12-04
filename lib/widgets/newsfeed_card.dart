
import 'package:flutter/material.dart';
import 'package:orale_labact0b/constant.dart';
import 'custom_text.dart';
import 'custom_image.dart';

class NewsfeedCard extends StatelessWidget {
  final String name;
  final String date;
  final String content;
  final int likes;
  final int comments;
  final int shares;
  final String? imagePath;
  final bool isNetworkImage;

  const NewsfeedCard({
    super.key,
    required this.name,
    required this.date,
    required this.content,
    required this.likes,
    required this.comments,
    required this.shares,
    this.imagePath,
    this.isNetworkImage = false,
  });

  Widget _stat(IconData icon, int count) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: dkPrimary,
        ),
        const SizedBox(width: 4),
        CustomText(
          text: '$count',
          size: 13,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: dkLightPrimary,
                  child: CustomText(
                    text: name.isNotEmpty ? name[0] : '?',
                    weight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: name,
                        size: 16,
                        weight: FontWeight.bold,
                      ),
                      CustomText(
                        text: date,
                        size: 12,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
            const SizedBox(height: 10),
            CustomText(text: content),
            if (imagePath != null) ...[
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CustomImage(
                  imagePath: imagePath,
                  isNetwork: isNetworkImage,
                  height: 200,
                ),
              ),
            ],
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _stat(Icons.favorite_border, likes),
                _stat(Icons.chat_bubble_outline, comments),
                _stat(Icons.share_outlined, shares),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
