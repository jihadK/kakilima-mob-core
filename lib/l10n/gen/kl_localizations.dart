import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'kl_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of KlLocalizations
/// returned by `KlLocalizations.of(context)`.
///
/// Applications need to include `KlLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/kl_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: KlLocalizations.localizationsDelegates,
///   supportedLocales: KlLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the KlLocalizations.supportedLocales
/// property.
abstract class KlLocalizations {
  KlLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static KlLocalizations of(BuildContext context) {
    return Localizations.of<KlLocalizations>(context, KlLocalizations)!;
  }

  static const LocalizationsDelegate<KlLocalizations> delegate =
      _KlLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('id')];

  /// No description provided for @splashPreparing.
  ///
  /// In id, this message translates to:
  /// **'Menyiapkan…'**
  String get splashPreparing;

  /// No description provided for @offlineTitle.
  ///
  /// In id, this message translates to:
  /// **'Belum tersambung internet'**
  String get offlineTitle;

  /// No description provided for @offlineBody.
  ///
  /// In id, this message translates to:
  /// **'Nyalakan data seluler atau Wi-Fi, lalu coba lagi.'**
  String get offlineBody;

  /// No description provided for @offlineBar.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada internet. Data mungkin tidak terbaru.'**
  String get offlineBar;

  /// No description provided for @retry.
  ///
  /// In id, this message translates to:
  /// **'Coba Lagi'**
  String get retry;

  /// No description provided for @errorTitle.
  ///
  /// In id, this message translates to:
  /// **'Maaf, terjadi gangguan'**
  String get errorTitle;

  /// No description provided for @back.
  ///
  /// In id, this message translates to:
  /// **'Kembali'**
  String get back;

  /// No description provided for @close.
  ///
  /// In id, this message translates to:
  /// **'Tutup'**
  String get close;

  /// No description provided for @updateTitle.
  ///
  /// In id, this message translates to:
  /// **'Ada versi baru'**
  String get updateTitle;

  /// No description provided for @updateBody.
  ///
  /// In id, this message translates to:
  /// **'Perbarui dulu aplikasinya untuk melanjutkan. Hanya sebentar.'**
  String get updateBody;

  /// No description provided for @updateButton.
  ///
  /// In id, this message translates to:
  /// **'Perbarui'**
  String get updateButton;

  /// No description provided for @updateOpenFailed.
  ///
  /// In id, this message translates to:
  /// **'Play Store tidak bisa dibuka. Cari \"{appName}\" di Play Store.'**
  String updateOpenFailed(String appName);

  /// No description provided for @phoneLabel.
  ///
  /// In id, this message translates to:
  /// **'Nomor HP'**
  String get phoneLabel;

  /// No description provided for @phoneHint.
  ///
  /// In id, this message translates to:
  /// **'Contoh: 0812 3456 7890'**
  String get phoneHint;

  /// No description provided for @phoneInvalid.
  ///
  /// In id, this message translates to:
  /// **'Nomor HP tidak valid. Contoh: 0812 3456 7890.'**
  String get phoneInvalid;

  /// No description provided for @sendCode.
  ///
  /// In id, this message translates to:
  /// **'Kirim Kode'**
  String get sendCode;

  /// No description provided for @sendingCode.
  ///
  /// In id, this message translates to:
  /// **'Mengirim kode…'**
  String get sendingCode;

  /// No description provided for @termsPrefix.
  ///
  /// In id, this message translates to:
  /// **'Dengan masuk, Anda setuju dengan '**
  String get termsPrefix;

  /// No description provided for @termsLink.
  ///
  /// In id, this message translates to:
  /// **'Syarat'**
  String get termsLink;

  /// No description provided for @termsAnd.
  ///
  /// In id, this message translates to:
  /// **' & '**
  String get termsAnd;

  /// No description provided for @privacyLink.
  ///
  /// In id, this message translates to:
  /// **'Kebijakan Privasi'**
  String get privacyLink;

  /// No description provided for @otpTitle.
  ///
  /// In id, this message translates to:
  /// **'Masukkan kode'**
  String get otpTitle;

  /// No description provided for @otpLead.
  ///
  /// In id, this message translates to:
  /// **'Kode 6 angka dikirim lewat WhatsApp ke {phone}.'**
  String otpLead(String phone);

  /// No description provided for @otpChangeNumber.
  ///
  /// In id, this message translates to:
  /// **'Ganti nomor'**
  String get otpChangeNumber;

  /// No description provided for @otpAutofillHint.
  ///
  /// In id, this message translates to:
  /// **'Kode terisi sendiri bila pesan masuk'**
  String get otpAutofillHint;

  /// No description provided for @otpDigitLabel.
  ///
  /// In id, this message translates to:
  /// **'Angka kode ke-{index}'**
  String otpDigitLabel(int index);

  /// No description provided for @otpResendIn.
  ///
  /// In id, this message translates to:
  /// **'Kirim ulang kode dalam {seconds} detik'**
  String otpResendIn(int seconds);

  /// No description provided for @otpResend.
  ///
  /// In id, this message translates to:
  /// **'Kirim Ulang Kode'**
  String get otpResend;

  /// No description provided for @otpSendSms.
  ///
  /// In id, this message translates to:
  /// **'Kirim lewat SMS'**
  String get otpSendSms;

  /// No description provided for @loginNotConnected.
  ///
  /// In id, this message translates to:
  /// **'Masuk belum tersambung ke server di versi uji ini.'**
  String get loginNotConnected;

  /// No description provided for @devApiInfo.
  ///
  /// In id, this message translates to:
  /// **'Mode dev · API: {url}'**
  String devApiInfo(String url);

  /// No description provided for @cancel.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get delete;

  /// No description provided for @save.
  ///
  /// In id, this message translates to:
  /// **'Simpan'**
  String get save;

  /// No description provided for @saving.
  ///
  /// In id, this message translates to:
  /// **'Menyimpan…'**
  String get saving;

  /// No description provided for @done.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get done;

  /// No description provided for @needsInternet.
  ///
  /// In id, this message translates to:
  /// **'Butuh internet'**
  String get needsInternet;

  /// No description provided for @pendingSignal.
  ///
  /// In id, this message translates to:
  /// **'Menunggu sinyal'**
  String get pendingSignal;

  /// No description provided for @availableLabel.
  ///
  /// In id, this message translates to:
  /// **'Tersedia'**
  String get availableLabel;

  /// No description provided for @unavailableLabel.
  ///
  /// In id, this message translates to:
  /// **'Habis'**
  String get unavailableLabel;

  /// No description provided for @availabilitySemanticOn.
  ///
  /// In id, this message translates to:
  /// **'{name}, Tersedia. Ketuk untuk tandai Habis'**
  String availabilitySemanticOn(String name);

  /// No description provided for @availabilitySemanticOff.
  ///
  /// In id, this message translates to:
  /// **'{name}, Habis. Ketuk untuk tandai Tersedia'**
  String availabilitySemanticOff(String name);

  /// No description provided for @adminTag.
  ///
  /// In id, this message translates to:
  /// **'Diubah Admin'**
  String get adminTag;

  /// No description provided for @moreFieldsTitle.
  ///
  /// In id, this message translates to:
  /// **'Isian lain (boleh dikosongkan)'**
  String get moreFieldsTitle;

  /// No description provided for @counterMinus.
  ///
  /// In id, this message translates to:
  /// **'Kurangi'**
  String get counterMinus;

  /// No description provided for @counterPlus.
  ///
  /// In id, this message translates to:
  /// **'Tambah'**
  String get counterPlus;

  /// No description provided for @photoTake.
  ///
  /// In id, this message translates to:
  /// **'Ambil Foto'**
  String get photoTake;

  /// No description provided for @photoGallery.
  ///
  /// In id, this message translates to:
  /// **'Galeri'**
  String get photoGallery;

  /// No description provided for @photoGalleryLong.
  ///
  /// In id, this message translates to:
  /// **'Pilih dari Galeri'**
  String get photoGalleryLong;

  /// No description provided for @photoUploading.
  ///
  /// In id, this message translates to:
  /// **'Mengunggah…'**
  String get photoUploading;

  /// No description provided for @photoCameraDeniedTitle.
  ///
  /// In id, this message translates to:
  /// **'Kamera belum diizinkan'**
  String get photoCameraDeniedTitle;

  /// No description provided for @photoCameraDeniedBody.
  ///
  /// In id, this message translates to:
  /// **'Izinkan kamera di pengaturan HP, atau pakai Galeri.'**
  String get photoCameraDeniedBody;

  /// No description provided for @photoGalleryDeniedBody.
  ///
  /// In id, this message translates to:
  /// **'Izinkan akses foto di pengaturan HP.'**
  String get photoGalleryDeniedBody;

  /// No description provided for @openPhoneSettings.
  ///
  /// In id, this message translates to:
  /// **'Buka Pengaturan HP'**
  String get openPhoneSettings;

  /// No description provided for @dayEveryday.
  ///
  /// In id, this message translates to:
  /// **'Setiap hari'**
  String get dayEveryday;

  /// No description provided for @dayWeekdays.
  ///
  /// In id, this message translates to:
  /// **'Sen–Jum'**
  String get dayWeekdays;

  /// No description provided for @dayWeekend.
  ///
  /// In id, this message translates to:
  /// **'Sab–Min'**
  String get dayWeekend;

  /// No description provided for @dayShort1.
  ///
  /// In id, this message translates to:
  /// **'Sen'**
  String get dayShort1;

  /// No description provided for @dayShort2.
  ///
  /// In id, this message translates to:
  /// **'Sel'**
  String get dayShort2;

  /// No description provided for @dayShort3.
  ///
  /// In id, this message translates to:
  /// **'Rab'**
  String get dayShort3;

  /// No description provided for @dayShort4.
  ///
  /// In id, this message translates to:
  /// **'Kam'**
  String get dayShort4;

  /// No description provided for @dayShort5.
  ///
  /// In id, this message translates to:
  /// **'Jum'**
  String get dayShort5;

  /// No description provided for @dayShort6.
  ///
  /// In id, this message translates to:
  /// **'Sab'**
  String get dayShort6;

  /// No description provided for @dayShort7.
  ///
  /// In id, this message translates to:
  /// **'Min'**
  String get dayShort7;

  /// No description provided for @dayLong1.
  ///
  /// In id, this message translates to:
  /// **'Senin'**
  String get dayLong1;

  /// No description provided for @dayLong2.
  ///
  /// In id, this message translates to:
  /// **'Selasa'**
  String get dayLong2;

  /// No description provided for @dayLong3.
  ///
  /// In id, this message translates to:
  /// **'Rabu'**
  String get dayLong3;

  /// No description provided for @dayLong4.
  ///
  /// In id, this message translates to:
  /// **'Kamis'**
  String get dayLong4;

  /// No description provided for @dayLong5.
  ///
  /// In id, this message translates to:
  /// **'Jumat'**
  String get dayLong5;

  /// No description provided for @dayLong6.
  ///
  /// In id, this message translates to:
  /// **'Sabtu'**
  String get dayLong6;

  /// No description provided for @dayLong7.
  ///
  /// In id, this message translates to:
  /// **'Minggu'**
  String get dayLong7;

  /// No description provided for @timeStart.
  ///
  /// In id, this message translates to:
  /// **'Mulai'**
  String get timeStart;

  /// No description provided for @timeEnd.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get timeEnd;

  /// No description provided for @timeStartTitle.
  ///
  /// In id, this message translates to:
  /// **'Jam mulai'**
  String get timeStartTitle;

  /// No description provided for @timeEndTitle.
  ///
  /// In id, this message translates to:
  /// **'Jam selesai'**
  String get timeEndTitle;

  /// No description provided for @timeMinute.
  ///
  /// In id, this message translates to:
  /// **'Menit'**
  String get timeMinute;

  /// No description provided for @timeUse.
  ///
  /// In id, this message translates to:
  /// **'Pakai {time}'**
  String timeUse(String time);

  /// No description provided for @timeNextDay.
  ///
  /// In id, this message translates to:
  /// **'Selesai besok pagi'**
  String get timeNextDay;

  /// No description provided for @timeNextDayDetail.
  ///
  /// In id, this message translates to:
  /// **'(lewat tengah malam)'**
  String get timeNextDayDetail;

  /// No description provided for @waOpen.
  ///
  /// In id, this message translates to:
  /// **'Buka WhatsApp'**
  String get waOpen;

  /// No description provided for @waLead.
  ///
  /// In id, this message translates to:
  /// **'Pesan ini akan terisi otomatis:'**
  String get waLead;

  /// No description provided for @waUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Nomor WhatsApp Admin belum tersedia. Coba lagi nanti.'**
  String get waUnavailable;

  /// No description provided for @waOpenFailed.
  ///
  /// In id, this message translates to:
  /// **'WhatsApp tidak bisa dibuka.'**
  String get waOpenFailed;
}

class _KlLocalizationsDelegate extends LocalizationsDelegate<KlLocalizations> {
  const _KlLocalizationsDelegate();

  @override
  Future<KlLocalizations> load(Locale locale) {
    return SynchronousFuture<KlLocalizations>(lookupKlLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['id'].contains(locale.languageCode);

  @override
  bool shouldReload(_KlLocalizationsDelegate old) => false;
}

KlLocalizations lookupKlLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'id':
      return KlLocalizationsId();
  }

  throw FlutterError(
    'KlLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
