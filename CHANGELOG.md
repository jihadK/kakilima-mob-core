## 0.2.0

* Pindah ke Flutter 3.50.4 / Dart 3.14: `environment.sdk ^3.14.0`, `flutter >=3.50.0`.
* Material dari paket `material_ui` (pengganti `package:flutter/material.dart` yang deprecated); `CardTheme` → `CardThemeData`.
* Font Plus Jakarta Sans (400/500/600/700/800) dibundel sebagai aset (OFL 1.1); `google_fonts` dihapus. Parameter `useGoogleFonts` dan `klUseGoogleFontsProvider` dihapus.
* `loadKlClientInfo()` membaca versi app (package_info_plus) dan zona IANA (flutter_timezone) untuk header `X-App-Version` / `X-Timezone`.
* `KlEnv`: bila `APP_ENV` kosong, ikut flavor build (`appFlavor`).
* Riverpod 3: `klSessionExpiredProvider` menjadi `NotifierProvider` (`notifyExpired()`).
* flutter_secure_storage 11 (opsi bawaan AES-GCM + Keystore).
* LICENSE proprietary.

## 0.1.0

* Kerangka awal: tema Gerobak Hangat (pembeli & pedagang), KlEnv dari --dart-define, klien dio + interceptor token/header/error, SecureTokenStorage, KlApiException, pembungkus respons, KlBigButton, KlStatusBadge, ilustrasi gerobak, formatRupiah.
