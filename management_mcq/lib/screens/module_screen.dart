import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import '../models/quiz_model.dart';
import 'quiz_screen.dart';

class ModuleScreen extends StatefulWidget {
  const ModuleScreen({Key? key}) : super(key: key);

  @override
  _ModuleScreenState createState() => _ModuleScreenState();
}

class _ModuleScreenState extends State<ModuleScreen> {
  late Future<Quiz> _quizData;

  @override
  void initState() {
    super.initState();
    _quizData = _loadQuizData();
  }

  Future<Quiz> _loadQuizData() async {
    final String response = await rootBundle.loadString('assets/questions.json');
    final data = await json.decode(response);
    return Quiz.fromJson(data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Module'),
        centerTitle: true,
      ),
      body: FutureBuilder<Quiz>(
        future: _quizData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData) {
            return const Center(child: Text('No modules available'));
          }

          final quiz = snapshot.data!;
          return ListView.builder(
            itemCount: quiz.units.length,
            itemBuilder: (context, index) {
              final unit = quiz.units[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(
                    'Unit ${unit.unitNumber}: ${unit.unitName}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('${unit.questions.length} questions'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuizScreen(
                          unit: unit,
                          unitName: 'Unit ${unit.unitNumber}: ${unit.unitName}',
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
