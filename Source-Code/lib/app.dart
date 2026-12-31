import 'package:material_ui/material_ui.dart';

import 'models/safety_poster.dart';
import 'providers/posterly_provider.dart';
import 'screens/dashboard_screen.dart';
import 'screens/library_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/quiz_hub_screen.dart';
import 'theme/app_theme.dart';

class PosterlyApp extends StatefulWidget {
  const PosterlyApp({super.key, this.controller});

  final PosterlyController? controller;

  @override
  State<PosterlyApp> createState() => _PosterlyAppState();
}

class _PosterlyAppState extends State<PosterlyApp> {
  late final PosterlyController _controller;
  int _selectedIndex = 0;
  PosterCategory? _libraryCategory;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? (PosterlyController()..load());
  }

  void _openLibrary(PosterCategory? category) {
    setState(() {
      _libraryCategory = category;
      _selectedIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(
        onOpenLibrary: _openLibrary,
        onOpenQuizzes: () => setState(() => _selectedIndex = 2),
      ),
      LibraryScreen(initialCategory: _libraryCategory),
      const QuizHubScreen(),
      const ProgressScreen(),
    ];

    return PosterlyScope(
      controller: _controller,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return MaterialApp(
            title: 'Posterly',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightFor(_controller.palette),
            darkTheme: AppTheme.darkFor(_controller.palette),
            themeMode: _controller.themeMode,
            home: Scaffold(
              body: IndexedStack(index: _selectedIndex, children: destinations),
              bottomNavigationBar: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) =>
                    setState(() => _selectedIndex = index),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home_rounded),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.menu_book_outlined),
                    selectedIcon: Icon(Icons.menu_book_rounded),
                    label: 'Library',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.quiz_outlined),
                    selectedIcon: Icon(Icons.quiz_rounded),
                    label: 'Quiz',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.bookmark_outline_rounded),
                    selectedIcon: Icon(Icons.bookmark_rounded),
                    label: 'Saved',
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
