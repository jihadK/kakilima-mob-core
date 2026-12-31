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
