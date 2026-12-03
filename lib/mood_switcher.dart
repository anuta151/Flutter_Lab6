import 'dart:math';
import 'package:flutter/material.dart';
import 'styled_text.dart';

final randomizer = Random();

class MoodSwitcher extends StatefulWidget {
  const MoodSwitcher({super.key});

  @override
  State<MoodSwitcher> createState() {
    return _MoodSwitcherState();
  }
}

class _MoodSwitcherState extends State<MoodSwitcher> {
  var currentMoodIndex = 0;

  final List<String> moodImages = [
    'assets/images/mood-1.png',
    'assets/images/mood-2.png',
    'assets/images/mood-3.png',
  ];

  final List<String> moodTitles = [
    'Отличное настроение!',
    'Полное спокойствие',
    'Хочется спать...',
  ];

  void changeMood() {
    setState(() {
      var nextIndex = randomizer.nextInt(moodImages.length);
      while (nextIndex == currentMoodIndex) {
        nextIndex = randomizer.nextInt(moodImages.length);
      }
      currentMoodIndex = nextIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          moodImages[currentMoodIndex],
          width: 220,
        ),
        const SizedBox(height: 25),
        StyledText(moodTitles[currentMoodIndex]),
        const SizedBox(height: 30),
        ElevatedButton(
          onPressed: changeMood,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: const Color(0xFF4A148C),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            textStyle: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          child: const Text('Сменить настроение'),
        ),
      ],
    );
  }
}
