import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'api/kl_api.dart';
import 'config/kl_app_config.dart';
import 'config/kl_env.dart';
import 'network/kl_dio.dart';
import 'network/kl_online.dart';
import 'widgets/kl_photo_picker.dart';
import 'screens/kl_update_required_screen.dart'
    show KlUrlOpener, klOpenExternal;
import 'storage/token_storage.dart';

/// Konfigurasi environment (dari `--dart-define` / flavor).
final klEnvProvider = Provider<KlEnv>((ref) => KlEnv.fromEnvironment());

/// Wajib di-override setiap app dengan hasil `loadKlClientInfo()`.
final klClientInfoProvider = Provider<KlClientInfo>(
  (ref) => throw UnimplementedError(
    'Override klClientInfoProvider di main() dengan loadKlClientInfo().',
  ),
);

/// Wajib di-override di `main()` dengan `await SharedPreferences.getInstance()`.
/// Hanya untuk data tidak rahasia (id instalasi, salinan E10, pilihan daerah).
final klPrefsProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError(
    'Override klPrefsProvider di main() dengan SharedPreferences.getInstance().',
  ),
);

final tokenStorageProvider = Provider<TokenStorage>(
  (ref) => SecureTokenStorage(),
);

/// Penanda global sekali-set (true = sudah terjadi).
class KlFlagNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void set() => state = true;
}

/// Naik setiap kali server menjawab 401 untuk request bertoken.
/// Router app dapat mendengarkannya untuk kembali ke layar masuk.
class KlSessionExpiredNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void notifyExpired() => state++;
}

final klSessionExpiredProvider =
    NotifierProvider<KlSessionExpiredNotifier, int>(
      KlSessionExpiredNotifier.new,
    );

/// True setelah server menjawab 426 atau versi < `min_version` → H13.
final klUpdateRequiredProvider = NotifierProvider<KlFlagNotifier, bool>(
  KlFlagNotifier.new,
);

/// True setelah server menjawab 403 `AKUN_DINONAKTIFKAN` → H12.
final klAccountDisabledProvider = NotifierProvider<KlFlagNotifier, bool>(
  KlFlagNotifier.new,
);

final dioProvider = Provider<Dio>((ref) {
  final dio = createKlDio(
    env: ref.watch(klEnvProvider),
    tokenStorage: ref.watch(tokenStorageProvider),
    clientInfo: ref.watch(klClientInfoProvider),
    onUnauthorized: () =>
        ref.read(klSessionExpiredProvider.notifier).notifyExpired(),
    onUpdateRequired: () => ref.read(klUpdateRequiredProvider.notifier).set(),
    onAccountDisabled: () => ref.read(klAccountDisabledProvider.notifier).set(),
    extraInterceptors: [
      KlConnectivityInterceptor(
        (online) => ref.read(klOnlineProvider.notifier).report(online: online),
      ),
    ],
  );
  ref.onDispose(dio.close);
  return dio;
});

/// Klien API hasil generate (spec OpenAPI) di atas [dioProvider].
final klApiProvider = Provider<KakilimaApi>(
  (ref) => createKlApi(ref.watch(dioProvider)),
);

final klAppConfigRepositoryProvider = Provider<KlAppConfigRepository>(
  (ref) => KlAppConfigRepository(
    api: ref.watch(klApiProvider),
    prefs: ref.watch(klPrefsProvider),
    clientInfo: ref.watch(klClientInfoProvider),
  ),
);

/// Pemilih foto kamera / galeri (diganti di test).
final klPhotoPickerProvider = Provider<KlPhotoPickerService>(
  (ref) => const ImagePickerPhotoService(),
);

/// Pembuka tautan luar (Google Maps, Play Store, dialer). Diganti di test.
final klUrlOpenerProvider = Provider<KlUrlOpener>((ref) => klOpenExternal);
