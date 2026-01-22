import 'package:flutter/material.dart';
import '../data/questions_data.dart';
import '../models/question.dart';
import '../services/storage_service.dart';
import 'flashcards_screen.dart';

class QuestionsListScreen extends StatefulWidget {
  const QuestionsListScreen({super.key});

  @override
  State<QuestionsListScreen> createState() => _QuestionsListScreenState();
}

class _QuestionsListScreenState extends State<QuestionsListScreen> {
  String _selectedCategory = 'Wszystkie';
  String _selectedFilter = 'Wszystkie';
  Set<int> _knownQuestions = {};
  Set<int> _unknownQuestions = {};
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final known = await StorageService.getKnownQuestions();
    final unknown = await StorageService.getUnknownQuestions();
    setState(() {
      _knownQuestions = known;
      _unknownQuestions = unknown;
    });
  }

  List<Question> get _filteredQuestions {
    List<Question> questions = allQuestions;

    // Filtruj wg kategorii
    if (_selectedCategory != 'Wszystkie') {
      questions = questions
          .where((q) => q.category == _selectedCategory)
          .toList();
    }

    // Filtruj wg statusu
    if (_selectedFilter == 'Opanowane') {
      questions = questions
          .where((q) => _knownQuestions.contains(q.id))
          .toList();
    } else if (_selectedFilter == 'Do powtorki') {
      questions = questions
          .where((q) => _unknownQuestions.contains(q.id))
          .toList();
    } else if (_selectedFilter == 'Nieprzejrzane') {
      questions = questions
          .where((q) =>
              !_knownQuestions.contains(q.id) &&
              !_unknownQuestions.contains(q.id))
          .toList();
    }

    // Filtruj wg wyszukiwania
    if (_searchQuery.isNotEmpty) {
      questions = questions
          .where((q) =>
              q.question.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              q.id.toString().contains(_searchQuery))
          .toList();
    }

    return questions;
  }

  @override
  Widget build(BuildContext context) {
    final questions = _filteredQuestions;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista pytan'),
        actions: [
          if (questions.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.play_arrow),
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FlashcardsScreen(
                      filterIds: questions.map((q) => q.id).toList(),
                      title: 'Wybrane pytania',
                    ),
                  ),
                );
                _loadProgress();
              },
              tooltip: 'Ucz sie wybranych',
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Szukaj pytania...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),

          // Filters
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                // Kategoria
                DropdownButton<String>(
                  value: _selectedCategory,
                  underline: const SizedBox(),
                  borderRadius: BorderRadius.circular(12),
                  items: categories.map((category) {
                    return DropdownMenuItem(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedCategory = value!;
                    });
                  },
                ),
                const SizedBox(width: 16),

                // Status
                DropdownButton<String>(
                  value: _selectedFilter,
                  underline: const SizedBox(),
                  borderRadius: BorderRadius.circular(12),
                  items: const [
                    DropdownMenuItem(
                      value: 'Wszystkie',
                      child: Text('Wszystkie'),
                    ),
                    DropdownMenuItem(
                      value: 'Opanowane',
                      child: Text('Opanowane'),
                    ),
                    DropdownMenuItem(
                      value: 'Do powtorki',
                      child: Text('Do powtorki'),
                    ),
                    DropdownMenuItem(
                      value: 'Nieprzejrzane',
                      child: Text('Nieprzejrzane'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedFilter = value!;
                    });
                  },
                ),
              ],
            ),
          ),

          // Results count
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Text(
                  'Znaleziono: ${questions.length} pytan',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),

          // Questions List
          Expanded(
            child: questions.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Brak pytan spelniajacych kryteria',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: questions.length,
                    itemBuilder: (context, index) {
                      final question = questions[index];
                      final isKnown = _knownQuestions.contains(question.id);
                      final isUnknown = _unknownQuestions.contains(question.id);

                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => FlashcardsScreen(
                                  filterIds: [question.id],
                                  title: 'Pytanie ${question.id}',
                                ),
                              ),
                            );
                            _loadProgress();
                          },
                          leading: CircleAvatar(
                            backgroundColor: isKnown
                                ? Colors.green[100]
                                : isUnknown
                                    ? Colors.orange[100]
                                    : Colors.grey[200],
                            child: Text(
                              '${question.id}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: isKnown
                                    ? Colors.green[700]
                                    : isUnknown
                                        ? Colors.orange[700]
                                        : Colors.grey[700],
                              ),
                            ),
                          ),
                          title: Text(
                            question.question,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 14),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .primaryContainer,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    question.category,
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimaryContainer,
                                    ),
                                  ),
                                ),
                                if (isKnown || isUnknown) ...[
                                  const SizedBox(width: 8),
                                  Icon(
                                    isKnown ? Icons.check_circle : Icons.replay,
                                    size: 14,
                                    color: isKnown ? Colors.green : Colors.orange,
                                  ),
                                ],
                              ],
                            ),
                          ),
                          trailing: const Icon(Icons.chevron_right),
                        ),
                      );
                    },
                  ),
          ),
          ],
        ),
      ),
    );
  }
}
