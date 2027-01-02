import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/kl_localizations.dart';
import '../theme/kl_status_colors.dart';
import '../theme/kl_theme_extensions.dart';

/// Nada tag non-status (DESIGN_SYSTEM v2.4 §6.1).
enum KlTagTone {
  /// "Diubah Admin": bergaris biru, teks biru.
  admin,

  /// "Utama": isi oranye lembut, teks oranye tua.
  primary,

  /// "Stok 12": isi `--c-surface-2`.
  neutral,

  /// "Sedang dipakai": chip hijau muda.
  success,
}

/// Tag kecil non-status (tidak bisa diketuk). Ikon opsional.
class KlTag extends StatelessWidget {
  const KlTag({
    super.key,
    required this.label,
    this.tone = KlTagTone.neutral,
    this.icon,
  });

  final String label;
  final KlTagTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final kl = KlColors.of(context);
    final scheme = Theme.of(context).colorScheme;
    final (bg, fg, border) = switch (tone) {
      KlTagTone.admin => (Colors.transparent, kl.info, kl.info),
      KlTagTone.primary => (
        scheme.primaryContainer,
        const Color(0xFF9A3412),
        null,
      ),
      KlTagTone.neutral => (kl.surface2, scheme.onSurface, null),
      KlTagTone.success => (
        KlStatusTone.hijauMuda.background,
        KlStatusTone.hijauMuda.foreground,
        null,
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: border == null ? null : Border.all(color: border, width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: fg),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium
                  ?.copyWith(color: fg, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}

/// Tag "Diubah Admin" (AT2-24, KPT-160): tampil bila server mengirim
/// `updated_by_admin = true` (dihitung server: 7 hari / sampai pedagang mengubah).
class KlAdminTag extends StatelessWidget {
  const KlAdminTag({super.key});

  @override
  Widget build(BuildContext context) => KlTag(
    label: KlLocalizations.of(context).adminTag,
    tone: KlTagTone.admin,
    icon: Icons.admin_panel_settings_outlined,
  );
}

/// Penanda "Menunggu sinyal" (perubahan diantri, NFR-04).
class KlPendingSignal extends StatelessWidget {
  const KlPendingSignal({super.key});

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.schedule_rounded, size: 16, color: muted),
        const SizedBox(width: 4),
        Text(
          KlLocalizations.of(context).pendingSignal,
          style: Theme.of(context).textTheme.labelMedium
              ?.copyWith(color: muted),
        ),
      ],
    );
  }
}
