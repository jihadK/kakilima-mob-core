import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/kl_theme_extensions.dart';

/// Ilustrasi gerobak bakso & Pak Kumis (doc/uiux/assets/ilustrasi-gerobak.svg).
/// Dekoratif: disembunyikan dari pembaca layar.
class KlCartIllustration extends StatelessWidget {
  const KlCartIllustration({super.key, this.width = 330});

  static const assetPath =
      'packages/kakilima_core/assets/illustrations/ilustrasi-gerobak.svg';

  final double width;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SvgPicture.asset(
        assetPath,
        width: width,
        fit: BoxFit.contain,
      ),
    );
  }
}

/// Latar hero bergradasi peach -> krem (§6 Hero). Status bar ikut `heroTop`.
class KlHeroBackground extends StatelessWidget {
  const KlHeroBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final kl = KlColors.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: (dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
          .copyWith(statusBarColor: kl.heroTop),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: kl.heroGradient,
          ),
        ),
        child: child,
      ),
    );
  }
}
