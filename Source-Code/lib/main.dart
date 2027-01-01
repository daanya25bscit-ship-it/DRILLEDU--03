import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'models/drill_topic.dart';
import 'screens/login_screen.dart';
import 'screens/quick_reference_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/topic_detail_screen.dart';
import 'screens/topic_list_screen.dart';
import 'screens/welcome_screen.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(const DrillEduApp());
}

class DrillEduApp extends StatefulWidget {
  const DrillEduApp({super.key});

  @override
  State<DrillEduApp> createState() => _DrillEduAppState();
}

class _DrillEduAppState extends State<DrillEduApp> {
  final AppState _appState = AppState();
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();
    _appState.initialize();
  }

  void _openTopicList({bool replaceAll = false}) {
    final route = MaterialPageRoute<void>(
      builder: (context) => Stack(
        children: [
          TopicListScreen(
            appState: _appState,
            onTopicSelected: (topic) => _openTopicDetail(context, topic),
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 4,
            right: 4,
            child: IconButton(
              tooltip: 'Logout',
              icon: const Icon(Icons.logout, color: Colors.white),
              onPressed: _handleLogout,
            ),
          ),
        ],
      ),
    );

    final nav = _navigatorKey.currentState;
    if (nav == null) return;
    if (replaceAll) {
      nav.pushAndRemoveUntil(route, (_) => false);
    } else {
      nav.push(route);
    }
  }

  void _openLogin() {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(
        builder: (_) => LoginScreen(
          appState: _appState,
          onLoginSuccess: () => _openTopicList(replaceAll: true),
        ),
      ),
    );
  }

  void _openTopicDetail(BuildContext context, DrillTopic topic) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (detailContext) => TopicDetailScreen(
          topic: topic,
          appState: _appState,
          onStartQuiz: () {
            Navigator.of(detailContext).push(
              MaterialPageRoute<void>(
                builder: (_) => QuizScreen(
                  topic: topic,
                  appState: _appState,
                ),
              ),
            );
          },
          onOpenQuickRef: () {
            Navigator.of(detailContext).push(
              MaterialPageRoute<void>(
                builder: (_) => QuickReferenceScreen(topic: topic),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _handleLogout() async {
    await _appState.logout();
    _navigatorKey.currentState?.pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (_) => WelcomeScreen(
          onLogin: _openLogin,
          onExplore: _openTopicList,
        ),
      ),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DrillEdu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      navigatorKey: _navigatorKey,
      home: AnimatedBuilder(
        animation: _appState,
        builder: (context, _) {
          if (!_appState.isInitialized) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (_appState.isLoggedIn) {
            return Stack(
              children: [
                TopicListScreen(
                  appState: _appState,
                  onTopicSelected: (topic) => _openTopicDetail(context, topic),
                ),
                Positioned(
                  top: MediaQuery.of(context).padding.top + 4,
                  right: 4,
                  child: IconButton(
                    tooltip: 'Logout',
                    icon: const Icon(Icons.logout, color: Colors.white),
                    onPressed: _handleLogout,
                  ),
                ),
              ],
            );
          }

          return WelcomeScreen(
            onLogin: _openLogin,
            onExplore: _openTopicList,
          );
        },
      ),
    );
  }
}
