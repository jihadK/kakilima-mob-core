import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/kl_localizations.dart';
import '../theme/kl_theme_extensions.dart';

/// Sakelar Tersedia / Habis (DESIGN_SYSTEM v2.4 §6.1, §9): jalur 64×36, label
/// 14 tebal di bawahnya, area sentuh ≥ 72×72 (terpisah dari ketukan baris).
///
/// Dipakai juga untuk sakelar besar lain (mis. "Saya bisa mengantar") dengan
/// [showLabel] = false dan [semanticLabel] sendiri.
class KlAvailabilitySwitch extends StatelessWidget {
  const KlAvailabilitySwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.name,
    this.showLabel = true,
    this.semanticLabel,
  });

  final bool value;

  /// `null` = nonaktif.
  final ValueChanged<bool>? onChanged;

  /// Nama dagangan untuk label pembaca layar.
  final String? name;
  final bool showLabel;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = KlLocalizations.of(context);
    final kl = KlColors.of(context);
    final scheme = Theme.of(context).colorScheme;
    final enabled = onChanged != null;
    final label =
        semanticLabel ??
        (name == null
            ? null
            : value
            ? l10n.availabilitySemanticOn(name!)
            : l10n.availabilitySemanticOff(name!));
    final track = AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: 64,
      height: 36,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: !enabled
            ? scheme.surfaceContainer
            : value
            ? kl.success
            : scheme.outline.withAlpha(110),
        borderRadius: BorderRadius.circular(18),
      ),
      child: AnimatedAlign(
        duration: const Duration(milliseconds: 160),
        alignment: value ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(40),
                blurRadius: 3,
                offset: const Offset(0, 1),
              ),
            ],
          ),
        ),
      ),
    );
    return Semantics(
      toggled: value,
      enabled: enabled,
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: enabled ? () => onChanged!(!value) : null,
        borderRadius: BorderRadius.circular(18),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 76, minHeight: 72),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              track,
              if (showLabel) ...[
                const SizedBox(height: 4),
                Text(
                  value ? l10n.availableLabel : l10n.unavailableLabel,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: value ? kl.success : scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
