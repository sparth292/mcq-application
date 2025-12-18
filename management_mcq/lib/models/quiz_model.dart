class Quiz {
  final String title;
  final int totalQuestions;
  final List<Unit> units;

  Quiz({
    required this.title,
    required this.totalQuestions,
    required this.units,
  });

  factory Quiz.fromJson(Map<String, dynamic> json) {
    return Quiz(
      title: json['title'],
      totalQuestions: json['total_questions'],
      units: (json['units'] as List).map((unit) => Unit.fromJson(unit)).toList(),
    );
  }
}

class Unit {
  final int unitNumber;
  final String unitName;
  final List<Question> questions;

  Unit({
    required this.unitNumber,
    required this.unitName,
    required this.questions,
  });

  factory Unit.fromJson(Map<String, dynamic> json) {
    return Unit(
      unitNumber: json['unit_number'],
      unitName: json['unit_name'],
      questions: (json['questions'] as List)
          .map((question) => Question.fromJson(question))
          .toList(),
    );
  }
}

class Question {
  final int id;
  final String question;
  final Map<String, String> options;
  final String correctAnswer;
  String? selectedAnswer;

  Question({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswer,
    this.selectedAnswer,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      question: json['question'],
      options: Map<String, String>.from(json['options']),
      correctAnswer: json['correct_answer'],
    );
  }

  bool isCorrect() {
    return selectedAnswer == correctAnswer;
  }
}
