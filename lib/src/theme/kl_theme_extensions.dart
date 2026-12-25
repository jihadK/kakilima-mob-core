import 'package:material_ui/material_ui.dart';

import 'kl_tokens.dart';

/// Warna di luar `ColorScheme` (semantik, ink, hero) — §2.1, §2.2, §9.
@immutable
class KlColors extends ThemeExtension<KlColors> {
  const KlColors({
    required this.success,
    required this.onSuccess,
    required this.successSoft,
    required this.warning,
    required this.warningSoft,
    required this.info,
    required this.infoSoft,
    required this.dangerSoft,
    required this.ink,
    required this.onInk,
    required this.surface2,
    required this.textDisabled,
    required this.heroTop,
    required this.heroGradient,
  });

  final Color success;
  final Color onSuccess;
  final Color successSoft;
  final Color warning;
  final Color warningSoft;
  final Color info;
  final Color infoSoft;
  final Color dangerSoft;

  /// Tombol Berhenti Jualan & toast.
  final Color ink;
  final Color onInk;
  final Color surface2;
  final Color textDisabled;

  /// Warna status bar & puncak hero.
  final Color heroTop;

  /// Gradasi hero vertikal (peach -> krem).
  final List<Color> heroGradient;

  static const light = KlColors(
    success: KlPalette.success,
    onSuccess: Colors.white,
    successSoft: KlPalette.successSoft,
    warning: KlPalette.warning,
    warningSoft: KlPalette.warningSoft,
    info: KlPalette.info,
    infoSoft: KlPalette.infoSoft,
    dangerSoft: KlPalette.dangerSoft,
    ink: KlPalette.ink,
    onInk: Colors.white,
    surface2: KlPalette.surface2,
    textDisabled: KlPalette.textDisabled,
    heroTop: KlPalette.heroTop,
    heroGradient: KlPalette.heroGradient,
  );

  static const dark = KlColors(
    success: KlPalette.successDark,
    onSuccess: KlPalette.onPrimaryDark,
    successSoft: KlPalette.successSoftDark,
    warning: KlPalette.warningDark,
    warningSoft: KlPalette.warningSoftDark,
    info: KlPalette.infoDark,
    infoSoft: KlPalette.infoSoftDark,
    dangerSoft: KlPalette.dangerSoftDark,
    ink: KlPalette.inkDark,
    onInk: KlPalette.onPrimaryDark,
    surface2: KlPalette.surface2Dark,
    textDisabled: KlPalette.textDisabledDark,
    heroTop: KlPalette.heroTopDark,
    heroGradient: KlPalette.heroGradientDark,
  );

  static KlColors of(BuildContext context) =>
      Theme.of(context).extension<KlColors>() ?? light;

  @override
  KlColors copyWith({
    Color? success,
    Color? onSuccess,
    Color? successSoft,
    Color? warning,
    Color? warningSoft,
    Color? info,
    Color? infoSoft,
    Color? dangerSoft,
    Color? ink,
    Color? onInk,
    Color? surface2,
    Color? textDisabled,
    Color? heroTop,
    List<Color>? heroGradient,
  }) {
    return KlColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successSoft: successSoft ?? this.successSoft,
      warning: warning ?? this.warning,
      warningSoft: warningSoft ?? this.warningSoft,
      info: info ?? this.info,
      infoSoft: infoSoft ?? this.infoSoft,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      ink: ink ?? this.ink,
      onInk: onInk ?? this.onInk,
      surface2: surface2 ?? this.surface2,
      textDisabled: textDisabled ?? this.textDisabled,
      heroTop: heroTop ?? this.heroTop,
      heroGradient: heroGradient ?? this.heroGradient,
    );
  }

  @override
  KlColors lerp(ThemeExtension<KlColors>? other, double t) {
    if (other is! KlColors) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return KlColors(
      success: l(success, other.success),
      onSuccess: l(onSuccess, other.onSuccess),
      successSoft: l(successSoft, other.successSoft),
      warning: l(warning, other.warning),
      warningSoft: l(warningSoft, other.warningSoft),
      info: l(info, other.info),
      infoSoft: l(infoSoft, other.infoSoft),
      dangerSoft: l(dangerSoft, other.dangerSoft),
      ink: l(ink, other.ink),
      onInk: l(onInk, other.onInk),
      surface2: l(surface2, other.surface2),
      textDisabled: l(textDisabled, other.textDisabled),
      heroTop: l(heroTop, other.heroTop),
      heroGradient: t < 0.5 ? heroGradient : other.heroGradient,
    );
  }
}

/// Ukuran yang berbeda antara app Pembeli dan app Pedagang (§3, §4, §5).
@immutable
class KlMetrics extends ThemeExtension<KlMetrics> {
  const KlMetrics({
    required this.screenPadding,
    required this.buttonHeight,
    required this.bigButtonHeight,
    required this.primaryActionHeight,
  });

  /// Tepi layar: 20 (pembeli), 16 (pedagang).
  final double screenPadding;

  /// Tombol standar: 56 (pembeli), 64 (pedagang, aksi harian).
  final double buttonHeight;

  /// Tombol besar / aksi harian: 64.
  final double bigButtonHeight;

  /// Aksi tunggal paling utama (mis. Mulai Jualan): 72 pedagang, 60 bar bawah pembeli.
  final double primaryActionHeight;

  static const buyer = KlMetrics(
    screenPadding: 20,
    buttonHeight: KlTapSize.button,
    bigButtonHeight: KlTapSize.buttonLarge,
    primaryActionHeight: 60,
  );

  static const merchant = KlMetrics(
    screenPadding: 16,
    buttonHeight: KlTapSize.buttonLarge,
    bigButtonHeight: KlTapSize.buttonLarge,
    primaryActionHeight: KlTapSize.buttonXLarge,
  );

  static KlMetrics of(BuildContext context) =>
      Theme.of(context).extension<KlMetrics>() ?? buyer;

  @override
  KlMetrics copyWith({
    double? screenPadding,
    double? buttonHeight,
    double? bigButtonHeight,
    double? primaryActionHeight,
  }) {
    return KlMetrics(
      screenPadding: screenPadding ?? this.screenPadding,
      buttonHeight: buttonHeight ?? this.buttonHeight,
      bigButtonHeight: bigButtonHeight ?? this.bigButtonHeight,
      primaryActionHeight: primaryActionHeight ?? this.primaryActionHeight,
    );
  }

  @override
  KlMetrics lerp(ThemeExtension<KlMetrics>? other, double t) {
    if (other is! KlMetrics) return this;
    double l(double a, double b) => a + (b - a) * t;
    return KlMetrics(
      screenPadding: l(screenPadding, other.screenPadding),
      buttonHeight: l(buttonHeight, other.buttonHeight),
      bigButtonHeight: l(bigButtonHeight, other.bigButtonHeight),
      primaryActionHeight: l(primaryActionHeight, other.primaryActionHeight),
    );
  }
}
