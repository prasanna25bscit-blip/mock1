import 'package:material_ui/material_ui.dart';

import '../models/safety_poster.dart';
import '../models/quiz_models.dart';
import '../screens/poster_detail_screen.dart';
import '../screens/quiz_result_screen.dart';
import '../screens/quiz_screen.dart';
import '../screens/reference_screen.dart';

class AppRoutes {
  static const String posterDetail = '/poster-detail';
  static const String quizSession = '/quiz-session';
  static const String quizResult = '/quiz-result';
  static const String reference = '/reference';

  static Route<T> _fadeSlideRoute<T>({
    required String name,
    required Widget page,
  }) {
    return PageRouteBuilder<T>(
      settings: RouteSettings(name: name),
      transitionDuration: const Duration(milliseconds: 220),
      reverseTransitionDuration: const Duration(milliseconds: 180),
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: (_, animation, _, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.04, 0),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  static void openReference(BuildContext context) {
    Navigator.of(context).push(
      _fadeSlideRoute(name: reference, page: const ReferenceScreen()),
    );
  }

  static void openPosterDetail(BuildContext context, SafetyPoster poster) {
    Navigator.of(context).push(
      _fadeSlideRoute(
        name: posterDetail,
        page: PosterDetailScreen(poster: poster),
      ),
    );
  }

  static void openQuizSession(
    BuildContext context, {
    PosterCategory? category,
    bool replace = false,
  }) {
    final route = _fadeSlideRoute(
      name: quizSession,
      page: QuizScreen(category: category),
    );
    if (replace) {
      Navigator.of(context).pushReplacement(route);
    } else {
      Navigator.of(context).push(route);
    }
  }

  static void openQuizResult(BuildContext context, QuizAttempt attempt) {
    Navigator.of(context).pushReplacement(
      _fadeSlideRoute(
        name: quizResult,
        page: QuizResultScreen(attempt: attempt),
      ),
    );
  }
}
