import 'package:flutter/material.dart';
import '../models/quiz_model.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final Unit unit;
  final String unitName;

  const QuizScreen({
    Key? key,
    required this.unit,
    required this.unitName,
  }) : super(key: key);

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<Question> questions;
  int currentQuestionIndex = 0;
  int score = 0;
  bool isAnswered = false;
  int questionStartIndex = 0;
  final int questionsPerModule = 10;

  @override
  void initState() {
    super.initState();
    // Shuffle questions and take first 10 or available questions
    questions = List.from(widget.unit.questions)..shuffle();
    if (questions.length > questionsPerModule) {
      questions = questions.sublist(0, questionsPerModule);
    }
  }

  void _answerQuestion(String selectedOption) {
    if (!isAnswered) {
      setState(() {
        questions[currentQuestionIndex].selectedAnswer = selectedOption;
        if (questions[currentQuestionIndex].isCorrect()) {
          score++;
        }
        isAnswered = true;
      });
    }
  }

  void _nextQuestion() {
    setState(() {
      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++;
        isAnswered = false;
      } else {
        // Navigate to result screen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResultScreen(
              score: score,
              totalQuestions: questions.length,
              unitName: widget.unitName,
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestionIndex];
    final options = question.options.entries.toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.unitName),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(
              value: (currentQuestionIndex + 1) / questions.length,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
            const SizedBox(height: 20),
            Text(
              'Question ${currentQuestionIndex + 1} of ${questions.length}',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Text(
              question.question,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: ListView.builder(
                itemCount: options.length,
                itemBuilder: (context, index) {
                  final option = options[index];
                  final isSelected = question.selectedAnswer == option.key;
                  bool isCorrect = option.key == question.correctAnswer;

                  Color? buttonColor;
                  if (isAnswered) {
                    if (isSelected) {
                      buttonColor = isCorrect ? Colors.green : Colors.red;
                    } else if (isCorrect) {
                      buttonColor = Colors.green;
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonColor ?? null,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: isAnswered ? null : () => _answerQuestion(option.key),
                      child: Text(
                        '${option.key.toUpperCase()}. ${option.value}',
                        style: const TextStyle(fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isAnswered ? _nextQuestion : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  currentQuestionIndex < questions.length - 1 ? 'Next Question' : 'See Results',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
