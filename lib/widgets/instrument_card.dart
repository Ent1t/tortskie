import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class InstrumentCard extends StatelessWidget {
  final String name;
  final String description;
  final VoidCallback onTap;

  const InstrumentCard({
    super.key,
    required this.name,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.candiedSnow,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: AppColors.murmur,
            width: 1.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Placeholder
            Container(
              height: 200.0,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.boneChilling,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.0),
                  topRight: Radius.circular(16.0),
                ),
              ),
              child: const Icon(
                Icons.music_note,
                size: 64.0,
                color: AppColors.terrestrial,
              ),
            ),
            
            // Content
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      color: AppColors.lavaStone,
                      fontWeight: FontWeight.bold,
                      fontSize: 18.0,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    description,
                    style: TextStyle(
                      color: AppColors.lavaStone.withOpacity(0.8),
                      fontSize: 14.0,
                      height: 1.4,
                    ),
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
