import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/kl_localizations.dart';
import '../theme/kl_tokens.dart';

/// Lipatan "Isian lain (boleh dikosongkan)" (PR-02, DESIGN_SYSTEM v2.4 §6.1):
/// kotak bergaris 1,5 sudut 20, kepala 60 dp (judul 18 tebal + ringkasan 14
/// abu + chevron). Tertutup secara bawaan.
class KlMoreFields extends StatefulWidget {
  const KlMoreFields({
    super.key,
    required this.children,
    this.title,
    this.summary,
    this.initiallyOpen = false,
  });

  final List<Widget> children;
  final String? title;

  /// Ringkasan isi, mis. "Satuan: mangkuk · Stok dihitung".
  final String? summary;
  final bool initiallyOpen;

  @override
  State<KlMoreFields> createState() => KlMoreFieldsState();
}

class KlMoreFieldsState extends State<KlMoreFields> {
  late bool _open = widget.initiallyOpen;

  bool get isOpen => _open;

  /// Buka lipatan (mis. saat galat ada di dalamnya).
  void open() {
    if (!_open) setState(() => _open = true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    // Material (bukan DecoratedBox): riak InkWell / ListTile di dalamnya terlihat.
    return Material(
      color: scheme.surfaceContainerLowest,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(KlRadius.lg),
        side: BorderSide(color: scheme.outline, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            expanded: _open,
            child: InkWell(
              borderRadius: BorderRadius.circular(KlRadius.lg),
              onTap: () => setState(() => _open = !_open),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 60),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.title ??
                                  KlLocalizations.of(context).moreFieldsTitle,
                              style: theme.textTheme.titleSmall,
                            ),
                            if (widget.summary != null &&
                                widget.summary!.isNotEmpty)
                              Text(
                                widget.summary!,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                          ],
                        ),
                      ),
                      AnimatedRotation(
                        turns: _open ? 0.5 : 0,
                        duration: const Duration(milliseconds: 160),
                        child: const Icon(Icons.expand_more_rounded),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (_open)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: widget.children,
              ),
            ),
        ],
      ),
    );
  }
}
