import 'package:flutter/material.dart';

class QuizCategory {
  final String id;
  final String name;
  final String icon;
  final Color color;
  final Color textColor; // Added text color property

  QuizCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    this.textColor = Colors.white, // Default to white
  });
}

final List<QuizCategory> quizCategories = [
  QuizCategory(
    id: 'science',
    name: 'Science',
    icon: '🔬',
    color: const Color(0xFF3949AB), // Indigo shade
    textColor: Colors.white,
  ),
  QuizCategory(
    id: 'technology',
    name: 'Technology',
    icon: '💻',
    color: const Color(0xFF5C6BC0), // Medium indigo
    textColor: Colors.white,
  ),
  QuizCategory(
    id: 'agriculture',
    name: 'Agriculture',
    icon: '🌾',
    color: const Color(0xFF7986CB), // Light indigo
    textColor: Colors.white,
  ),
  QuizCategory(
    id: 'history',
    name: 'History',
    icon: '📜',
    color: const Color(0xFF303F9F), // Dark indigo
    textColor: Colors.white,
  ),
  QuizCategory(
    id: 'mathematics',
    name: 'Mathematics',
    icon: '🧮',
    color: const Color(0xFF3F51B5), // Primary indigo
    textColor: Colors.white,
  ),
  QuizCategory(
    id: 'geography',
    name: 'Geography',
    icon: '🌍',
    color: const Color(0xFF5C6BC0), // Medium indigo
    textColor: Colors.white,
  ),
];
