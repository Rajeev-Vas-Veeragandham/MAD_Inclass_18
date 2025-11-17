class Question {
  final String question;
  final List<String> options;
  final String correctAnswer;
  final String category;
  final String difficulty;

  Question({
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.category,
    required this.difficulty,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    List<String> options = List<String>.from(json['incorrect_answers']);
    options.add(json['correct_answer']);
    options.shuffle();

    return Question(
      question: _decodeHtml(json['question']),
      options: options.map((option) => _decodeHtml(option)).toList(),
      correctAnswer: _decodeHtml(json['correct_answer']),
      category: json['category'] ?? 'General Knowledge',
      difficulty: json['difficulty'] ?? 'easy',
    );
  }

  static String _decodeHtml(String htmlString) {
    return htmlString
        .replaceAll('&amp;', '&')
        .replaceAll('&quot;', '"')
        .replaceAll('&#039;', "'")
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&eacute;', 'é')
        .replaceAll('&ouml;', 'ö')
        .replaceAll('&uuml;', 'ü')
        .replaceAll('&auml;', 'ä')
        .replaceAll('&ocirc;', 'ô')
        .replaceAll('&iacute;', 'í')
        .replaceAll('&aring;', 'å')
        .replaceAll('&epsilon;', 'ε')
        .replaceAll('&pi;', 'π')
        .replaceAll('&sigma;', 'σ');
  }
}