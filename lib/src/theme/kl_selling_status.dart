import 'package:kakilima_api/kakilima_api.dart';

import 'kl_status_colors.dart';

/// Nada badge status jualan lapak (STATUS_FLOW §6): Sedang Berjualan = Hijau,
/// Istirahat = Kuning, Tidak Berjualan = Abu-abu. Label tetap dari server
/// (`selling_status_label`); warna bukan satu-satunya penanda.
extension KlSellingStatusTone on SellingStatus {
  KlStatusTone get tone => switch (this) {
    SellingStatus.BERJUALAN => KlStatusTone.hijau,
    SellingStatus.ISTIRAHAT => KlStatusTone.kuning,
    _ => KlStatusTone.abu,
  };

  bool get isSelling => this == SellingStatus.BERJUALAN;
}
