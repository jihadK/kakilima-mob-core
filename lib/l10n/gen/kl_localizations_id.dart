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

  @override
  String get cancel => 'Batal';

  @override
  String get delete => 'Hapus';

  @override
  String get save => 'Simpan';

  @override
  String get saving => 'Menyimpan…';

  @override
  String get done => 'Selesai';

  @override
  String get needsInternet => 'Butuh internet';

  @override
  String get pendingSignal => 'Menunggu sinyal';

  @override
  String get availableLabel => 'Tersedia';

  @override
  String get unavailableLabel => 'Habis';

  @override
  String availabilitySemanticOn(String name) {
    return '$name, Tersedia. Ketuk untuk tandai Habis';
  }

  @override
  String availabilitySemanticOff(String name) {
    return '$name, Habis. Ketuk untuk tandai Tersedia';
  }

  @override
  String get adminTag => 'Diubah Admin';

  @override
  String get moreFieldsTitle => 'Isian lain (boleh dikosongkan)';

  @override
  String get counterMinus => 'Kurangi';

  @override
  String get counterPlus => 'Tambah';

  @override
  String get photoTake => 'Ambil Foto';

  @override
  String get photoGallery => 'Galeri';

  @override
  String get photoGalleryLong => 'Pilih dari Galeri';

  @override
  String get photoUploading => 'Mengunggah…';

  @override
  String get photoCameraDeniedTitle => 'Kamera belum diizinkan';

  @override
  String get photoCameraDeniedBody =>
      'Izinkan kamera di pengaturan HP, atau pakai Galeri.';

  @override
  String get photoGalleryDeniedBody => 'Izinkan akses foto di pengaturan HP.';

  @override
  String get openPhoneSettings => 'Buka Pengaturan HP';

  @override
  String get dayEveryday => 'Setiap hari';

  @override
  String get dayWeekdays => 'Sen–Jum';

  @override
  String get dayWeekend => 'Sab–Min';

  @override
  String get dayShort1 => 'Sen';

  @override
  String get dayShort2 => 'Sel';

  @override
  String get dayShort3 => 'Rab';

  @override
  String get dayShort4 => 'Kam';

  @override
  String get dayShort5 => 'Jum';

  @override
  String get dayShort6 => 'Sab';

  @override
  String get dayShort7 => 'Min';

  @override
  String get dayLong1 => 'Senin';

  @override
  String get dayLong2 => 'Selasa';

  @override
  String get dayLong3 => 'Rabu';

  @override
  String get dayLong4 => 'Kamis';

  @override
  String get dayLong5 => 'Jumat';

  @override
  String get dayLong6 => 'Sabtu';

  @override
  String get dayLong7 => 'Minggu';

  @override
  String get timeStart => 'Mulai';

  @override
  String get timeEnd => 'Selesai';

  @override
  String get timeStartTitle => 'Jam mulai';

  @override
  String get timeEndTitle => 'Jam selesai';

  @override
  String get timeMinute => 'Menit';

  @override
  String timeUse(String time) {
    return 'Pakai $time';
  }

  @override
  String get timeNextDay => 'Selesai besok pagi';

  @override
  String get timeNextDayDetail => '(lewat tengah malam)';

  @override
  String get waOpen => 'Buka WhatsApp';

  @override
  String get waLead => 'Pesan ini akan terisi otomatis:';

  @override
  String get waUnavailable =>
      'Nomor WhatsApp Admin belum tersedia. Coba lagi nanti.';

  @override
  String get waOpenFailed => 'WhatsApp tidak bisa dibuka.';
}
