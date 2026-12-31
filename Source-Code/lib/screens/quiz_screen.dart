import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../core/seed_data.dart';
import '../models/quiz_models.dart';
import '../models/safety_poster.dart';
import '../providers/posterly_provider.dart';
import '../routes/app_routes.dart';
import '../widgets/error_state_view.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    this.category,
  });

  final PosterCategory? category;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late final List<QuizQuestion> _questions;
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  final List<String> _missedPosterIds = [];

  @override
  void initState() {
    super.initState();
    final pool = SeedData.questionsByCategory(widget.category);
    pool.shuffle(Random());
    _questions = widget.category == null ? pool.take(5).toList() : pool;
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final question = _questions[_currentIndex];
    setState(() {
      _selectedOption = index;
      if (index == question.correctOptionIndex) {
        _score++;
      } else {
        if (!_missedPosterIds.contains(question.posterId)) {
          _missedPosterIds.add(question.posterId);
        }
      }
    });
  }

  Future<void> _next() async {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
      return;
    }

    final attempt = QuizAttempt(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      category: widget.category,
      score: _score,
      totalQuestions: _questions.length,
      completedAt: DateTime.now(),
      missedPosterIds: List<String>.from(_missedPosterIds),
    );

    final controller = PosterlyScope.of(context);
    await controller.recordQuizAttempt(attempt);
    if (!mounted) return;
    AppRoutes.openQuizResult(context, attempt);
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.category?.label ?? 'Random Safety Quiz'),
        ),
        body: ErrorStateView(
          title: 'Quiz content unavailable',
          message:
              'No valid questions were found for this topic. Try again or go back to pick another category.',
          retryLabel: 'Go Back',
          onRetry: () => Navigator.of(context).pop(),
        ),
      );
    }

    final theme = Theme.of(context);
    final question = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category?.label ?? 'Random Safety Quiz'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question ${_currentIndex + 1} of ${_questions.length}',
                style: theme.textTheme.labelLarge,
              ),
              Text(
                'Score: $_score',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(value: progress, minHeight: 6),
          ),
          const SizedBox(height: 20),
          Text(
            question.prompt,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 18),
          ...List.generate(question.options.length, (index) {
            final isAnswered = _selectedOption != null;
            final isSelected = _selectedOption == index;
            final isCorrect = index == question.correctOptionIndex;

            Color? borderColor;
            Color? bgColor;
            if (isAnswered) {
              if (isCorrect) {
                borderColor = Colors.green.shade600;
                bgColor = Colors.green.withValues(alpha: 0.12);
              } else if (isSelected) {
                borderColor = Colors.red.shade600;
                bgColor = Colors.red.withValues(alpha: 0.12);
              }
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                color: bgColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(
                    color: borderColor ?? theme.dividerColor.withValues(alpha: 0.4),
                    width: isAnswered && (isCorrect || isSelected) ? 2 : 1,
                  ),
                ),
                child: ListTile(
                  title: Text(question.options[index]),
                  onTap: () => _selectOption(index),
                  trailing: !isAnswered
                      ? null
                      : isCorrect
                          ? Icon(Icons.check_circle_rounded, color: Colors.green.shade600)
                          : isSelected
                              ? Icon(Icons.cancel_rounded, color: Colors.red.shade600)
                              : null,
                ),
              ),
            );
          }),
          if (_selectedOption != null) ...[
            const SizedBox(height: 8),
            Card(
              color: theme.colorScheme.surfaceContainerHighest,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _selectedOption == question.correctOptionIndex
                              ? Icons.check_circle_rounded
                              : Icons.info_rounded,
                          size: 18,
                          color: _selectedOption == question.correctOptionIndex
                              ? Colors.green.shade600
                              : theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _selectedOption == question.correctOptionIndex
                              ? 'Correct!'
                              : 'Incorrect',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Correct answer: ${question.options[question.correctOptionIndex]}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(question.explanation),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _next,
              child: Text(
                _currentIndex < _questions.length - 1
                    ? 'Next Question'
                    : 'View Results',
              ),
            ),
          ],
        ],
      ),
    );
  }
}
