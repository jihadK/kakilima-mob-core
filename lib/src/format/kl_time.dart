import '../../l10n/gen/kl_localizations.dart';

/// Jam dinding tanpa tanggal (jadwal lapak, BR-WKT-02: jam setempat lapak).
class KlTime implements Comparable<KlTime> {
  const KlTime(this.hour, this.minute)
    : assert(hour >= 0 && hour < 24),
      assert(minute >= 0 && minute < 60);

  /// Dari teks kabel spec `"HH:mm"`; null bila tidak sah.
  static KlTime? tryParse(String? wire) {
    if (wire == null) return null;
    final m = RegExp(r'^(\d{1,2})[:.](\d{2})$').firstMatch(wire.trim());
    if (m == null) return null;
    final h = int.parse(m.group(1)!);
    final min = int.parse(m.group(2)!);
    if (h > 23 || min > 59) return null;
    return KlTime(h, min);
  }

  final int hour;
  final int minute;

  int get minutes => hour * 60 + minute;

  /// Teks kabel `"16:00"`.
  String get wire =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  /// Tampilan Indonesia `"16.00"`.
  String get label =>
      '${hour.toString().padLeft(2, '0')}.${minute.toString().padLeft(2, '0')}';

  @override
  int compareTo(KlTime other) => minutes.compareTo(other.minutes);

  @override
  bool operator ==(Object other) =>
      other is KlTime && other.hour == hour && other.minute == minute;

  @override
  int get hashCode => Object.hash(hour, minute);

  @override
  String toString() => label;
}

/// Jam tampilan "16.00" dari waktu (sudah dalam zona yang diinginkan).
String klFormatClock(DateTime t) =>
    '${t.hour.toString().padLeft(2, '0')}.${t.minute.toString().padLeft(2, '0')}';

/// Nama hari pendek ISO 1 = Senin … 7 = Minggu.
String klDayShort(KlLocalizations l10n, int day) => switch (day) {
  1 => l10n.dayShort1,
  2 => l10n.dayShort2,
  3 => l10n.dayShort3,
  4 => l10n.dayShort4,
  5 => l10n.dayShort5,
  6 => l10n.dayShort6,
  _ => l10n.dayShort7,
};

String klDayLong(KlLocalizations l10n, int day) => switch (day) {
  1 => l10n.dayLong1,
  2 => l10n.dayLong2,
  3 => l10n.dayLong3,
  4 => l10n.dayLong4,
  5 => l10n.dayLong5,
  6 => l10n.dayLong6,
  _ => l10n.dayLong7,
};

/// Ringkas hari: "Setiap hari", "Sen–Jum", "Sab–Min", rentang berurutan
/// "Sen–Rab", atau daftar "Sen, Rab, Jum".
String klDaysLabel(KlLocalizations l10n, Iterable<int> days) {
  final d = days.toSet().toList()..sort();
  if (d.isEmpty) return '';
  if (d.length == 7) return l10n.dayEveryday;
  if (d.length == 1) return klDayShort(l10n, d.first);
  final consecutive = d.last - d.first == d.length - 1;
  if (consecutive && d.length >= 3) {
    return '${klDayShort(l10n, d.first)}–${klDayShort(l10n, d.last)}';
  }
  if (d.length == 2 && d[0] == 6 && d[1] == 7) return l10n.dayWeekend;
  return d.map((x) => klDayShort(l10n, x)).join(', ');
}
