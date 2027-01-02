import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/kl_localizations.dart';
import '../theme/kl_tokens.dart';

/// Lembar bawah umum (DESIGN_SYSTEM §6): sudut atas 28, latar gelap 50%,
/// pegangan 44×5. Tutup dengan geser ke bawah atau Kembali.
Future<T?> showKlSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  bool isDismissible = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    isDismissible: isDismissible,
    enableDrag: isDismissible,
    barrierColor: Colors.black.withAlpha(128),
    builder: (ctx) => KlSheetBody(child: builder(ctx)),
  );
}

/// Isi lembar: pegangan + padding + gulir bila tinggi, ikut naik di atas keyboard.
class KlSheetBody extends StatelessWidget {
  const KlSheetBody({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: inset),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 5,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}

/// Nada tombol konfirmasi dialog.
enum KlConfirmTone {
  /// Hapus: bergaris merah.
  danger,

  /// Berhenti jualan: ink.
  ink,

  /// Lanjut biasa: oranye.
  primary,
}

/// Satu dialog konfirmasi (pola "Hapus"): judul, alasan singkat,
/// [Batal] bergaris · [aksi]. Mengembalikan `true` bila aksi dipilih.
Future<bool> showKlConfirmDialog(
  BuildContext context, {
  required String title,
  required String body,
  required String confirmLabel,
  String? cancelLabel,
  IconData? confirmIcon,
  KlConfirmTone tone = KlConfirmTone.danger,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => KlConfirmDialog(
      title: title,
      body: body,
      confirmLabel: confirmLabel,
      cancelLabel: cancelLabel ?? KlLocalizations.of(ctx).cancel,
      confirmIcon: confirmIcon,
      tone: tone,
    ),
  );
  return result ?? false;
}

class KlConfirmDialog extends StatelessWidget {
  const KlConfirmDialog({
    super.key,
    required this.title,
    required this.body,
    required this.confirmLabel,
    required this.cancelLabel,
    this.confirmIcon,
    this.tone = KlConfirmTone.danger,
  });

  final String title;
  final String body;
  final String confirmLabel;
  final String cancelLabel;
  final IconData? confirmIcon;
  final KlConfirmTone tone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final confirmChild = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (confirmIcon != null) ...[
          Icon(confirmIcon, size: 20),
          const SizedBox(width: 6),
        ],
        Flexible(child: Text(confirmLabel, textAlign: TextAlign.center)),
      ],
    );
    final confirm = switch (tone) {
      KlConfirmTone.danger => OutlinedButton(
        onPressed: () => Navigator.of(context).pop(true),
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.error,
          side: BorderSide(color: scheme.error, width: 2),
          padding: const EdgeInsets.symmetric(horizontal: 12),
        ),
        child: confirmChild,
      ),
      KlConfirmTone.ink => FilledButton(
        onPressed: () => Navigator.of(context).pop(true),
        style: FilledButton.styleFrom(
          backgroundColor: scheme.onSurface,
          foregroundColor: scheme.surface,
          padding: const EdgeInsets.symmetric(horizontal: 12),
        ),
        child: confirmChild,
      ),
      KlConfirmTone.primary => FilledButton(
        onPressed: () => Navigator.of(context).pop(true),
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 12),
        ),
        child: confirmChild,
      ),
    };
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(KlRadius.xl),
      ),
      title: Text(title, style: theme.textTheme.titleLarge),
      content: Text(
        body,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: scheme.onSurfaceVariant,
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      actions: [
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Navigator.of(context).pop(false),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                ),
                child: Text(cancelLabel),
              ),
            ),
            const SizedBox(width: KlSpacing.betweenButtons),
            Expanded(child: confirm),
          ],
        ),
      ],
    );
  }
}

/// Tombol bergaris merah kecil 44–48 dp (mis. "Tanya Admin", "Nyalakan GPS").
class KlDangerOutlineButton extends StatelessWidget {
  const KlDangerOutlineButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: icon == null ? null : Icon(icon, size: 20),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(KlTapSize.min, KlTapSize.min),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        foregroundColor: scheme.error,
        side: BorderSide(color: scheme.error, width: 2),
        textStyle: Theme.of(context).textTheme.bodySmall
            ?.copyWith(fontWeight: FontWeight.w800),
      ),
    );
  }
}
