import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/tribe_filter_card.dart';

class TribesScreen extends StatefulWidget {
  const TribesScreen({super.key});

  @override
  State<TribesScreen> createState() => _TribesScreenState();
}

class _TribesScreenState extends State<TribesScreen> {
  String? selectedTribe;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Indigenous Tribes'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Filter Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Select a Tribe',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 16.0),
                
                // Tribe Filter Cards
                TribeFilterCard(
                  tribeName: 'Ata Manobo',
                  isSelected: selectedTribe == 'Ata Manobo',
                  onTap: () {
                    setState(() {
                      selectedTribe = selectedTribe == 'Ata Manobo' ? null : 'Ata Manobo';
                    });
                  },
                ),
                const SizedBox(height: 12.0),
                TribeFilterCard(
                  tribeName: 'Mansaka',
                  isSelected: selectedTribe == 'Mansaka',
                  onTap: () {
                    setState(() {
                      selectedTribe = selectedTribe == 'Mansaka' ? null : 'Mansaka';
                    });
                  },
                ),
                const SizedBox(height: 12.0),
                TribeFilterCard(
                  tribeName: 'Mandaya',
                  isSelected: selectedTribe == 'Mandaya',
                  onTap: () {
                    setState(() {
                      selectedTribe = selectedTribe == 'Mandaya' ? null : 'Mandaya';
                    });
                  },
                ),
              ],
            ),
          ),
          
          // Content Section
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16.0),
              child: selectedTribe != null
                  ? _buildTribeContent(selectedTribe!)
                  : _buildDefaultContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTribeContent(String tribeName) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$tribeName Culture',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 16.0),
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: AppColors.candiedSnow,
              borderRadius: BorderRadius.circular(16.0),
              border: Border.all(
                color: AppColors.murmur,
                width: 1.0,
              ),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.groups,
                  size: 64.0,
                  color: AppColors.terrestrial,
                ),
                const SizedBox(height: 16.0),
                Text(
                  'Cultural information, traditions, and heritage details for $tribeName will be displayed here.',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDefaultContent() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.groups,
            size: 64.0,
            color: AppColors.murmur,
          ),
          const SizedBox(height: 16.0),
          Text(
            'Select a tribe to learn about their culture',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppColors.murmur,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
