import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/media_category_card.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Multimedia Library'),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.sparklingSnow,
          labelColor: AppColors.sparklingSnow,
          unselectedLabelColor: AppColors.murmur,
          tabs: const [
            Tab(text: 'Audio', icon: Icon(Icons.audiotrack)),
            Tab(text: 'Video', icon: Icon(Icons.videocam)),
            Tab(text: 'Images', icon: Icon(Icons.image)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildAudioTab(),
          _buildVideoTab(),
          _buildImagesTab(),
        ],
      ),
    );
  }

  Widget _buildAudioTab() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        // TODO: Replace with actual audio data
        MediaCategoryCard(
          title: 'Traditional Songs',
          subtitle: 'Ceremonial and folk music',
          icon: Icons.music_note,
          onTap: () {
            // Navigate to audio category
          },
        ),
        const SizedBox(height: 12.0),
        MediaCategoryCard(
          title: 'Instrumental Music',
          subtitle: 'Traditional instrument recordings',
          icon: Icons.piano,
          onTap: () {
            // Navigate to audio category
          },
        ),
        const SizedBox(height: 12.0),
        MediaCategoryCard(
          title: 'Oral Traditions',
          subtitle: 'Spoken stories and chants',
          icon: Icons.record_voice_over,
          onTap: () {
            // Navigate to audio category
          },
        ),
      ],
    );
  }

  Widget _buildVideoTab() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        // TODO: Replace with actual video data
        MediaCategoryCard(
          title: 'Cultural Performances',
          subtitle: 'Traditional dances and ceremonies',
          icon: Icons.play_circle,
          onTap: () {
            // Navigate to video category
          },
        ),
        const SizedBox(height: 12.0),
        MediaCategoryCard(
          title: 'Instrument Demonstrations',
          subtitle: 'How to play traditional instruments',
          icon: Icons.music_video,
          onTap: () {
            // Navigate to video category
          },
        ),
        const SizedBox(height: 12.0),
        MediaCategoryCard(
          title: 'Documentary Clips',
          subtitle: 'Cultural heritage documentaries',
          icon: Icons.movie,
          onTap: () {
            // Navigate to video category
          },
        ),
      ],
    );
  }

  Widget _buildImagesTab() {
    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
        childAspectRatio: 1.0,
      ),
      itemCount: 6, // TODO: Replace with actual image count
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.candiedSnow,
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(
              color: AppColors.murmur,
              width: 1.0,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.image,
                size: 48.0,
                color: AppColors.terrestrial,
              ),
              const SizedBox(height: 8.0),
              Text(
                'Image ${index + 1}',
                style: const TextStyle(
                  color: AppColors.lavaStone,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
