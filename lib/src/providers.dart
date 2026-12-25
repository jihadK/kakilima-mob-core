import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'config/kl_env.dart';
import 'network/kl_dio.dart';
import 'storage/token_storage.dart';

/// Konfigurasi environment (dari `--dart-define` / flavor).
final klEnvProvider = Provider<KlEnv>((ref) => KlEnv.fromEnvironment());

/// Wajib di-override setiap app dengan hasil `loadKlClientInfo()`
/// (versi app & zona waktu asli untuk header `X-App-Version` / `X-Timezone`).
final klClientInfoProvider = Provider<KlClientInfo>(
  (ref) => const KlClientInfo(appVersion: '0.0.0'),
);

final tokenStorageProvider =
    Provider<TokenStorage>((ref) => SecureTokenStorage());

/// Naik setiap kali server menjawab 401 untuk request bertoken.
/// Router app dapat mendengarkannya untuk kembali ke layar masuk.
class KlSessionExpiredNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void notifyExpired() => state++;
}

final klSessionExpiredProvider =
    NotifierProvider<KlSessionExpiredNotifier, int>(
        KlSessionExpiredNotifier.new);

final dioProvider = Provider<Dio>((ref) {
  final dio = createKlDio(
    env: ref.watch(klEnvProvider),
    tokenStorage: ref.watch(tokenStorageProvider),
    clientInfo: ref.watch(klClientInfoProvider),
    onUnauthorized: () =>
        ref.read(klSessionExpiredProvider.notifier).notifyExpired(),
  );
  ref.onDispose(dio.close);
  return dio;
});
