# kakilima_core

Paket Dart/Flutter bersama untuk dua app KAKI LIMA:

- App Pembeli — `kakilima-mob-cust` (`id.kakilima.customer`)
- App Pedagang — `kakilima-mob-merchan` (`id.kakilima.merchant`)

Repo: https://github.com/jihadK/kakilima-mob-core · Lisensi: proprietary (lihat `LICENSE`).

Butuh **Flutter 3.50.x stable / Dart 3.14** (`environment.sdk ^3.14.0`). Material diimpor dari paket `material_ui` (`import 'package:material_ui/material_ui.dart';`), bukan `package:flutter/material.dart` yang sudah deprecated.

## Isi

| Folder | Isi |
|---|---|
| `lib/src/theme/` | Tema "Gerobak Hangat" dari `doc/uiux/DESIGN_SYSTEM.md`: `KlPalette`, `KlSpacing`, `KlRadius`, `KlTapSize`, `KlTypography` (Plus Jakarta Sans), `KlStatusTone` (warna badge STATUS_FLOW §6), `ThemeExtension` `KlColors` & `KlMetrics`, dan `KlTheme.buyer()` / `KlTheme.merchant()` (teks dasar 18, tombol >= 64, tepi 16) beserta varian gelap |
| `lib/src/config/` | `KlEnv` (dari `--dart-define` + flavor), `KlClientInfo`, `loadKlClientInfo()` (versi app via package_info_plus, zona IANA via flutter_timezone) |
| `lib/src/network/` | `createKlDio()` + interceptor header (`Accept`, `X-App-Version`, `X-App-Platform`, `X-Timezone`), token Bearer, pemetaan error |
| `lib/src/storage/` | `TokenStorage` — `SecureTokenStorage` (flutter_secure_storage) & `MemoryTokenStorage` (test) |
| `lib/src/error/` | `KlApiException` + `KlErrorKind` dari format error PLAN-01 §7.1 (`message`, `code`, `errors`) |
| `lib/src/models/` | `PageMeta`, `ApiPage<T>`, `unwrapData()` untuk pembungkus `{"data": …, "meta": …}` |
| `lib/src/widgets/` | `KlBigButton` (64/72dp, ikon + teks), `KlStatusBadge`, `KlHeroBackground`, `KlCartIllustration` |
| `lib/src/format/` | `formatRupiah()` → `Rp12.000` |
| `lib/src/api/` | Tempat klien API hasil **openapi-generator `dart-dio`** (belum di-generate) |
| `lib/src/providers.dart` | Provider Riverpod 3: `klEnvProvider`, `klClientInfoProvider`, `tokenStorageProvider`, `dioProvider`, `klSessionExpiredProvider` |
| `assets/fonts/plus_jakarta_sans/` | Plus Jakarta Sans 400/500/600/700/800 (TTF statis dari github.com/tokotype/PlusJakartaSans) + `OFL.txt` |
| `assets/illustrations/` | Salinan `doc/uiux/assets/ilustrasi-gerobak.svg` |

Model ditulis manual (tanpa freezed/json_serializable) karena model API nanti dihasilkan dari spec OpenAPI.

## Font

Plus Jakarta Sans dibundel sebagai aset paket (tidak diunduh saat runtime), jadi tampil benar walau HP offline. Tema sudah memakainya; untuk gaya manual pakai `TextStyle(fontFamily: KlTypography.fontFamily)` (= `packages/kakilima_core/PlusJakartaSans`). Lisensi font: SIL OFL 1.1, file `OFL.txt` wajib ikut didistribusikan.

## Konfigurasi environment

Dibaca saat kompilasi app (bukan di paket ini), tanpa kredensial:

| Kunci | Nilai | Bawaan |
|---|---|---|
| `APP_ENV` | `dev` / `prod` | ikut flavor build (`--flavor dev|prod`); tanpa flavor = `dev` |
| `API_BASE_URL` | URL lengkap dengan `/api/v1` | dev: `http://10.0.2.2:8000/api/v1` (emulator → laptop). Prod: wajib diisi & wajib `https` |

## Pemakaian di app

`main()` app:

```dart
WidgetsFlutterBinding.ensureInitialized();
final clientInfo = await loadKlClientInfo();
runApp(ProviderScope(
  overrides: [klClientInfoProvider.overrideWithValue(clientInfo)],
  child: const MyApp(),
));
```

Sementara repo app memakai **path dependency** (ketiga repo di-clone bersebelahan di `mobile/`):

```yaml
dependencies:
  kakilima_core:
    path: ../kakilima-mob-core
```

### Pindah ke git dependency

Saat paket ini sudah di-push dan app perlu di-build tanpa clone lokal (mis. CI), ganti di `pubspec.yaml` kedua app:

```yaml
dependencies:
  kakilima_core:
    git:
      url: https://github.com/jihadK/kakilima-mob-core.git
      ref: main          # lebih aman: tag rilis, mis. v0.2.0
```

lalu `flutter pub get`. Repo privat butuh akses git (SSH key / token) di mesin build. Untuk pengembangan lokal, override tanpa mengubah `pubspec.yaml` lewat `pubspec_overrides.yaml` di folder app (sudah di-ignore, jangan di-commit):

```yaml
dependency_overrides:
  kakilima_core:
    path: ../kakilima-mob-core
```

## Perintah

```bash
flutter pub get
flutter analyze
flutter test
```
