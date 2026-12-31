import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/kl_app_config.dart';
import '../providers.dart';

/// Hasil pemeriksaan saat app dibuka (H01): E10 + versi minimum.
///
/// Gagal (tanpa salinan konfigurasi) muncul sebagai `AsyncError` berisi
/// `KlApiException`; layar H01 memilih tampilan offline / error + Coba Lagi.
sealed class KlStartupResult {
  const KlStartupResult(this.config);
  final KlAppConfig config;
}

/// Boleh lanjut ke layar berikutnya.
class KlStartupReady extends KlStartupResult {
  const KlStartupReady(super.config);
}

/// Versi app di bawah `min_version` → H13.
class KlStartupUpdateRequired extends KlStartupResult {
  const KlStartupUpdateRequired(super.config);
}

/// Pemeriksaan H01. `ref.invalidate(klStartupProvider)` = Coba Lagi.
///
/// TODO(PLAN-01 login): setelah token tersedia (KPT-119, ~11 Jan 2027),
/// panggil E18 di sini bila sisa masa token < 30 hari (AT-19).
class KlStartupNotifier extends AsyncNotifier<KlStartupResult> {
  @override
  Future<KlStartupResult> build() async {
    final repo = ref.watch(klAppConfigRepositoryProvider);
    final info = ref.watch(klClientInfoProvider);
    final config = await repo.load();
    if (config.requiresUpdate(info.appVersion)) {
      ref.read(klUpdateRequiredProvider.notifier).set();
      return KlStartupUpdateRequired(config);
    }
    return KlStartupReady(config);
  }
}

/// Tanpa coba-ulang otomatis Riverpod: pengguna langsung melihat keadaan
/// offline/error dan memilih sendiri "Coba Lagi".
final klStartupProvider =
    AsyncNotifierProvider<KlStartupNotifier, KlStartupResult>(
      KlStartupNotifier.new,
      retry: (_, _) => null,
    );

/// Konfigurasi terakhir yang berhasil dibaca (null sebelum H01 selesai).
final klAppConfigProvider = Provider<KlAppConfig?>(
  (ref) => ref.watch(klStartupProvider).value?.config,
);
