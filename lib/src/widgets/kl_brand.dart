import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/kl_tokens.dart';

/// Ikon gerobak (garis) dari mockup (`#i-gerobak`). Dekoratif.
class KlGerobakIcon extends StatelessWidget {
  const KlGerobakIcon({super.key, this.size = 24, this.color});

  final double size;
  final Color? color;

  static const _svg =
      '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" '
      'stroke="#000" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">'
      '<rect x="9" y="5" width="12" height="9" rx="1.5"/><path d="M9 8H6.5L5 6"/>'
      '<circle cx="12" cy="18" r="2"/><circle cx="18" cy="18" r="2"/>'
      '<path d="M2 11h4M3 14.5h3"/></svg>';

  @override
  Widget build(BuildContext context) {
    final c = color ?? IconTheme.of(context).color ?? Colors.white;
    return ExcludeSemantics(
      child: SvgPicture.string(
        _svg,
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(c, BlendMode.srcIn),
      ),
    );
  }
}

/// Logo app: kotak membulat berisi gerobak. Pembeli oranye (primary),
/// Pedagang cokelat kecap (secondary) — M-05.
class KlAppLogo extends StatelessWidget {
  const KlAppLogo({super.key, this.merchant = false, this.big = false});

  final bool merchant;
  final bool big;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = merchant ? scheme.secondary : scheme.primary;
    final size = big ? 104.0 : 48.0;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(big ? 30 : 14),
        boxShadow: big
            ? [
                BoxShadow(
                  color: bg.withAlpha(77),
                  blurRadius: 30,
                  offset: const Offset(0, 14),
                ),
              ]
            : null,
      ),
      alignment: Alignment.center,
      child: KlGerobakIcon(size: big ? 60 : 28, color: Colors.white),
    );
  }
}

/// Baris merek kecil: logo + "KAKI LIMA" + sub (mis. "Pembeli" / "Pedagang").
class KlBrandRow extends StatelessWidget {
  const KlBrandRow({super.key, required this.subtitle, this.merchant = false});

  final String subtitle;
  final bool merchant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        KlAppLogo(merchant: merchant),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'KAKI LIMA',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                height: 1.15,
              ),
            ),
            Text(
              subtitle,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Lingkaran ikon besar 96dp (layar kosong/error/pembaruan).
enum KlIconTone { primary, info, danger }

class KlBigIcon extends StatelessWidget {
  const KlBigIcon({
    super.key,
    required this.icon,
    this.tone = KlIconTone.primary,
  });

  final IconData icon;
  final KlIconTone tone;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (bg, fg) = switch (tone) {
      KlIconTone.primary => (scheme.primaryContainer, scheme.primary),
      KlIconTone.info => (KlPalette.infoSoft, KlPalette.info),
      KlIconTone.danger => (scheme.errorContainer, scheme.error),
    };
    return Container(
      width: 96,
      height: 96,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Icon(icon, size: 48, color: fg),
    );
  }
}
