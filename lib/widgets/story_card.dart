import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class StoryCard extends StatelessWidget {
  final String title;
  final String excerpt;
  final VoidCallback onTap;

  const StoryCard({
    super.key,
    required this.title,
    required this.excerpt,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: AppColors.boneChilling,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: AppColors.murmur,
            width: 1.0,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Placeholder
            Container(
              width: 80.0,
              height: 80.0,
              decoration: BoxDecoration(
                color: AppColors.candiedSnow,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: const Icon(
                Icons.auto_stories,
                color: AppColors.terrestrial,
                size: 32.0,
              ),
            ),
            
            const SizedBox(width: 16.0),
            
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.lavaStone,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.0,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    excerpt,
                    style: TextStyle(
                      color: AppColors.lavaStone.withOpacity(0.8),
                      fontSize: 14.0,
                      height: 1.4,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
