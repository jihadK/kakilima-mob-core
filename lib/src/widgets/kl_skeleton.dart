import 'package:material_ui/material_ui.dart';

import '../theme/kl_theme_extensions.dart';

/// Kotak kerangka (skeleton) untuk keadaan memuat (mockup `.skel`).
class KlSkeleton extends StatelessWidget {
  const KlSkeleton({
    super.key,
    required this.height,
    this.width,
    this.widthFactor,
    this.radius = 8,
  });

  final double height;
  final double? width;

  /// Lebar relatif terhadap induk (0..1), rata kiri.
  final double? widthFactor;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final box = Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: KlColors.of(context).surface2,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
    return ExcludeSemantics(
      child: widthFactor == null
          ? box
          : FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: widthFactor,
              child: box,
            ),
    );
  }
}
