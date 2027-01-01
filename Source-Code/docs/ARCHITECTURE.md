# DrillEdu Architecture

DrillEdu follows a lightweight offline-first Flutter architecture:

- `lib/models/` — immutable data models (`DrillTopic`, `QuizQuestion`, `UserProfile`).
- `lib/data/` — static sample safety drill topics and MCQ quiz questions.
- `lib/services/` — `LocalAuthService` (demo credentials) and `LocalStorageService` (`shared_preferences` JSON persistence).
- `lib/state/` — `AppState` (`ChangeNotifier`) coordinating session, bookmarks, and scores.
- `lib/utils/` — pure progress and score calculation helpers.
- `lib/widgets/` — reusable UI components (`AppTextInput`, `AppButton`, `StatusBadge`).
- `lib/screens/` — feature screens (`WelcomeScreen`, `LoginScreen`, `TopicListScreen`, `TopicDetailScreen`, `QuizScreen`, `QuickReferenceScreen`).
