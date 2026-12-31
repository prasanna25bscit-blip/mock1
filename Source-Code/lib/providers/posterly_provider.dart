import 'package:material_ui/material_ui.dart';

import '../core/seed_data.dart';
import '../models/quiz_models.dart';
import '../models/safety_poster.dart';
import '../models/user_progress.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';

class PosterlyController extends ChangeNotifier {
  PosterlyController({StorageService? storage})
      : _storage = storage ?? StorageService();

  final StorageService _storage;
  UserProgress _progress = const UserProgress();
  bool _loaded = false;
  String? _errorMessage;
  ThemeMode _themeMode = ThemeMode.system;
  AppColorPalette _palette = AppColorPalette.oceanBlue;

  UserProgress get progress => _progress;
  bool get isLoaded => _loaded;
  String? get errorMessage => _errorMessage;
  ThemeMode get themeMode => _themeMode;
  AppColorPalette get palette => _palette;

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  void setPalette(AppColorPalette palette) {
    if (_palette == palette) return;
    _palette = palette;
    notifyListeners();
  }

  List<SafetyPoster> get posters => SeedData.posters;
  int get totalPosters => SeedData.posters.length;
  int get learnedCount => _progress.learnedPosterIds.length;
  int get viewedCount => _progress.viewedPosterIds.length;
  double get overallMastery =>
      totalPosters == 0 ? 0 : learnedCount / totalPosters;
  double get readingProgress =>
      totalPosters == 0 ? 0 : viewedCount / totalPosters;

  SafetyPoster get posterOfTheDay {
    final dayIndex = DateTime.now().day % SeedData.posters.length;
    return SeedData.posters[dayIndex];
  }

  Future<void> load() async {
    _errorMessage = null;
    try {
      _progress = await _storage.loadProgress();
    } catch (_) {
      _errorMessage = 'Could not load saved progress. You can continue or retry.';
    }
    _loaded = true;
    notifyListeners();
  }

  bool isLearned(String posterId) =>
      _progress.learnedPosterIds.contains(posterId);

  bool isViewed(String posterId) =>
      _progress.viewedPosterIds.contains(posterId);

  bool isBookmarked(String posterId) =>
      _progress.bookmarkedPosterIds.contains(posterId);

  Future<void> markViewed(String posterId) async {
    if (_progress.viewedPosterIds.contains(posterId)) return;
    final next = Set<String>.from(_progress.viewedPosterIds)..add(posterId);
    _progress = _progress.copyWith(
      viewedPosterIds: next,
      streakDays: _calculateNextStreak(),
      lastActiveDate: DateTime.now(),
    );
    notifyListeners();
    await _storage.saveProgress(_progress);
  }

  double categoryMastery(PosterCategory category) {
    final catPosters = SeedData.postersByCategory(category);
    if (catPosters.isEmpty) return 0;
    final done = catPosters.where((p) => isLearned(p.id)).length;
    return done / catPosters.length;
  }

  QuizAttempt? bestAttemptForCategory(PosterCategory category) {
    final matches =
        _progress.quizHistory.where((a) => a.category == category).toList();
    if (matches.isEmpty) return null;
    matches.sort((a, b) => b.accuracy.compareTo(a.accuracy));
    return matches.first;
  }

  double get averageQuizAccuracy {
    if (_progress.quizHistory.isEmpty) return 0;
    final sum = _progress.quizHistory.fold<double>(
      0,
      (acc, a) => acc + a.accuracy,
    );
    return sum / _progress.quizHistory.length;
  }

  Future<void> toggleLearned(String posterId) async {
    final next = Set<String>.from(_progress.learnedPosterIds);
    if (next.contains(posterId)) {
      next.remove(posterId);
    } else {
      next.add(posterId);
    }
    _progress = _progress.copyWith(
      learnedPosterIds: next,
      streakDays: _calculateNextStreak(),
      lastActiveDate: DateTime.now(),
    );
    notifyListeners();
    await _storage.saveProgress(_progress);
  }

  Future<void> toggleBookmark(String posterId) async {
    final next = Set<String>.from(_progress.bookmarkedPosterIds);
    if (next.contains(posterId)) {
      next.remove(posterId);
    } else {
      next.add(posterId);
    }
    _progress = _progress.copyWith(bookmarkedPosterIds: next);
    notifyListeners();
    await _storage.saveProgress(_progress);
  }

  Future<void> recordQuizAttempt(QuizAttempt attempt) async {
    final nextHistory = <QuizAttempt>[attempt, ..._progress.quizHistory];
    _progress = _progress.copyWith(
      quizHistory: nextHistory,
      streakDays: _calculateNextStreak(),
      lastActiveDate: DateTime.now(),
    );
    notifyListeners();
    await _storage.saveProgress(_progress);
  }

  int _calculateNextStreak() {
    final last = _progress.lastActiveDate;
    final now = DateTime.now();
    if (last == null) return 1;
    final lastDay = DateTime(last.year, last.month, last.day);
    final today = DateTime(now.year, now.month, now.day);
    final diff = today.difference(lastDay).inDays;
    if (diff == 0) return _progress.streakDays == 0 ? 1 : _progress.streakDays;
    if (diff == 1) return _progress.streakDays + 1;
    return 1;
  }
}

class PosterlyScope extends InheritedNotifier<PosterlyController> {
  const PosterlyScope({
    super.key,
    required PosterlyController controller,
    required super.child,
  }) : super(notifier: controller);

  static PosterlyController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<PosterlyScope>();
    assert(scope != null, 'No PosterlyScope found in context.');
    return scope!.notifier!;
  }
}
