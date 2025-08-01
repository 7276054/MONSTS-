import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(GymSchedulerApp());
}

class GymSchedulerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gym Exercise Scheduler',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Color(0xFF1B1B2F),
        brightness: Brightness.dark,
        hintColor: Colors.purpleAccent,
        fontFamily: 'Roboto',
        textTheme: TextTheme(
          headlineSmall: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
          titleLarge: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
          bodyMedium: TextStyle(fontSize: 16),
        ),
        buttonTheme: ButtonThemeData(buttonColor: Colors.purpleAccent),
      ),
      home: SplashScreen(), // <-- Set splash screen here
      debugShowCheckedModeBanner: false,
    );
  }
}
