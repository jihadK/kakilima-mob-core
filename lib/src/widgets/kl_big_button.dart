import 'package:material_ui/material_ui.dart';

import '../theme/kl_theme_extensions.dart';
import '../theme/kl_tokens.dart';

/// Arti warna tombol (DESIGN_SYSTEM §1): hijau = ya/jalan, merah = tidak/stop,
/// oranye = langkah berikutnya, ink = Berhenti Jualan.
enum KlButtonTone { primary, success, danger, ink, outline }

/// Tinggi tombol besar.
enum KlButtonSize {
  /// 64dp — aksi harian pedagang (Terima, Tolak, Istirahat, ...).
  large,

  /// 72dp — satu-satunya aksi di layar (mis. Mulai Jualan).
  xlarge,
}

/// Tombol besar selebar layar dengan ikon + label (PR-01, PR-04).
///
/// Ikon wajib ditemani teks. `onPressed: null` = nonaktif. [loading] menampilkan
/// indikator dan menahan ketukan ganda.
class KlBigButton extends StatelessWidget {
  const KlBigButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.tone = KlButtonTone.primary,
    this.size = KlButtonSize.large,
    this.loading = false,
    this.semanticLabel,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final KlButtonTone tone;
  final KlButtonSize size;
  final bool loading;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final kl = KlColors.of(context);
    final height = size == KlButtonSize.xlarge
        ? KlTapSize.buttonXLarge
        : KlMetrics.of(context).bigButtonHeight;
    final iconSize = size == KlButtonSize.xlarge ? 28.0 : 24.0;

    final (bg, fg) = switch (tone) {
      KlButtonTone.primary => (scheme.primary, scheme.onPrimary),
      KlButtonTone.success => (kl.success, kl.onSuccess),
      KlButtonTone.danger => (scheme.error, scheme.onError),
      KlButtonTone.ink => (kl.ink, kl.onInk),
      KlButtonTone.outline => (scheme.surfaceContainerLowest, scheme.onSurface),
    };

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(KlRadius.lg),
      side: tone == KlButtonTone.outline
          ? BorderSide(color: scheme.outline, width: 2)
          : BorderSide.none,
    );

    final enabled = onPressed != null && !loading;
    final textStyle =
        (size == KlButtonSize.xlarge
                ? theme.textTheme.titleLarge
                : theme.textTheme.labelLarge)
            ?.copyWith(fontWeight: FontWeight.w800);

    final content = loading
        ? SizedBox.square(
            dimension: iconSize,
            child: CircularProgressIndicator(strokeWidth: 3, color: fg),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: iconSize),
                const SizedBox(width: KlSpacing.sm + 2),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );

    final withShadow =
        enabled &&
        (tone == KlButtonTone.primary || tone == KlButtonTone.success);

    return Semantics(
      button: true,
      enabled: enabled,
      label: semanticLabel,
      excludeSemantics: semanticLabel != null,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(KlRadius.lg),
          boxShadow: withShadow
              ? [
                  BoxShadow(
                    color: bg.withAlpha(61), // ~24%
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: SizedBox(
          width: double.infinity,
          height: height,
          child: FilledButton(
            onPressed: enabled ? onPressed : null,
            style: FilledButton.styleFrom(
              backgroundColor: bg,
              foregroundColor: fg,
              disabledBackgroundColor: scheme.surfaceContainer,
              disabledForegroundColor: kl.textDisabled,
              minimumSize: Size.fromHeight(height),
              shape: shape,
              textStyle: textStyle,
              padding: const EdgeInsets.symmetric(horizontal: KlSpacing.xl),
            ),
            child: content,
          ),
        ),
      ),
    );
  }
}
