import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const CivilizameApp());
}

class CivilizameApp extends StatelessWidget {
  const CivilizameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Civilízame esta Jorge',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: HomeScreen(),
    );
  }
}
