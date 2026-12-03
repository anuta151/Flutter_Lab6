import 'package:flutter/material.dart';
import 'gradient_background.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: GradientBackground(
          Color(0xFF4A148C),
          Color(0xFF880E4F),
          Color(0xFFD81B60),
        ),
      ),
    ),
  );
}
