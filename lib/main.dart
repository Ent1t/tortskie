import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/home_screen.dart';
import 'screens/library_screen.dart';
import 'screens/stories_screen.dart';
import 'screens/tribes_screen.dart';
import 'screens/translation_screen.dart';
import 'utils/app_colors.dart';

void main() {
  runApp(const HuniSaTribuApp());
}

class HuniSaTribuApp extends StatelessWidget {
  const HuniSaTribuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Huni sa Tribu',
      theme: ThemeData(
        primarySwatch: Colors.green,
        primaryColor: AppColors.terrestrial,
        scaffoldBackgroundColor: AppColors.sparklingSnow,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.terrestrial,
          foregroundColor: AppColors.sparklingSnow,
          elevation: 0,
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AppColors.sparklingSnow,
          selectedItemColor: AppColors.terrestrial,
          unselectedItemColor: AppColors.murmur,
          type: BottomNavigationBarType.fixed,
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            color: AppColors.lavaStone,
            fontWeight: FontWeight.bold,
          ),
          headlineMedium: TextStyle(
            color: AppColors.terrestrial,
            fontWeight: FontWeight.w600,
          ),
          bodyLarge: TextStyle(
            color: AppColors.lavaStone,
          ),
          bodyMedium: TextStyle(
            color: AppColors.lavaStone,
          ),
        ),
      ),
      home: const MainNavigationScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const LibraryScreen(),
    const StoriesScreen(),
    const TribesScreen(),
    const TranslationScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_music),
            label: 'Library',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: 'Stories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups),
            label: 'Tribes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.translate),
            label: 'Translation',
          ),
        ],
      ),
    );
  }
}
