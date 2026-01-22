import 'package:flutter/material.dart';
import 'dart:math';
import '../data/questions_data.dart';
import '../models/question.dart';
import '../services/storage_service.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _questionCount = 10;
  String _selectedCategory = 'Wszystkie';
  bool _quizStarted = false;
  List<Question> _quizQuestions = [];
  int _currentIndex = 0;
  int _correctAnswers = 0;
  bool _quizFinished = false;

  // Nowe zmienne dla quizu z wyborem
  List<String> _currentOptions = [];
  String? _selectedAnswer;
  bool _answerRevealed = false;

  void _startQuiz() {
    List<Question> availableQuestions;

    if (_selectedCategory == 'Wszystkie') {
      availableQuestions = List.from(allQuestions);
    } else {
      availableQuestions = allQuestions
          .where((q) => q.category == _selectedCategory)
          .toList();
    }

    availableQuestions.shuffle(Random());

    final count = min(_questionCount, availableQuestions.length);
    _quizQuestions = availableQuestions.take(count).toList();

    setState(() {
      _quizStarted = true;
      _currentIndex = 0;
      _correctAnswers = 0;
      _quizFinished = false;
      _selectedAnswer = null;
      _answerRevealed = false;
      _currentOptions = _quizQuestions[0].getShuffledOptions();
    });
  }

  Future<void> _selectAnswer(String answer) async {
    if (_answerRevealed) return; // Nie można zmieniać odpowiedzi

    final question = _quizQuestions[_currentIndex];
    final isCorrect = answer == question.shortAnswer;

    setState(() {
      _selectedAnswer = answer;
      _answerRevealed = true;
      if (isCorrect) {
        _correctAnswers++;
      }
    });

    // Zapisz postęp
    if (isCorrect) {
      await StorageService.markAsKnown(question.id);
    } else {
      await StorageService.markAsUnknown(question.id);
    }
  }

  void _nextQuestion() {
    if (_currentIndex < _quizQuestions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedAnswer = null;
        _answerRevealed = false;
        _currentOptions = _quizQuestions[_currentIndex].getShuffledOptions();
      });
    } else {
      _finishQuiz();
    }
  }

  Future<void> _finishQuiz() async {
    await StorageService.saveQuizResult(_correctAnswers, _quizQuestions.length);
    setState(() {
      _quizFinished = true;
    });
  }

  void _resetQuiz() {
    setState(() {
      _quizStarted = false;
      _quizFinished = false;
      _quizQuestions = [];
      _currentIndex = 0;
      _correctAnswers = 0;
      _selectedAnswer = null;
      _answerRevealed = false;
      _currentOptions = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
        actions: [
          if (_quizStarted && !_quizFinished)
            TextButton(
              onPressed: _resetQuiz,
              child: const Text(
                'Zakoncz',
                style: TextStyle(color: Colors.white),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: _quizFinished
            ? _buildResultScreen()
            : _quizStarted
                ? _buildQuizScreen()
                : _buildSetupScreen(),
      ),
    );
  }

  Widget _buildSetupScreen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(
            Icons.quiz,
            size: 80,
            color: Colors.green,
          ),
          const SizedBox(height: 24),
          const Text(
            'Ustawienia quizu',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),

          // Liczba pytan
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Liczba pytan',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Slider(
                    value: _questionCount.toDouble(),
                    min: 5,
                    max: 50,
                    divisions: 9,
                    label: _questionCount.toString(),
                    onChanged: (value) {
                      setState(() {
                        _questionCount = value.toInt();
                      });
                    },
                  ),
                  Text(
                    '$_questionCount pytan',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Kategoria
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Kategoria',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: _selectedCategory,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    items: categories.map((category) {
                      final count = category == 'Wszystkie'
                          ? allQuestions.length
                          : allQuestions
                              .where((q) => q.category == category)
                              .length;
                      return DropdownMenuItem(
                        value: category,
                        child: Text('$category ($count)'),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedCategory = value!;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),

          ElevatedButton.icon(
            onPressed: _startQuiz,
            icon: const Icon(Icons.play_arrow),
            label: const Text('Rozpocznij quiz'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizScreen() {
    final question = _quizQuestions[_currentIndex];
    final labels = ['A', 'B', 'C', 'D'];

    return Column(
      children: [
        // Progress
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Pytanie ${_currentIndex + 1} z ${_quizQuestions.length}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Poprawne: $_correctAnswers',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.green[700],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: (_currentIndex + 1) / _quizQuestions.length,
                backgroundColor: Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          ),
        ),

        // Question Card
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Card(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Pytanie ${question.id} - ${question.category}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onPrimaryContainer,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          question.question,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Options (A, B, C, D)
                ...List.generate(_currentOptions.length, (index) {
                  final option = _currentOptions[index];
                  final isSelected = _selectedAnswer == option;
                  final isCorrect = option == question.shortAnswer;

                  Color? backgroundColor;
                  Color? borderColor;
                  Color textColor = Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;

                  if (_answerRevealed) {
                    if (isCorrect) {
                      backgroundColor = Colors.green[100];
                      borderColor = Colors.green;
                      textColor = Colors.green[800]!;
                    } else if (isSelected && !isCorrect) {
                      backgroundColor = Colors.red[100];
                      borderColor = Colors.red;
                      textColor = Colors.red[800]!;
                    }
                  } else if (isSelected) {
                    borderColor = Theme.of(context).colorScheme.primary;
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: InkWell(
                      onTap: _answerRevealed ? null : () => _selectAnswer(option),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: backgroundColor ?? Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: borderColor ?? Colors.grey[300]!,
                            width: borderColor != null ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: _answerRevealed && isCorrect
                                    ? Colors.green
                                    : (_answerRevealed && isSelected && !isCorrect)
                                        ? Colors.red
                                        : Theme.of(context).colorScheme.primaryContainer,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: _answerRevealed && isCorrect
                                    ? const Icon(Icons.check, color: Colors.white, size: 18)
                                    : (_answerRevealed && isSelected && !isCorrect)
                                        ? const Icon(Icons.close, color: Colors.white, size: 18)
                                        : Text(
                                            labels[index],
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Theme.of(context).colorScheme.onPrimaryContainer,
                                            ),
                                          ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                option,
                                style: TextStyle(
                                  fontSize: 15,
                                  color: textColor,
                                  fontWeight: isSelected || (_answerRevealed && isCorrect)
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),

                // Wyświetl pełną odpowiedź po wyborze
                if (_answerRevealed)
                  Card(
                    color: Colors.blue[50],
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.info_outline, color: Colors.blue[700], size: 20),
                              const SizedBox(width: 8),
                              Text(
                                'Szczegolowa odpowiedz',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.blue[700],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            question.answer,
                            style: TextStyle(
                              fontSize: 13,
                              height: 1.5,
                              color: Colors.blue[900],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),

        // Next Button (tylko po wyborze odpowiedzi)
        if (_answerRevealed)
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _nextQuestion,
                icon: Icon(
                  _currentIndex < _quizQuestions.length - 1
                      ? Icons.arrow_forward
                      : Icons.done_all,
                ),
                label: Text(
                  _currentIndex < _quizQuestions.length - 1
                      ? 'Nastepne pytanie'
                      : 'Zakoncz quiz',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildResultScreen() {
    final percentage = (_correctAnswers / _quizQuestions.length * 100).toInt();
    final passed = percentage >= 60;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              passed ? Icons.emoji_events : Icons.sentiment_dissatisfied,
              size: 100,
              color: passed ? Colors.amber : Colors.grey,
            ),
            const SizedBox(height: 24),
            Text(
              passed ? 'Gratulacje!' : 'Nie poddawaj sie!',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Twoj wynik:',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$_correctAnswers / ${_quizQuestions.length}',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '$percentage%',
              style: TextStyle(
                fontSize: 24,
                color: passed ? Colors.green : Colors.red,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 32),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildResultRow(
                      'Poprawne odpowiedzi',
                      _correctAnswers.toString(),
                      Colors.green,
                    ),
                    const Divider(),
                    _buildResultRow(
                      'Niepoprawne odpowiedzi',
                      (_quizQuestions.length - _correctAnswers).toString(),
                      Colors.red,
                    ),
                    const Divider(),
                    _buildResultRow(
                      'Procent poprawnych',
                      '$percentage%',
                      passed ? Colors.green : Colors.orange,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.home),
                    label: const Text('Menu glowne'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _resetQuiz,
                    icon: const Icon(Icons.replay),
                    label: const Text('Nowy quiz'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 14),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
