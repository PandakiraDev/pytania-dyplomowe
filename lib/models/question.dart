class Question {
  final int id;
  final String question;
  final String answer;
  final String category;
  final String shortAnswer; // Krótka poprawna odpowiedź do quizu
  final List<String> wrongAnswers; // 3 błędne odpowiedzi podobne do poprawnej

  Question({
    required this.id,
    required this.question,
    required this.answer,
    required this.category,
    required this.shortAnswer,
    required this.wrongAnswers,
  });

  // Zwraca wszystkie opcje (poprawna + błędne) w losowej kolejności
  List<String> getShuffledOptions() {
    final options = [shortAnswer, ...wrongAnswers];
    options.shuffle();
    return options;
  }
}
