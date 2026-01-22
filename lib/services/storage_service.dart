import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageService {
  static const String _knownQuestionsKey = 'known_questions';
  static const String _unknownQuestionsKey = 'unknown_questions';
  static const String _quizHistoryKey = 'quiz_history';

  // Pobierz pytania oznaczone jako "umiem"
  static Future<Set<int>> getKnownQuestions() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? known = prefs.getStringList(_knownQuestionsKey);
    if (known == null) return {};
    return known.map((e) => int.parse(e)).toSet();
  }

  // Pobierz pytania oznaczone jako "nie umiem"
  static Future<Set<int>> getUnknownQuestions() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? unknown = prefs.getStringList(_unknownQuestionsKey);
    if (unknown == null) return {};
    return unknown.map((e) => int.parse(e)).toSet();
  }

  // Oznacz pytanie jako "umiem"
  static Future<void> markAsKnown(int questionId) async {
    final prefs = await SharedPreferences.getInstance();

    // Dodaj do znanych
    Set<int> known = await getKnownQuestions();
    known.add(questionId);
    await prefs.setStringList(
      _knownQuestionsKey,
      known.map((e) => e.toString()).toList(),
    );

    // Usun z nieznanych
    Set<int> unknown = await getUnknownQuestions();
    unknown.remove(questionId);
    await prefs.setStringList(
      _unknownQuestionsKey,
      unknown.map((e) => e.toString()).toList(),
    );
  }

  // Oznacz pytanie jako "nie umiem"
  static Future<void> markAsUnknown(int questionId) async {
    final prefs = await SharedPreferences.getInstance();

    // Dodaj do nieznanych
    Set<int> unknown = await getUnknownQuestions();
    unknown.add(questionId);
    await prefs.setStringList(
      _unknownQuestionsKey,
      unknown.map((e) => e.toString()).toList(),
    );

    // Usun ze znanych
    Set<int> known = await getKnownQuestions();
    known.remove(questionId);
    await prefs.setStringList(
      _knownQuestionsKey,
      known.map((e) => e.toString()).toList(),
    );
  }

  // Zapisz wynik quizu
  static Future<void> saveQuizResult(int correct, int total) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? history = prefs.getStringList(_quizHistoryKey);
    final List<String> newHistory = history ?? [];

    final result = jsonEncode({
      'correct': correct,
      'total': total,
      'date': DateTime.now().toIso8601String(),
    });

    newHistory.add(result);

    // Zachowaj tylko ostatnie 20 wynikow
    if (newHistory.length > 20) {
      newHistory.removeAt(0);
    }

    await prefs.setStringList(_quizHistoryKey, newHistory);
  }

  // Pobierz historie quizow
  static Future<List<Map<String, dynamic>>> getQuizHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? history = prefs.getStringList(_quizHistoryKey);
    if (history == null) return [];

    return history
        .map((e) => jsonDecode(e) as Map<String, dynamic>)
        .toList();
  }

  // Resetuj postepy
  static Future<void> resetProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_knownQuestionsKey);
    await prefs.remove(_unknownQuestionsKey);
    await prefs.remove(_quizHistoryKey);
  }

  // Pobierz statystyki
  static Future<Map<String, int>> getStats() async {
    final known = await getKnownQuestions();
    final unknown = await getUnknownQuestions();
    final history = await getQuizHistory();

    return {
      'known': known.length,
      'unknown': unknown.length,
      'quizzes': history.length,
    };
  }
}
