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

  static void openReference(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        settings: const RouteSettings(name: reference),
        builder: (_) => const ReferenceScreen(),
      ),
    );
  }

  static void openPosterDetail(BuildContext context, SafetyPoster poster) {
    Navigator.of(context).push(
      MaterialPageRoute(
        settings: const RouteSettings(name: posterDetail),
        builder: (_) => PosterDetailScreen(poster: poster),
      ),
    );
  }

  static void openQuizSession(
    BuildContext context, {
    PosterCategory? category,
    bool replace = false,
  }) {
    final route = MaterialPageRoute(
      settings: const RouteSettings(name: quizSession),
      builder: (_) => QuizScreen(category: category),
    );
    if (replace) {
      Navigator.of(context).pushReplacement(route);
    } else {
      Navigator.of(context).push(route);
    }
  }

  static void openQuizResult(BuildContext context, QuizAttempt attempt) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        settings: const RouteSettings(name: quizResult),
        builder: (_) => QuizResultScreen(attempt: attempt),
      ),
    );
  }
}
