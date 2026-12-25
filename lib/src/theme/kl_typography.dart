import 'package:material_ui/material_ui.dart';

/// Skala huruf (doc/uiux/DESIGN_SYSTEM.md §3), dipetakan ke `TextTheme` sesuai §9.
///
/// Pembeli: teks dasar (`bodyMedium`) 16px. Pedagang: teks dasar 18px.
abstract final class KlTypography {
  /// Plus Jakarta Sans dibundel di paket ini (pubspec `fonts:`), bobot 400-800.
  /// Ditulis dengan prefiks paket agar bisa dipakai dari app mana pun.
  static const fontFamily = 'packages/kakilima_core/PlusJakartaSans';
  static const fallback = ['Roboto', 'sans-serif'];

  static TextStyle _s(double size, double lineHeight, FontWeight weight,
          {double letterSpacing = 0}) =>
      TextStyle(
        fontSize: size,
        height: lineHeight / size,
        fontWeight: weight,
        letterSpacing: letterSpacing,
        fontFamily: fontFamily,
        fontFamilyFallback: fallback,
      );

  static const _w400 = FontWeight.w400;
  static const _w600 = FontWeight.w600;
  static const _w700 = FontWeight.w700;
  static const _w800 = FontWeight.w800;

  /// Skala dasar pembeli & admin (teks dasar 16).
  static TextTheme buyer() => TextTheme(
        displayLarge: _s(32, 38, _w800, letterSpacing: -0.5), // hero
        displayMedium: _s(34, 40, _w800), // display
        displaySmall: _s(34, 40, _w800), // display (cadangan)
        headlineLarge: _s(28, 36, _w800),
        headlineMedium: _s(28, 36, _w800), // h1
        headlineSmall: _s(24, 32, _w800), // h2
        titleLarge: _s(20, 28, _w800), // title
        titleMedium: _s(18, 26, _w700),
        titleSmall: _s(16, 24, _w700),
        bodyLarge: _s(18, 26, _w400), // body
        bodyMedium: _s(16, 24, _w400), // small = teks dasar pembeli
        bodySmall: _s(14, 20, _w400),
        labelLarge: _s(18, 24, _w700), // label tombol
        labelMedium: _s(14, 20, _w600), // caption
        labelSmall: _s(14, 20, _w600),
      );

  /// Skala pedagang: teks dasar 18, tidak ada teks di bawah 14 (PR-01).
  static TextTheme merchant() => TextTheme(
        displayLarge: _s(32, 38, _w800, letterSpacing: -0.5),
        displayMedium: _s(34, 40, _w800),
        displaySmall: _s(34, 40, _w800),
        headlineLarge: _s(28, 36, _w800),
        headlineMedium: _s(28, 36, _w800),
        headlineSmall: _s(24, 32, _w800),
        titleLarge: _s(20, 28, _w800),
        titleMedium: _s(20, 28, _w700),
        titleSmall: _s(18, 26, _w700),
        bodyLarge: _s(20, 28, _w400),
        bodyMedium: _s(18, 26, _w400), // body = teks dasar pedagang
        bodySmall: _s(16, 24, _w400),
        labelLarge: _s(20, 26, _w800), // tombol besar ("title")
        labelMedium: _s(14, 20, _w700),
        labelSmall: _s(14, 20, _w700),
      );
}
