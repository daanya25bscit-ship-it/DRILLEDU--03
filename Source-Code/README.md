# DrillEdu

## 1. Application Name
**DrillEdu** — *Learn the drill. Stay safe.*

## 2. Application ID
`com.drilledu.drilledu` (from `android/app/build.gradle.kts`)

## 3. Application Features
- **Local Sample Login & Offline Session**: Hardcoded demo credentials (`trainee@drilledu.local` / `drill123`) with `shared_preferences` JSON session persistence (no backend or Firebase required).
- **6 School Safety Drill Topics**: Fire Drill, Earthquake Drill, Lockdown, Evacuation, Medical Emergency, and Severe Weather — each with summary, prevention, readiness steps, actions, examples, key points, and references.
- **Interactive MCQ Quizzes**: Topic quizzes with 4 options per question, `"Question X of Y"` progress indicator, green/red feedback with explanations, score recording, results summary, Retry, and Back actions.
- **Quick Reference View**: Compact checklist of immediate action steps and key reminders for fast review during drills.
- **Bookmarks, Progress & Filtering**: Star bookmarks, `Completed` / `In Progress` / `Not Started` badges, grouped sections (`Continue Learning`, `Not Started`, `Completed`), summary count chips, search, category/status filter chips, pull-to-refresh, and empty states.
- **Safety-Focused Theme & Polish**: Navy, orange, red, and green Material 3 palette, reusable `AppTextInput`, `AppButton` (44px), and `StatusBadge` components, portrait orientation lock, and no debug banner.

## 4. End Users
- **Students & Trainees**: Learn step-by-step emergency drill procedures and test readiness through quick quizzes.
- **Teachers & School Staff**: Review standardized classroom actions and use Quick Reference cards during drills.
- **School Safety Coordinators**: Support consistent campus-wide emergency preparedness without requiring network access.

## 5. Technical Flow
```text
WelcomeScreen
  ├─ Explore ──► TopicListScreen
  └─ Login ────► LoginScreen (local sample auth) ──► TopicListScreen
                                                          │
                                                          ├─ Search / Filter / Bookmark
                                                          ├─ Logout ──► WelcomeScreen
                                                          ▼
                                                  TopicDetailScreen
                                                    ├─ Test Knowledge ──► QuizScreen (results, Retry/Back)
                                                    └─ Quick Reference ──► QuickReferenceScreen
```

- **State Management**: `AppState` (`ChangeNotifier`) manages bookmarks, best scores, user session, and topic status helpers (`progress_utils.dart`).
- **Local Persistence**: `LocalStorageService` reads and writes JSON payloads to `shared_preferences` with graceful error handling.
- **Quality & Testing**: Verified with `flutter analyze`, `dart format lib test`, and unit tests in `test/progress_utils_test.dart`.
