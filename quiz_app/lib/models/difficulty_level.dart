import 'package:flutter/material.dart';

class DifficultyLevel {
  final String id;
  final String name;
  final String description;
  final Color color;

  DifficultyLevel({
    required this.id,
    required this.name,
    required this.description,
    required this.color,
  });
}

final List<DifficultyLevel> difficultyLevels = [
  DifficultyLevel(
    id: 'easy',
    name: 'Easy',
    description: 'Perfect for beginners',
    color: const Color(0xFF81C784), // Lighter indigo-green shade
  ),
  DifficultyLevel(
    id: 'medium',
    name: 'Medium',
    description: 'For intermediate learners',
    color: const Color(0xFF5C6BC0), // Medium indigo shade
  ),
  DifficultyLevel(
    id: 'hard',
    name: 'Hard',
    description: 'Challenge yourself',
    color: const Color(0xFF303F9F), // Darker indigo shade
  ),
];
