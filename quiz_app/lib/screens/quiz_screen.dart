import 'package:flutter/material.dart';
import 'package:quiz_app/providers/quiz_provider.dart';
import 'package:provider/provider.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({Key? key}) : super(key: key);

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  void initState() {
    super.initState();
    final quizProvider = Provider.of<QuizProvider>(context, listen: false);
    quizProvider.loadQuiz();
  }

  @override
  Widget build(BuildContext context) {
    final quizProvider = Provider.of<QuizProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(quizProvider.selectedCategory?.name ?? 'Quiz'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Text(
                '${quizProvider.currentQuestionIndex + 1}/${quizProvider.questions.length}',
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
      body: quizProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : quizProvider.questions.isEmpty
              ? const Center(child: Text('No questions available'))
              : Column(
                  children: [
                    LinearProgressIndicator(
                      value: quizProvider.progress,
                      backgroundColor: Colors.grey[300],
                      color: Theme.of(context).primaryColor,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 20),
                            Text(
                              'Question ${quizProvider.currentQuestionIndex + 1}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              quizProvider.currentQuestion?.question ?? '',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 30),
                            Expanded(
                              child: ListView.builder(
                                itemCount: quizProvider
                                        .currentQuestion?.options.length ??
                                    0,
                                itemBuilder: (context, index) {
                                  final option = quizProvider
                                      .currentQuestion!.options[index];
                                  final isSelected =
                                      quizProvider.selectedOption == index;
                                  final isCorrect = quizProvider.showResults &&
                                      index ==
                                          quizProvider
                                              .currentQuestion!.correctAnswer;
                                  final isWrong = quizProvider.showResults &&
                                      isSelected &&
                                      index !=
                                          quizProvider
                                              .currentQuestion!.correctAnswer;

                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: isSelected
                                            ? (isCorrect
                                                ? Colors.green
                                                : Colors.red)
                                            : (isCorrect
                                                ? Colors.green
                                                : Colors.white),
                                        foregroundColor: isSelected || isCorrect
                                            ? Colors.white
                                            : Colors.black,
                                        side: BorderSide(
                                          color: isSelected
                                              ? (isCorrect
                                                  ? Colors.green
                                                  : Colors.red)
                                              : Colors.grey,
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 16),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                      ),
                                      onPressed: quizProvider.showResults
                                          ? null
                                          : () {
                                              quizProvider.selectOption(index);
                                            },
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 30,
                                            height: 30,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: isSelected || isCorrect
                                                    ? Colors.white
                                                    : Colors.grey,
                                              ),
                                              color: isSelected || isCorrect
                                                  ? Colors.white
                                                      .withOpacity(0.3)
                                                  : null,
                                            ),
                                            child: Center(
                                              child: Text(
                                                String.fromCharCode(65 + index),
                                                style: TextStyle(
                                                  color: isSelected || isCorrect
                                                      ? Colors.white
                                                      : Colors.black,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          Expanded(
                                            child: Text(
                                              option,
                                              style:
                                                  const TextStyle(fontSize: 16),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 20),
                            if (quizProvider.showResults)
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Theme.of(context)
                                      .primaryColor, // Fixed: changed primary to backgroundColor
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 16),
                                ),
                                onPressed: () {
                                  if (quizProvider.isLastQuestion) {
                                    Navigator.pushReplacementNamed(
                                        context, '/result');
                                  } else {
                                    quizProvider.nextQuestion();
                                  }
                                },
                                child: Text(
                                  quizProvider.isLastQuestion
                                      ? 'View Results'
                                      : 'Next Question',
                                  style: const TextStyle(fontSize: 16),
                                ),
                              )
                            else
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Theme.of(context)
                                      .primaryColor, // Fixed: changed primary to backgroundColor
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 16),
                                ),
                                onPressed: quizProvider.selectedOption != null
                                    ? () {
                                        quizProvider.submitAnswer();
                                      }
                                    : null,
                                child: const Text(
                                  'Submit Answer',
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
    );
  }
}
