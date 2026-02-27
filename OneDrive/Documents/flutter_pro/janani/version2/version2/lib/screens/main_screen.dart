// main_screen.dart
import 'package:flutter/material.dart';
import 'home_screen.dart';

class MainScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: HomeScreen(), // Just load HomeScreen which includes the nav bar
    );
  }
}
