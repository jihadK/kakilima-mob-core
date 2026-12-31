## 0.3.0

* Klien `kakilima_api` di-generate ulang dari spec OpenAPI 0.4.0 (PLAN-03 Tahap A): `JelajahApi` (E30 `searchNearbySellers`, E31 `getSeller`) beserta model `SellerNearby`, `SellerDetail`, `SellerSpot`, `Product`, dll.
* `klDirectionsUri(lat, lng)`: tautan rute Google Maps universal (tanpa kunci API).
* `KlSellingStatusTone` (ekstensi `SellingStatus`): nada badge BERJUALAN hijau, ISTIRAHAT kuning, lainnya abu; `isSelling`.
* Widget baru `KlSkeleton` dan `showKlToast`; `KlStatusBadge` mendapat `pulse` (mati bila reduce-motion) dan `large`, label kini dipotong rapi.
* `klUrlOpenerProvider` agar pembukaan tautan luar bisa diganti di uji.
* Data contoh uji (`testing.dart`): `klSampleNearbyRow`, `klSampleNearbyLiveKeliling`, `klSampleNearbyResponse`, `klSampleSpot`, `klSampleSellerDetailResponse`.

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
