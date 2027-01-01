import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:drilledu/models/user_profile.dart';
import 'package:drilledu/services/local_storage_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('persists and reloads bookmarks, scores, and session', () async {
    final service = LocalStorageService();
    await service.saveBookmarks({'fire_drill', 'lockdown'});
    await service.saveBestScores({'fire_drill': 95});
    final user = UserProfile.defaultProfile();
    await service.saveSession(isLoggedIn: true, user: user);

    expect(await service.loadBookmarks(), {'fire_drill', 'lockdown'});
    expect(await service.loadBestScores(), {'fire_drill': 95});

    final session = await service.loadSession();
    expect(session.isLoggedIn, isTrue);
    expect(session.user?.id, user.id);

    await service.clearSession();
    final cleared = await service.loadSession();
    expect(cleared.isLoggedIn, isFalse);
  });
}
