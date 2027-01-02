import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/kl_localizations.dart';
import '../format/kl_time.dart';
import '../theme/kl_theme_extensions.dart';
import '../theme/kl_tokens.dart';
import 'kl_sheets.dart';

/// Chip pilihan 48 dp bergaris; terpilih = oranye pekat + teks putih (+ centang).
class KlPickChip extends StatelessWidget {
  const KlPickChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.check = false,
    this.dim = false,
    this.height = KlTapSize.min,
    this.trailing,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  /// Tampilkan ikon centang saat terpilih (chip hari).
  final bool check;

  /// Sedikit redup (jam jarang dipakai).
  final bool dim;
  final double height;

  /// Teks kecil tambahan (mis. "bawaan").
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final fg = selected
        ? scheme.onPrimary
        : dim
        ? scheme.onSurfaceVariant
        : scheme.onSurface;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? scheme.primary : scheme.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(KlRadius.md),
          side: selected
              ? BorderSide.none
              : BorderSide(color: scheme.outline, width: 1.5),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(KlRadius.md),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: height, minWidth: 48),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (check && selected) ...[
                    Icon(Icons.check_rounded, size: 18, color: fg),
                    const SizedBox(width: 2),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: fg,
                        fontWeight: dim ? FontWeight.w500 : FontWeight.w800,
                      ),
                    ),
                  ),
                  if (trailing != null) ...[
                    const SizedBox(width: 4),
                    Text(
                      trailing!,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: fg,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Pemilih hari (DESIGN_SYSTEM v2.4 §6.1): chip cepat **Setiap hari · Sen–Jum
/// · Sab–Min**, lalu kisi 4 kolom berisi 7 chip hari (ISO 1 = Senin).
class KlDayChips extends StatelessWidget {
  const KlDayChips({
    super.key,
    required this.days,
    required this.onChanged,
    this.showQuick = true,
  });

  final Set<int> days;
  final ValueChanged<Set<int>> onChanged;
  final bool showQuick;

  static const everyday = {1, 2, 3, 4, 5, 6, 7};
  static const weekdays = {1, 2, 3, 4, 5};
  static const weekend = {6, 7};

  bool _same(Set<int> a) => a.length == days.length && a.containsAll(days);

  @override
  Widget build(BuildContext context) {
    final l10n = KlLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showQuick) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (label, set) in [
                (l10n.dayEveryday, everyday),
                (l10n.dayWeekdays, weekdays),
                (l10n.dayWeekend, weekend),
              ])
                KlPickChip(
                  label: label,
                  selected: _same(set),
                  height: 44,
                  onTap: () => onChanged({...set}),
                ),
            ],
          ),
          const SizedBox(height: 10),
        ],
        LayoutBuilder(
          builder: (context, c) {
            const gap = 8.0;
            final w = (c.maxWidth - gap * 3) / 4;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (var d = 1; d <= 7; d++)
                  SizedBox(
                    width: w,
                    child: KlPickChip(
                      label: klDayShort(l10n, d),
                      selected: days.contains(d),
                      check: true,
                      onTap: () {
                        final next = {...days};
                        if (!next.remove(d)) next.add(d);
                        onChanged(next);
                      },
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

/// Baris info biru ikon bulan: "Selesai besok pagi (lewat tengah malam)".
class KlNextDayNote extends StatelessWidget {
  const KlNextDayNote({super.key, this.detail});

  /// Mis. "(Minggu 02.00)"; bawaan "(lewat tengah malam)".
  final String? detail;

  @override
  Widget build(BuildContext context) {
    final l10n = KlLocalizations.of(context);
    final kl = KlColors.of(context);
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: kl.infoSoft,
        borderRadius: BorderRadius.circular(KlRadius.md),
      ),
      child: Row(
        children: [
          Icon(Icons.dark_mode_outlined, color: kl.info, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: l10n.timeNextDay,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  TextSpan(text: ' ${detail ?? l10n.timeNextDayDetail}'),
                ],
              ),
              style: theme.textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

/// Dua tombol jam besar berdampingan **Mulai 16.00** · **Selesai 21.00** (64 dp).
class KlTimeRangeButtons extends StatelessWidget {
  const KlTimeRangeButtons({
    super.key,
    required this.start,
    required this.end,
    required this.onTapStart,
    required this.onTapEnd,
  });

  final KlTime start;
  final KlTime end;
  final VoidCallback onTapStart;
  final VoidCallback onTapEnd;

  @override
  Widget build(BuildContext context) {
    final l10n = KlLocalizations.of(context);
    Widget btn(String small, KlTime t, VoidCallback onTap) => Expanded(
      child: Semantics(
        button: true,
        label: '$small ${t.label}',
        excludeSemantics: true,
        child: OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(KlTapSize.buttonLarge),
            padding: const EdgeInsets.symmetric(vertical: 6),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                small,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                t.label,
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontSize: 22, fontWeight: FontWeight.w800),
              ),
            ],
          ),
        ),
      ),
    );
    return Row(
      children: [
        btn(l10n.timeStart, start, onTapStart),
        const SizedBox(width: KlSpacing.betweenButtons),
        btn(l10n.timeEnd, end, onTapEnd),
      ],
    );
  }
}

/// Lembar **Pilih jam** (tanpa roda gulir): kisi jam 00–23 (6 kolom, chip 48),
/// menit .00 .15 .30 .45 (4 chip 56), tombol **Pakai 16.00** 64 dp.
///
/// [nightStart]: untuk jam selesai — bila jam terpilih ≤ jam ini tampil
/// "Selesai besok pagi". [nightDetail] membuat teks detailnya.
Future<KlTime?> showKlTimeGridSheet(
  BuildContext context, {
  required String title,
  required KlTime initial,
  String? subtitle,
  KlTime? nightStart,
  String Function(KlTime picked)? nightDetail,
}) {
  return showKlSheet<KlTime>(
    context,
    builder: (ctx) => _TimeGrid(
      title: title,
      subtitle: subtitle,
      initial: initial,
      nightStart: nightStart,
      nightDetail: nightDetail,
    ),
  );
}

class _TimeGrid extends StatefulWidget {
  const _TimeGrid({
    required this.title,
    required this.initial,
    this.subtitle,
    this.nightStart,
    this.nightDetail,
  });

  final String title;
  final String? subtitle;
  final KlTime initial;
  final KlTime? nightStart;
  final String Function(KlTime picked)? nightDetail;

  @override
  State<_TimeGrid> createState() => _TimeGridState();
}

class _TimeGridState extends State<_TimeGrid> {
  late int _h = widget.initial.hour;
  late int _m = (widget.initial.minute ~/ 15) * 15;

  @override
  Widget build(BuildContext context) {
    final l10n = KlLocalizations.of(context);
    final theme = Theme.of(context);
    final picked = KlTime(_h, _m);
    final night =
        widget.nightStart != null && picked.compareTo(widget.nightStart!) <= 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.title, style: theme.textTheme.headlineSmall),
        if (widget.subtitle != null)
          Text(
            widget.subtitle!,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, c) {
            const gap = 8.0;
            final w = (c.maxWidth - gap * 5) / 6;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (var h = 0; h < 24; h++)
                  SizedBox(
                    width: w,
                    child: KlPickChip(
                      label: h.toString().padLeft(2, '0'),
                      selected: h == _h,
                      dim: h < 5 || h > 22,
                      onTap: () => setState(() => _h = h),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 14),
        Text(
          l10n.timeMinute,
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            for (final m in const [0, 15, 30, 45]) ...[
              if (m > 0) const SizedBox(width: 8),
              Expanded(
                child: KlPickChip(
                  label: '.${m.toString().padLeft(2, '0')}',
                  selected: m == _m,
                  height: KlTapSize.button,
                  onTap: () => setState(() => _m = m),
                ),
              ),
            ],
          ],
        ),
        if (night) ...[
          const SizedBox(height: 12),
          KlNextDayNote(detail: widget.nightDetail?.call(picked)),
        ],
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: () => Navigator.of(context).pop(picked),
          icon: const Icon(Icons.check_rounded),
          label: Text(l10n.timeUse(picked.label)),
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(KlTapSize.buttonLarge),
          ),
        ),
      ],
    );
  }
}
