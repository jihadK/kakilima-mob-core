// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'kl_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class KlLocalizationsId extends KlLocalizations {
  KlLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get splashPreparing => 'Menyiapkan…';

  @override
  String get offlineTitle => 'Belum tersambung internet';

  @override
  String get offlineBody => 'Nyalakan data seluler atau Wi-Fi, lalu coba lagi.';

  @override
  String get offlineBar => 'Tidak ada internet. Data mungkin tidak terbaru.';

  @override
  String get retry => 'Coba Lagi';

  @override
  String get errorTitle => 'Maaf, terjadi gangguan';

  @override
  String get back => 'Kembali';

  @override
  String get close => 'Tutup';

  @override
  String get updateTitle => 'Ada versi baru';

  @override
  String get updateBody =>
      'Perbarui dulu aplikasinya untuk melanjutkan. Hanya sebentar.';

  @override
  String get updateButton => 'Perbarui';

  @override
  String updateOpenFailed(String appName) {
    return 'Play Store tidak bisa dibuka. Cari \"$appName\" di Play Store.';
  }

  @override
  String get phoneLabel => 'Nomor HP';

  @override
  String get phoneHint => 'Contoh: 0812 3456 7890';

  @override
  String get phoneInvalid => 'Nomor HP tidak valid. Contoh: 0812 3456 7890.';

  @override
  String get sendCode => 'Kirim Kode';

  @override
  String get sendingCode => 'Mengirim kode…';

  @override
  String get termsPrefix => 'Dengan masuk, Anda setuju dengan ';

  @override
  String get termsLink => 'Syarat';

  @override
  String get termsAnd => ' & ';

  @override
  String get privacyLink => 'Kebijakan Privasi';

  @override
  String get otpTitle => 'Masukkan kode';

  @override
  String otpLead(String phone) {
    return 'Kode 6 angka dikirim lewat WhatsApp ke $phone.';
  }

  @override
  String get otpChangeNumber => 'Ganti nomor';

  @override
  String get otpAutofillHint => 'Kode terisi sendiri bila pesan masuk';

  @override
  String otpDigitLabel(int index) {
    return 'Angka kode ke-$index';
  }

  @override
  String otpResendIn(int seconds) {
    return 'Kirim ulang kode dalam $seconds detik';
  }

  @override
  String get otpResend => 'Kirim Ulang Kode';

  @override
  String get otpSendSms => 'Kirim lewat SMS';

  @override
  String get loginNotConnected =>
      'Masuk belum tersambung ke server di versi uji ini.';

  @override
  String devApiInfo(String url) {
    return 'Mode dev · API: $url';
  }
}
