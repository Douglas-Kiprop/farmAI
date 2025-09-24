import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // Add this import
import 'package:fairm_app/firebase_options.dart'; // Add this import
import 'package:fairm_app/theme/app_theme.dart';
import 'package:fairm_app/screens/main_navigation_screen.dart';

void main() async { // Make main function async
  WidgetsFlutterBinding.ensureInitialized(); // Add this line
  await Firebase.initializeApp( // Add this block for Firebase initialization
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fairm App',
      theme: AppTheme.lightTheme,
      home: const MainNavigationScreen(), // Use MainNavigationScreen as the home widget
    );
  }
}
