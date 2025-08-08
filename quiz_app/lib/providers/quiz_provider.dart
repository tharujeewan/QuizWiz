import 'package:flutter/foundation.dart';
import 'package:quiz_app/models/question_model.dart';
import 'package:quiz_app/models/quiz_category.dart';
import 'package:quiz_app/models/difficulty_level.dart';

class QuizProvider with ChangeNotifier {
  QuizCategory? _selectedCategory;
  DifficultyLevel? _selectedDifficulty;
  List<Question> _questions = [];
  int _currentQuestionIndex = 0;
  int? _selectedOption;
  bool _showResults = false;
  bool _isLoading = false;
  Map<int, int> _userAnswers = {};

  QuizCategory? get selectedCategory => _selectedCategory;
  DifficultyLevel? get selectedDifficulty => _selectedDifficulty;
  List<Question> get questions => _questions;
  int get currentQuestionIndex => _currentQuestionIndex;
  int? get selectedOption => _selectedOption;
  bool get showResults => _showResults;
  bool get isLoading => _isLoading;
  Question? get currentQuestion =>
      _questions.isNotEmpty ? _questions[_currentQuestionIndex] : null;
  double get progress => _questions.isNotEmpty
      ? (_currentQuestionIndex + 1) / _questions.length
      : 0;
  bool get isLastQuestion => _currentQuestionIndex == _questions.length - 1;

  void setSelectedCategory(QuizCategory category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSelectedDifficulty(DifficultyLevel difficulty) {
    _selectedDifficulty = difficulty;
    notifyListeners();
  }

  Future<void> loadQuiz() async {
    _isLoading = true;
    _questions = [];
    _currentQuestionIndex = 0;
    _selectedOption = null;
    _showResults = false;
    _userAnswers = {};
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    _questions = [
      Question(
        id: '1',
        question: 'What is the chemical symbol for water?',
        options: ['H2O', 'CO2', 'O2', 'NaCl'],
        correctAnswer: 0,
        explanation:
            'Water is composed of two hydrogen atoms and one oxygen atom, hence H2O.',
      ),
      Question(
        id: '2',
        question: 'Which planet is known as the Red Planet?',
        options: ['Venus', 'Mars', 'Jupiter', 'Saturn'],
        correctAnswer: 1,
        explanation:
            'Mars is often called the Red Planet due to its reddish appearance.',
      ),
      Question(
        id: '3',
        question: 'What is the largest organ in the human body?',
        options: ['Liver', 'Brain', 'Skin', 'Heart'],
        correctAnswer: 2,
        explanation: 'The skin is the largest organ of the human body.',
      ),
      Question(
        id: '4',
        question: 'Who developed the theory of relativity?',
        options: [
          'Isaac Newton',
          'Albert Einstein',
          'Galileo Galilei',
          'Nikola Tesla'
        ],
        correctAnswer: 1,
        explanation: 'Albert Einstein developed the theory of relativity.',
      ),
      Question(
        id: '5',
        question: 'What is the hardest natural substance on Earth?',
        options: ['Gold', 'Iron', 'Diamond', 'Silver'],
        correctAnswer: 2,
        explanation: 'Diamond is the hardest known natural material.',
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }

  void selectOption(int index) {
    _selectedOption = index;
    notifyListeners();
  }

  void submitAnswer() {
    if (_selectedOption != null) {
      _userAnswers[_currentQuestionIndex] = _selectedOption!;
      _showResults = true;
      notifyListeners();
    }
  }

  void nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      _currentQuestionIndex++;
      _selectedOption = null;
      _showResults = false;
      notifyListeners();
    }
  }

  int calculateScore() {
    int score = 0;
    for (int i = 0; i < _questions.length; i++) {
      if (_userAnswers[i] == _questions[i].correctAnswer) {
        score++;
      }
    }
    return score;
  }
}
