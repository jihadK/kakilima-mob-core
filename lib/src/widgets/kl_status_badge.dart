import 'package:material_ui/material_ui.dart';

import '../theme/kl_status_colors.dart';

/// Chip status: titik + label. Label selalu tampil (warna bukan satu-satunya penanda).
///
/// [pulse] membuat titik berkedip pelan (chip "Sedang Berjualan", §2.3); mati
/// otomatis bila pengguna memilih kurangi animasi. [large] untuk hero Detail Lapak.
class KlStatusBadge extends StatelessWidget {
  const KlStatusBadge({
    super.key,
    required this.label,
    required this.tone,
    this.pulse = false,
    this.large = false,
  });

  final String label;
  final KlStatusTone tone;
  final bool pulse;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style =
        (large ? theme.textTheme.bodyMedium : theme.textTheme.labelMedium)
            ?.copyWith(color: tone.foreground, fontWeight: FontWeight.w700);
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final dot = Container(
      width: large ? 9 : 8,
      height: large ? 9 : 8,
      decoration: BoxDecoration(color: tone.dot, shape: BoxShape.circle),
    );
    return Container(
      padding: large
          ? const EdgeInsets.symmetric(horizontal: 14, vertical: 7)
          : const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: tone.background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (pulse && !reduceMotion) _PulsingDot(child: dot) else dot,
          SizedBox(width: large ? 8 : 6),
          Flexible(
            child: Text(label, style: style, overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}

class _PulsingDot extends StatefulWidget {
  const _PulsingDot({required this.child});

  final Widget child;

  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: Tween<double>(begin: 1, end: 0.35).animate(_c),
    child: widget.child,
  );
}
