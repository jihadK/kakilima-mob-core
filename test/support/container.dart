import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kakilima_core/kakilima_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kakilima_core/testing.dart';

/// ProviderContainer dengan dio palsu (tanpa server).
abstract final class ProviderContainerForTest {
  static ProviderContainer create({
    required SharedPreferences prefs,
    required KlClientInfo info,
    required FakeReply reply,
  }) {
    final container = ProviderContainer(
      overrides: [
        klEnvProvider.overrideWithValue(
          const KlEnv(
            flavor: KlFlavor.dev,
            apiBaseUrl: 'http://localhost/api/v1',
          ),
        ),
        klClientInfoProvider.overrideWithValue(info),
        klPrefsProvider.overrideWithValue(prefs),
        tokenStorageProvider.overrideWithValue(MemoryTokenStorage()),
      ],
    );
    container.read(dioProvider).httpClientAdapter = FakeAdapter.always(reply);
    return container;
  }
}
