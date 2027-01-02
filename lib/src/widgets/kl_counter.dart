import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/kl_localizations.dart';
import '../theme/kl_tokens.dart';

/// Penghitung − angka + (DESIGN_SYSTEM v2.4 §6.1): tombol 56 bergaris 2 dp,
/// angka 26 tebal di kotak bergaris oranye yang bisa diketik.
///
/// [step] boleh pecahan (mis. 0,5 km); angka tampil dengan koma desimal.
class KlCounter extends StatefulWidget {
  const KlCounter({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 9999,
    this.step = 1,
    this.suffix,
    this.semanticLabel,
  });

  final num value;
  final ValueChanged<num> onChanged;
  final num min;
  final num max;
  final num step;

  /// Mis. "km".
  final String? suffix;
  final String? semanticLabel;

  @override
  State<KlCounter> createState() => _KlCounterState();
}

class _KlCounterState extends State<KlCounter> {
  late final TextEditingController _c = TextEditingController(
    text: _fmt(widget.value),
  );
  final _focus = FocusNode();

  bool get _decimal => widget.step is double || widget.step % 1 != 0;

  String _fmt(num v) => _decimal
      ? (v % 1 == 0 ? v.toInt().toString() : v.toString().replaceAll('.', ','))
      : v.toInt().toString();

  @override
  void didUpdateWidget(KlCounter old) {
    super.didUpdateWidget(old);
    if (!_focus.hasFocus && old.value != widget.value) {
      _c.text = _fmt(widget.value);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _set(num v) {
    final clamped = v.clamp(widget.min, widget.max);
    _c.text = _fmt(clamped);
    widget.onChanged(clamped);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = KlLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final big = Theme.of(context).textTheme.headlineSmall
        ?.copyWith(fontSize: 26, fontWeight: FontWeight.w800);

    Widget btn(IconData icon, String label, VoidCallback? onTap) => SizedBox(
      width: KlTapSize.button,
      height: KlTapSize.button,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: const Size(KlTapSize.button, KlTapSize.button),
        ),
        child: Icon(icon, size: 28, semanticLabel: label),
      ),
    );

    return Semantics(
      label: widget.semanticLabel,
      child: Row(
        children: [
          btn(
            Icons.remove_rounded,
            l10n.counterMinus,
            widget.value > widget.min
                ? () => _set(widget.value - widget.step)
                : null,
          ),
          const SizedBox(width: KlSpacing.sm),
          Expanded(
            child: TextField(
              controller: _c,
              focusNode: _focus,
              textAlign: TextAlign.center,
              style: big,
              keyboardType: TextInputType.numberWithOptions(decimal: _decimal),
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  _decimal ? RegExp(r'[0-9,.]') : RegExp(r'[0-9]'),
                ),
              ],
              onChanged: (t) {
                final v = num.tryParse(t.replaceAll(',', '.'));
                if (v != null) {
                  widget.onChanged(v.clamp(widget.min, widget.max));
                }
              },
              decoration: InputDecoration(
                suffixText: widget.suffix,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(KlRadius.md),
                  borderSide: BorderSide(color: scheme.primary, width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(KlRadius.md),
                  borderSide: BorderSide(color: scheme.primary, width: 2.5),
                ),
              ),
            ),
          ),
          const SizedBox(width: KlSpacing.sm),
          btn(
            Icons.add_rounded,
            l10n.counterPlus,
            widget.value < widget.max
                ? () => _set(widget.value + widget.step)
                : null,
          ),
        ],
      ),
    );
  }
}
