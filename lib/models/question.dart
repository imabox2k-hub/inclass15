class Question {
  final String questionText;
  final List<String> answers;
  final String correctAnswer;
  final String difficulty;
  final String category;

  Question({
    required this.questionText,
    required this.answers,
    required this.correctAnswer,
    required this.difficulty,
    required this.category,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    // Answers are objects: [{id, text, isCorrect}]
    final rawAnswers = (json['answers'] as List<dynamic>? ?? []);

    final answers = rawAnswers
        .where(
            (a) => a['text'] != null && a['text'].toString().trim().isNotEmpty)
        .map((a) => a['text'].toString())
        .toList();

    final correctAnswer = rawAnswers
        .firstWhere(
          (a) => a['isCorrect'] == true,
          orElse: () => {'text': 'Unknown'},
        )['text']
        .toString();

    return Question(
      questionText: json['text']?.toString() ?? 'No question',
      answers: answers,
      correctAnswer: correctAnswer,
      difficulty: json['difficulty']?.toString() ?? 'Easy',
      category: json['category']?.toString() ?? 'Programming',
    );
  }
}
