import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'kl_theme_extensions.dart';
import 'kl_tokens.dart';
import 'kl_typography.dart';

/// Tema "Gerobak Hangat" untuk kedua app.
///
/// - [KlTheme.buyer]: app Pembeli (teks dasar 16, tombol 56).
/// - [KlTheme.merchant]: app Pedagang (teks dasar 18, tombol >= 64, tepi 16).
///
/// Bawaan `ThemeMode.light`; varian gelap tersedia lewat `brightness`.
abstract final class KlTheme {
  static ThemeData buyer({Brightness brightness = Brightness.light}) => _build(
    brightness: brightness,
    baseText: KlTypography.buyer(),
    metrics: KlMetrics.buyer,
    buttonRadius: KlRadius.md,
  );

  static ThemeData merchant({Brightness brightness = Brightness.light}) =>
      _build(
        brightness: brightness,
        baseText: KlTypography.merchant(),
        metrics: KlMetrics.merchant,
        buttonRadius: KlRadius.lg,
      );

  static ColorScheme colorScheme(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    return ColorScheme(
      brightness: brightness,
      primary: dark ? KlPalette.primaryDark : KlPalette.primary,
      onPrimary: dark ? KlPalette.onPrimaryDark : KlPalette.onPrimary,
      primaryContainer: dark
          ? KlPalette.primarySoftDark
          : KlPalette.primarySoft,
      onPrimaryContainer: dark
          ? KlPalette.primaryHoverDark
          : KlPalette.primaryHover,
      secondary: dark ? KlPalette.secondaryDark : KlPalette.secondary,
      onSecondary: dark ? KlPalette.onPrimaryDark : Colors.white,
      secondaryContainer: dark
          ? KlPalette.secondarySoftDark
          : KlPalette.secondarySoft,
      onSecondaryContainer: dark
          ? KlPalette.secondaryDark
          : KlPalette.secondary,
      tertiary: dark ? KlPalette.successDark : KlPalette.success,
      onTertiary: dark ? KlPalette.onPrimaryDark : Colors.white,
      error: dark ? KlPalette.dangerDark : KlPalette.danger,
      onError: dark ? KlPalette.onPrimaryDark : Colors.white,
      errorContainer: dark ? KlPalette.dangerSoftDark : KlPalette.dangerSoft,
      onErrorContainer: dark ? KlPalette.dangerDark : const Color(0xFF991B1B),
      surface: dark ? KlPalette.bgDark : KlPalette.bg,
      onSurface: dark ? KlPalette.textDark : KlPalette.text,
      onSurfaceVariant: dark ? KlPalette.textMutedDark : KlPalette.textMuted,
      surfaceContainerLowest: dark ? KlPalette.surfaceDark : KlPalette.surface,
      surfaceContainerLow: dark ? KlPalette.surfaceDark : KlPalette.surface,
      surfaceContainer: dark ? KlPalette.surface2Dark : KlPalette.surface2,
      surfaceContainerHigh: dark ? KlPalette.surface2Dark : KlPalette.surface2,
      surfaceContainerHighest: dark
          ? KlPalette.secondarySoftDark
          : KlPalette.secondarySoft,
      outline: dark ? KlPalette.borderStrongDark : KlPalette.borderStrong,
      outlineVariant: dark ? KlPalette.borderDark : KlPalette.border,
      inverseSurface: dark ? KlPalette.inkDark : KlPalette.ink,
      onInverseSurface: dark ? KlPalette.onPrimaryDark : Colors.white,
      inversePrimary: dark ? KlPalette.primary : KlPalette.primaryDark,
      shadow: const Color(0xFF3B2414),
      scrim: Colors.black,
    );
  }

  static ThemeData _build({
    required Brightness brightness,
    required TextTheme baseText,
    required KlMetrics metrics,
    required double buttonRadius,
  }) {
    final scheme = colorScheme(brightness);
    final klColors = brightness == Brightness.dark
        ? KlColors.dark
        : KlColors.light;
    final textTheme = baseText.apply(
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    );

    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(buttonRadius),
    );
    final buttonSize = Size(64, metrics.buttonHeight);
    final buttonPadding = EdgeInsets.symmetric(
      horizontal: metrics.screenPadding,
    );

    return ThemeData(
      brightness: brightness,
      fontFamily: KlTypography.fontFamily,
      fontFamilyFallback: KlTypography.fallback,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      textTheme: textTheme,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      visualDensity: VisualDensity.standard,
      extensions: [klColors, metrics],
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
        systemOverlayStyle:
            (brightness == Brightness.dark
                    ? SystemUiOverlayStyle.light
                    : SystemUiOverlayStyle.dark)
                .copyWith(statusBarColor: Colors.transparent),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: buttonSize,
          padding: buttonPadding,
          shape: buttonShape,
          textStyle: textTheme.labelLarge,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: buttonSize,
          padding: buttonPadding,
          shape: buttonShape,
          textStyle: textTheme.labelLarge,
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: buttonSize,
          padding: buttonPadding,
          shape: buttonShape,
          textStyle: textTheme.labelLarge,
          foregroundColor: scheme.onSurface,
          side: BorderSide(color: scheme.outline, width: 2),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(KlTapSize.min, KlTapSize.min),
          textStyle: textTheme.labelLarge,
          shape: buttonShape,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(KlTapSize.min, KlTapSize.min),
        ),
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(KlRadius.xl),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(KlRadius.md),
        ),
        side: BorderSide(color: scheme.outline, width: 1.5),
        selectedColor: scheme.primary,
        secondarySelectedColor: scheme.primary,
        checkmarkColor: scheme.onPrimary,
        labelStyle: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
        secondaryLabelStyle: textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: scheme.onPrimary,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerLowest,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(KlRadius.sm),
          borderSide: BorderSide(color: scheme.outline, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(KlRadius.sm),
          borderSide: BorderSide(color: scheme.outline, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(KlRadius.sm),
          borderSide: BorderSide(color: klColors.info, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(KlRadius.sm),
          borderSide: BorderSide(color: scheme.error, width: 2),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceContainerLowest,
        indicatorColor: scheme.primaryContainer,
        surfaceTintColor: Colors.transparent,
        height: 72,
        labelTextStyle: WidgetStatePropertyAll(textTheme.labelMedium),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(KlRadius.xl),
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        // Toast gelap (ink) di atas navigasi bawah — §6.
        backgroundColor: klColors.ink,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: klColors.onInk),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(KlRadius.md),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: scheme.primary),
    );
  }
}
