import 'package:flutter/painting.dart';

/// Token warna "Gerobak Hangat" (doc/uiux/DESIGN_SYSTEM.md §2). Palet disetujui pengguna.
///
/// Jangan memakai hex langsung di layar; pakai `Theme.of(context).colorScheme`
/// atau `KlColors.of(context)`. Kelas ini hanya sumber nilai untuk tema.
abstract final class KlPalette {
  // §2.1 Merek, latar, teks — terang
  static const primary = Color(0xFFC2410C);
  static const primaryHover = Color(0xFF9A3412);
  static const primarySoft = Color(0xFFFFEDD5);
  static const onPrimary = Color(0xFFFFFFFF);
  static const secondary = Color(0xFF7C2D12);
  static const secondarySoft = Color(0xFFF5E6D8);
  static const bg = Color(0xFFFFF8F0);
  static const surface = Color(0xFFFFFFFF);
  static const surface2 = Color(0xFFFBF1E6);
  static const border = Color(0xFFEBDCCD);
  static const borderStrong = Color(0xFF8F7766);
  static const text = Color(0xFF2A1D14);
  static const textMuted = Color(0xFF6B5547);
  static const textDisabled = Color(0xFFA8978A);
  static const ink = Color(0xFF2A1D14);
  static const heroTop = Color(0xFFFFE4CC);
  static const heroGradient = [
    Color(0xFFFFE4CC),
    Color(0xFFFFEFE0),
    Color(0xFFFFF8F0),
  ];

  // §2.1 — gelap
  static const primaryDark = Color(0xFFFB923C);
  static const primaryHoverDark = Color(0xFFFDBA74);
  static const primarySoftDark = Color(0xFF431407);
  static const onPrimaryDark = Color(0xFF1C0F06);
  static const secondaryDark = Color(0xFFFDBA74);
  static const secondarySoftDark = Color(0xFF3A2418);
  static const bgDark = Color(0xFF15100C);
  static const surfaceDark = Color(0xFF211812);
  static const surface2Dark = Color(0xFF2B2018);
  static const borderDark = Color(0xFF3E3027);
  static const borderStrongDark = Color(0xFF8A7363);
  static const textDark = Color(0xFFF8EEE4);
  static const textMutedDark = Color(0xFFCDB9A8);
  static const textDisabledDark = Color(0xFF7A685B);
  static const inkDark = Color(0xFFF8EEE4);
  static const heroTopDark = Color(0xFF2A1A10);
  static const heroGradientDark = [Color(0xFF2E1B10), Color(0xFF15100C)];

  // §2.2 Semantik — terang / gelap
  static const success = Color(0xFF15803D);
  static const successSoft = Color(0xFFDCFCE7);
  static const successDark = Color(0xFF4ADE80);
  static const successSoftDark = Color(0xFF052E16);
  static const warning = Color(0xFFB45309);
  static const warningSoft = Color(0xFFFEF3C7);
  static const warningDark = Color(0xFFFBBF24);
  static const warningSoftDark = Color(0xFF422006);
  static const danger = Color(0xFFB91C1C);
  static const dangerSoft = Color(0xFFFEE2E2);
  static const dangerDark = Color(0xFFF87171);
  static const dangerSoftDark = Color(0xFF450A0A);
  static const info = Color(0xFF1D4ED8);
  static const infoSoft = Color(0xFFDBEAFE);
  static const infoDark = Color(0xFF93C5FD);
  static const infoSoftDark = Color(0xFF172554);
}

/// Jarak kelipatan 4 (§4).
abstract final class KlSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 40;

  /// Jarak minimum antar tombol bersebelahan (cegah salah ketuk).
  static const double betweenButtons = 12;
}

/// Radius sudut (§4).
abstract final class KlRadius {
  static const double sm = 10; // input
  static const double md = 14; // tombol standar, chip
  static const double lg = 20; // tombol besar, thumbnail, kartu opsi
  static const double xl = 28; // kartu
  static const double xxl = 32; // kartu menumpuk di atas hero
}

/// Ukuran sentuh (§5).
abstract final class KlTapSize {
  static const double min = 48;
  static const double button = 56;
  static const double buttonLarge = 64;
  static const double buttonXLarge = 72;
}
