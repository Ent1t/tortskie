import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/quick_access_button.dart';
import 'qr_scanner_screen.dart';
import 'library_screen.dart';
import 'instruments_screen.dart';
import 'stories_screen.dart';
import 'tribes_screen.dart';
import 'translation_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Huni sa Tribu'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Banner
            Container(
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome to Huni sa Tribu',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    'Discover the rich cultural heritage and music of indigenous tribes',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24.0),
            
            // Search Bar
            Container(
              decoration: BoxDecoration(
                color: AppColors.sparklingSnow,
                borderRadius: BorderRadius.circular(12.0),
                border: Border.all(
                  color: AppColors.murmur,
                  width: 1.0,
                ),
              ),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search instruments, stories, tribes...',
                  prefixIcon: Icon(
                    Icons.search,
                    color: AppColors.terrestrial,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16.0),
                ),
                // TODO: Implement search functionality
                onChanged: (value) {
                  // Search logic will be implemented here
                },
              ),
            ),
            
            const SizedBox(height: 32.0),
            
            // Quick Access Section
            Text(
              'Quick Access',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            
            const SizedBox(height: 16.0),
            
            // Quick Access Buttons Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16.0,
              mainAxisSpacing: 16.0,
              childAspectRatio: 1.2,
              children: [
                QuickAccessButton(
                  icon: Icons.qr_code_scanner,
                  title: 'Scan QR Code',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const QRScannerScreen(),
                      ),
                    );
                  },
                ),
                QuickAccessButton(
                  icon: Icons.library_music,
                  title: 'Multimedia Library',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LibraryScreen(),
                      ),
                    );
                  },
                ),
                QuickAccessButton(
                  icon: Icons.music_note,
                  title: 'Instruments',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const InstrumentsScreen(),
                      ),
                    );
                  },
                ),
                QuickAccessButton(
                  icon: Icons.book,
                  title: 'Stories',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const StoriesScreen(),
                      ),
                    );
                  },
                ),
                QuickAccessButton(
                  icon: Icons.groups,
                  title: 'Tribes',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TribesScreen(),
                      ),
                    );
                  },
                ),
                QuickAccessButton(
                  icon: Icons.translate,
                  title: 'Translation',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TranslationScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
