# Posterly

> **Application ID:** `com.examples.posterly`  
> **Platform:** Android (Flutter / Material 3)  
> **Latest Release:** `v1.0.0` — `apk/Posterly.apk` & `apk/Posterly.aab`  
> **Status:** Completed (offline-first Flutter app)

---

## Description

**Posterly** is an offline-first office Flutter application that teaches employees how to recognize, understand, and act on workplace safety posters. It covers fire evacuation, electrical hazards, ergonomics, emergency exits, severe weather, first aid awareness, and mandatory office rules. Employees can browse searchable poster guides, review step-by-step preparation and response checklists, bookmark important topics, track reading progress, and reinforce knowledge with multiple-choice quizzes.

---

## Target End Users

- **Office Employees:** Quickly learn everyday workplace safety signs and emergency steps.
- **New Hires / Onboarding Teams:** Use Posterly as a self-paced safety awareness companion.
- **Floor Wardens & First Aiders:** Share concise, consistent offline safety references during drills.
- **Visitors & Contractors:** Understand mandatory office badges, exit routes, and emergency contacts.

---

## Key Features

- **Welcoming Dashboard (`Home`):** Greeting header, daily learning streak chip, overall mastery & reading progress bars, Featured Safety Topics carousel, Poster of the Day, and shortcuts to **Library**, **Quiz**, and **About & Preferences**.
- **Searchable Safety Library (`Library`):** Live keyword search with clear button, horizontal category filter chips, accessible `Semantics`-annotated cards showing title, category, sign type, and summary, plus a reset-filters empty state.
- **Detailed Topic Screen (`PosterDetailScreen`):** Displays sign color meaning, **Explanation**, **Preparation Steps**, numbered **Response Guidance**, and an **Office Example** (Do vs. Avoid), along with Bookmark, Mark as Learned, Take Quiz, and Next Poster actions.
- **Interactive Quiz Engine (`Quiz`):** Random 5-question quiz and category-specific quizzes using bundled questions, instant correct/incorrect highlighting, explicit correct answer + explanation feedback, final score, missed topic links, and **Retry Quiz**.
- **Bookmarks & Progress (`Saved`):** Displays per-category mastery bars, bookmarked topics with one-tap removal (`SnackBar` confirmation), and recent quiz history.
- **Offline Safety Reference (`ReferenceScreen`):** Expandable topic-grouped quick reference guides available with zero network connectivity.
- **Bundled JSON Content:** `assets/data/safety_content.json` for Fire Evacuation, Severe Weather, First Aid Awareness, and Emergency Contacts.
- **Material 3 Themes & Accessibility:** Full Light, Dark, and System theme switching (`AboutScreen`), semantic safety-sign palette, `AppSpacing` / `AppRadius` tokens, ≥ 48×48dp touch targets, and screen-reader labels.
- **Local Persistence & Error Handling:** `SharedPreferences` JSON storage for learned, viewed, bookmarked, streak, and quiz history data, plus `ErrorStateView` retry guards for invalid/empty content.

---

## Technical Flow

```text
main.dart → PosterlyApp (PosterlyScope + AnimatedBuilder for ThemeMode)
  └── Bottom NavigationBar (IndexedStack)
        ├── Home     → DashboardScreen
        │                ├── Push → AboutScreen (System / Light / Dark ThemeMode)
        │                └── Push → PosterDetailScreen (marks viewed automatically)
        ├── Library  → LibraryScreen (live search + category FilterChips)
        │                └── Push → PosterDetailScreen
        ├── Quiz     → QuizHubScreen
        │                └── Push → QuizScreen
        │                            └── Replace → QuizResultScreen
        │                                            └── Push → PosterDetailScreen
        └── Saved    → ProgressScreen (category mastery, bookmarks, quiz history)
                         └── Push → PosterDetailScreen
```

- **State Management:** `PosterlyController` (`ChangeNotifier`) exposed via `PosterlyScope` (`InheritedNotifier`).
- **Persistence:** `StorageService` serializes `UserProgress` (`learnedPosterIds`, `viewedPosterIds`, `bookmarkedPosterIds`, `quizHistory`, `streakDays`, `lastActiveDate`) to `SharedPreferences`.
- **Navigation:** Centralized `_fadeSlideRoute` transitions in `lib/routes/app_routes.dart`.

---

## Project Structure

```text
Source-Code/
├── assets/data/safety_content.json   # Bundled JSON topics & emergency contacts
├── lib/
│   ├── main.dart                     # App entry point
│   ├── app.dart                      # ThemeMode & 4-tab NavigationBar shell
│   ├── core/seed_data.dart           # Seeded safety posters & quiz bank
│   ├── data/poster_data.dart         # Data module re-export
│   ├── models/                       # SafetyPoster, SafetyTopic, QuizQuestion, UserProgress
│   ├── providers/                    # PosterlyController & PosterlyScope
│   ├── routes/app_routes.dart        # Fade-slide route helpers
│   ├── screens/                      # Dashboard, Library, Detail, Quiz, Saved, Reference, About
│   ├── services/storage_service.dart # SharedPreferences JSON persistence
│   ├── theme/app_theme.dart          # Material 3 light/dark themes, AppSpacing, AppRadius
│   └── widgets/                      # PosterCard, SignBadge, ErrorStateView
└── test/
    ├── widget_test.dart              # Seed data & tab smoke tests
    ├── posterly_features_test.dart   # Serialization, bookmark, progress & scoring tests
    └── posterly_widget_flows_test.dart # Navigation, search, detail & quiz flow tests
```

---

## Testing & Release Build

Run inside `Source-Code/`:

```powershell
flutter analyze
flutter test
flutter build apk --release
flutter build appbundle --release
```

Copy outputs into `apk/`:
- `apk/Posterly.apk` (from `build/app/outputs/flutter-apk/app-release.apk`)
- `apk/Posterly.aab` (from `build/app/outputs/bundle/release/app-release.aab`)
