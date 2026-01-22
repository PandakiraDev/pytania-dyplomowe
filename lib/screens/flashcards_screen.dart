import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';
import '../data/questions_data.dart';
import '../models/question.dart';
import '../services/storage_service.dart';

class FlashcardsScreen extends StatefulWidget {
  final List<int>? filterIds;
  final String? title;
  final String? category;

  const FlashcardsScreen({
    super.key,
    this.filterIds,
    this.title,
    this.category,
  });

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  late List<Question> _questions;
  int _currentIndex = 0;
  Set<int> _knownQuestions = {};
  Set<int> _unknownQuestions = {};
  final GlobalKey<FlipCardState> _cardKey = GlobalKey<FlipCardState>();
  bool _isFlipped = false;
  bool _isAnimating = false;

  @override
  void initState() {
    super.initState();
    _initQuestions();
    _loadProgress();
  }

  void _initQuestions() {
    if (widget.filterIds != null) {
      _questions = allQuestions
          .where((q) => widget.filterIds!.contains(q.id))
          .toList();
    } else if (widget.category != null && widget.category != 'Wszystkie') {
      _questions = allQuestions
          .where((q) => q.category == widget.category)
          .toList();
    } else {
      _questions = List.from(allQuestions);
    }
  }

  Future<void> _loadProgress() async {
    final known = await StorageService.getKnownQuestions();
    final unknown = await StorageService.getUnknownQuestions();
    setState(() {
      _knownQuestions = known;
      _unknownQuestions = unknown;
    });
  }

  Future<void> _nextCard() async {
    if (_currentIndex < _questions.length - 1 && !_isAnimating) {
      await _flipToFrontIfNeeded();
      setState(() {
        _currentIndex++;
      });
    }
  }

  Future<void> _previousCard() async {
    if (_currentIndex > 0 && !_isAnimating) {
      await _flipToFrontIfNeeded();
      setState(() {
        _currentIndex--;
      });
    }
  }

  Future<void> _flipToFrontIfNeeded() async {
    if (_cardKey.currentState?.isFront == false) {
      _isAnimating = true;
      _cardKey.currentState?.toggleCard();
      // Czekaj na zakonczenie animacji (domyslnie 300ms + bufor)
      await Future.delayed(const Duration(milliseconds: 350));
      setState(() {
        _isFlipped = false;
      });
      _isAnimating = false;
    }
  }

  Future<void> _markAsKnown() async {
    if (_isAnimating) return;
    final question = _questions[_currentIndex];
    await StorageService.markAsKnown(question.id);
    setState(() {
      _knownQuestions.add(question.id);
      _unknownQuestions.remove(question.id);
    });
    _showSnackBar('Oznaczono jako opanowane!', Colors.green);
    await _nextCard();
  }

  Future<void> _markAsUnknown() async {
    if (_isAnimating) return;
    final question = _questions[_currentIndex];
    await StorageService.markAsUnknown(question.id);
    setState(() {
      _unknownQuestions.add(question.id);
      _knownQuestions.remove(question.id);
    });
    _showSnackBar('Dodano do powtorki', Colors.orange);
    await _nextCard();
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(milliseconds: 800),
      ),
    );
  }

  Future<void> _shuffleCards() async {
    if (_isAnimating) return;
    await _flipToFrontIfNeeded();
    setState(() {
      _questions.shuffle();
      _currentIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.title ?? 'Fiszki'),
        ),
        body: const Center(
          child: Text(
            'Brak pytan do wyswietlenia',
            style: TextStyle(fontSize: 18),
          ),
        ),
      );
    }

    final question = _questions[_currentIndex];
    final isKnown = _knownQuestions.contains(question.id);
    final isUnknown = _unknownQuestions.contains(question.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title ?? 'Fiszki'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shuffle),
            onPressed: _shuffleCards,
            tooltip: 'Przetasuj',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
        children: [
          // Progress Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Pytanie ${_currentIndex + 1} z ${_questions.length}',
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
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        question.category,
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: (_currentIndex + 1) / _questions.length,
                  backgroundColor: Colors.grey[300],
                  borderRadius: BorderRadius.circular(4),
                ),
                if (isKnown || isUnknown)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          isKnown ? Icons.check_circle : Icons.replay,
                          size: 16,
                          color: isKnown ? Colors.green : Colors.orange,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          isKnown ? 'Opanowane' : 'Do powtorki',
                          style: TextStyle(
                            fontSize: 12,
                            color: isKnown ? Colors.green : Colors.orange,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),

          // Flashcard
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FlipCard(
                key: _cardKey,
                direction: FlipDirection.HORIZONTAL,
                onFlip: () {
                  setState(() {
                    _isFlipped = !_isFlipped;
                  });
                },
                front: _buildCardSide(
                  title: 'Pytanie ${question.id}',
                  content: question.question,
                  isQuestion: true,
                  hint: 'Dotknij, aby zobaczyc odpowiedz',
                ),
                back: _buildCardSide(
                  title: 'Odpowiedz',
                  content: question.answer,
                  isQuestion: false,
                  hint: 'Dotknij, aby wrocic do pytania',
                ),
              ),
            ),
          ),

          // Action Buttons
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _markAsUnknown,
                        icon: const Icon(Icons.close),
                        label: const Text('Nie umiem'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red[400],
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _markAsKnown,
                        icon: const Icon(Icons.check),
                        label: const Text('Umiem'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green[400],
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: _currentIndex > 0 ? _previousCard : null,
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Poprzednie'),
                    ),
                    TextButton.icon(
                      onPressed:
                          _currentIndex < _questions.length - 1 ? _nextCard : null,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Nastepne'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildCardSide({
    required String title,
    required String content,
    required bool isQuestion,
    required String hint,
  }) {
    return Card(
      elevation: 8,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isQuestion
                ? [Colors.blue[400]!, Colors.blue[600]!]
                : [Colors.green[400]!, Colors.green[600]!],
          ),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  content,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    height: 1.5,
                  ),
                  textAlign: isQuestion ? TextAlign.center : TextAlign.left,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.touch_app,
                  size: 16,
                  color: Colors.white.withOpacity(0.7),
                ),
                const SizedBox(width: 4),
                Text(
                  hint,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
