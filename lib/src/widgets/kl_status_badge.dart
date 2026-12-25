import 'package:material_ui/material_ui.dart';

import '../theme/kl_status_colors.dart';

/// Chip status: titik + label. Label selalu tampil (warna bukan satu-satunya penanda).
class KlStatusBadge extends StatelessWidget {
  const KlStatusBadge({super.key, required this.label, required this.tone});

  final String label;
  final KlStatusTone tone;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelMedium?.copyWith(
          color: tone.foreground,
          fontWeight: FontWeight.w700,
        );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: tone.background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: tone.dot, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(label, style: style),
        ],
      ),
    );
  }
}
