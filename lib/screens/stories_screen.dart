import 'package:flutter/material.dart';
import '../widgets/story_card.dart';

class StoriesScreen extends StatelessWidget {
  const StoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cultural Stories'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // TODO: Replace with actual story data
          StoryCard(
            title: 'Story Title',
            excerpt: 'Brief excerpt or summary of the cultural story will be displayed here...',
            onTap: () {
              // Navigate to full story
            },
          ),
          const SizedBox(height: 16.0),
          StoryCard(
            title: 'Story Title',
            excerpt: 'Brief excerpt or summary of the cultural story will be displayed here...',
            onTap: () {
              // Navigate to full story
            },
          ),
          const SizedBox(height: 16.0),
          StoryCard(
            title: 'Story Title',
            excerpt: 'Brief excerpt or summary of the cultural story will be displayed here...',
            onTap: () {
              // Navigate to full story
            },
          ),
        ],
      ),
    );
  }
}
