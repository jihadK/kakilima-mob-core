import 'package:flutter/painting.dart';

/// Keluarga warna badge status (doc/uiux/DESIGN_SYSTEM.md §2.3, STATUS_FLOW §6).
///
/// Pemetaan kode status -> nada dilakukan di fitur masing-masing sesuai
/// `doc/bpmn/STATUS_FLOW.md`; label teks selalu ditampilkan (warna bukan
/// satu-satunya penanda).
enum KlStatusTone {
  /// Menunggu Konfirmasi, Diajukan, Istirahat, Menunggu Verifikasi, Laporan Dikirim.
  kuning(Color(0xFFFEF3C7), Color(0xFF78350F), Color(0xFFD97706)),

  /// Terjadwal, Ada Tawaran Harga.
  ungu(Color(0xFFEDE9FE), Color(0xFF5B21B6), Color(0xFF7C3AED)),

  /// Sedang Disiapkan, Sedang Ditinjau.
  biru(Color(0xFFDBEAFE), Color(0xFF1E3A8A), Color(0xFF2563EB)),

  /// Siap Diambil, Sedang Diantar (masih berjalan).
  hijauMuda(Color(0xFFDCFCE7), Color(0xFF166534), Color(0xFF22C55E)),

  /// Selesai, Disetujui, Sedang Berjualan, Terverifikasi (tuntas, latar pekat).
  hijau(Color(0xFF15803D), Color(0xFFFFFFFF), Color(0xFFFFFFFF)),

  /// Ditolak, Tidak Datang, Nonaktif.
  merah(Color(0xFFFEE2E2), Color(0xFF991B1B), Color(0xFFDC2626)),

  /// Dibatalkan, Tidak Direspons, Tidak Jadi, Tidak Berjualan.
  abu(Color(0xFFE7E5E4), Color(0xFF44403C), Color(0xFF78716C));

  const KlStatusTone(this.background, this.foreground, this.dot);

  final Color background;
  final Color foreground;
  final Color dot;
}
