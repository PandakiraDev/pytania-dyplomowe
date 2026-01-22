import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../data/questions_data.dart';
import '../services/storage_service.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  int _knownCount = 0;
  int _unknownCount = 0;
  int _notReviewedCount = 0;
  List<Map<String, dynamic>> _quizHistory = [];
  Map<String, Map<String, int>> _categoryStats = {};

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    final known = await StorageService.getKnownQuestions();
    final unknown = await StorageService.getUnknownQuestions();
    final history = await StorageService.getQuizHistory();

    // Statystyki kategorii
    final categoryStats = <String, Map<String, int>>{};
    for (final category in categories) {
      if (category == 'Wszystkie') continue;

      final categoryQuestions = allQuestions
          .where((q) => q.category == category)
          .toList();

      int categoryKnown = 0;
      int categoryUnknown = 0;

      for (final q in categoryQuestions) {
        if (known.contains(q.id)) categoryKnown++;
        if (unknown.contains(q.id)) categoryUnknown++;
      }

      categoryStats[category] = {
        'total': categoryQuestions.length,
        'known': categoryKnown,
        'unknown': categoryUnknown,
      };
    }

    setState(() {
      _knownCount = known.length;
      _unknownCount = unknown.length;
      _notReviewedCount = allQuestions.length - known.length - unknown.length;
      _quizHistory = history.reversed.toList();
      _categoryStats = categoryStats;
    });
  }

  @override
  Widget build(BuildContext context) {
    final totalQuestions = allQuestions.length;
    final knownPercent = totalQuestions > 0 ? _knownCount / totalQuestions : 0.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Statystyki'),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadStats,
          child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Overall Progress Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const Text(
                        'Ogolny postep',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 24),
                      CircularPercentIndicator(
                        radius: 70,
                        lineWidth: 10,
                        percent: knownPercent,
                        center: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${(knownPercent * 100).toInt()}%',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              'opanowane',
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                        progressColor: Colors.green,
                        backgroundColor: Colors.grey[300]!,
                        circularStrokeCap: CircularStrokeCap.round,
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatItem(
                            'Opanowane',
                            _knownCount.toString(),
                            Colors.green,
                            Icons.check_circle,
                          ),
                          _buildStatItem(
                            'Do powtorki',
                            _unknownCount.toString(),
                            Colors.orange,
                            Icons.replay,
                          ),
                          _buildStatItem(
                            'Nieprzejrzane',
                            _notReviewedCount.toString(),
                            Colors.grey,
                            Icons.help_outline,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Category Stats
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Postep wg kategorii',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ..._categoryStats.entries.map((entry) {
                        final category = entry.key;
                        final stats = entry.value;
                        final total = stats['total']!;
                        final known = stats['known']!;
                        final progress = total > 0 ? known / total : 0.0;

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      category,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '$known / $total',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              LinearProgressIndicator(
                                value: progress,
                                backgroundColor: Colors.grey[300],
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  _getProgressColor(progress),
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Quiz History
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Historia quizow',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '${_quizHistory.length} quizow',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if (_quizHistory.isEmpty)
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.quiz_outlined,
                                  size: 48,
                                  color: Colors.grey[400],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Brak historii quizow',
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _quizHistory.length > 10
                              ? 10
                              : _quizHistory.length,
                          separatorBuilder: (context, index) => const Divider(),
                          itemBuilder: (context, index) {
                            final quiz = _quizHistory[index];
                            final correct = quiz['correct'] as int;
                            final total = quiz['total'] as int;
                            final percentage = (correct / total * 100).toInt();
                            final date = DateTime.parse(quiz['date'] as String);
                            final dateStr = '${date.day}.${date.month}.${date.year}';

                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: CircleAvatar(
                                backgroundColor: percentage >= 60
                                    ? Colors.green[100]
                                    : Colors.red[100],
                                child: Text(
                                  '$percentage%',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: percentage >= 60
                                        ? Colors.green[700]
                                        : Colors.red[700],
                                  ),
                                ),
                              ),
                              title: Text('$correct / $total poprawnych'),
                              subtitle: Text(dateStr),
                              trailing: Icon(
                                percentage >= 60
                                    ? Icons.check_circle
                                    : Icons.cancel,
                                color: percentage >= 60
                                    ? Colors.green
                                    : Colors.red,
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        ),
      ),
    );
  }

  Widget _buildStatItem(
    String label,
    String value,
    Color color,
    IconData icon,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Color _getProgressColor(double progress) {
    if (progress >= 0.8) return Colors.green;
    if (progress >= 0.5) return Colors.orange;
    return Colors.red;
  }
}
