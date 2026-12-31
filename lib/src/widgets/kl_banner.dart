import 'package:material_ui/material_ui.dart';

import '../theme/kl_status_colors.dart';
import '../theme/kl_theme_extensions.dart';
import '../theme/kl_tokens.dart';

enum KlBannerTone { info, warn, danger }

/// Spanduk info / peringatan / bahaya (mockup `.banner`): ikon + judul tebal + isi.
class KlBanner extends StatelessWidget {
  const KlBanner({
    super.key,
    required this.tone,
    required this.icon,
    this.title,
    required this.body,
    this.actions = const [],
  });

  final KlBannerTone tone;
  final IconData icon;
  final String? title;
  final String body;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final kl = KlColors.of(context);
    final (bg, fg, iconColor, border) = switch (tone) {
      KlBannerTone.info => (
        kl.infoSoft,
        theme.colorScheme.onSurface,
        kl.info,
        null,
      ),
      KlBannerTone.warn => (
        KlStatusTone.kuning.background,
        KlStatusTone.kuning.foreground,
        KlStatusTone.kuning.foreground,
        KlStatusTone.kuning.dot,
      ),
      KlBannerTone.danger => (
        kl.dangerSoft,
        KlStatusTone.merah.foreground,
        KlStatusTone.merah.foreground,
        KlStatusTone.merah.dot,
      ),
    };
    final small = theme.textTheme.bodySmall?.copyWith(color: fg, height: 1.5);
    return Semantics(
      container: true,
      liveRegion: tone != KlBannerTone.info,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(KlRadius.lg),
          border: border == null ? null : Border.all(color: border, width: 1.5),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: iconColor),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title != null)
                    Text(
                      title!,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: fg,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  Text(body, style: small),
                  if (actions.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Wrap(spacing: 8, runSpacing: 8, children: actions),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Pita gelap "Tidak ada internet" di atas layar (mockup `.offline-bar`).
class KlOfflineBar extends StatelessWidget {
  const KlOfflineBar({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final kl = KlColors.of(context);
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        color: kl.ink,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          children: [
            Icon(Icons.wifi_off_rounded, size: 20, color: kl.onInk),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: kl.onInk, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Isi layar kosong / error / offline di tengah: ikon besar + judul + teks + aksi.
class KlStateMessage extends StatelessWidget {
  const KlStateMessage({
    super.key,
    required this.icon,
    required this.title,
    this.body,
    this.tone = KlBannerTone.info,
    this.action,
  });

  final IconData icon;
  final String title;
  final String? body;
  final KlBannerTone tone;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final kl = KlColors.of(context);
    final (bg, fg) = switch (tone) {
      KlBannerTone.info => (kl.infoSoft, kl.info),
      KlBannerTone.warn => (kl.warningSoft, kl.warning),
      KlBannerTone.danger => (kl.dangerSoft, scheme.error),
    };
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Icon(icon, size: 48, color: fg),
        ),
        const SizedBox(height: KlSpacing.lg),
        Text(
          title,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(fontSize: 22),
        ),
        if (body != null) ...[
          const SizedBox(height: KlSpacing.sm),
          Text(
            body!,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
        if (action != null) ...[const SizedBox(height: KlSpacing.xl), action!],
      ],
    );
  }
}
