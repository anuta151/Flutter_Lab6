import 'package:flutter/material.dart';
import 'mood_switcher.dart';

const startAlignment = Alignment.topLeft;
const endAlignment = Alignment.bottomRight;

class GradientBackground extends StatelessWidget {
  final Color color1;
  final Color color2;
  final Color color3;

  const GradientBackground(
    this.color1,
    this.color2,
    this.color3, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color1, color2, color3],
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: const Center(
        child: MoodSwitcher(),
      ),
    );
  }
}
