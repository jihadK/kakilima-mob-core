/// Nomor HP seluler Indonesia (AT-02, D-09) — aturan sama dengan backend
/// (`web/kakilima/src/domain/phone.rs`) agar app bisa menolak lebih awal.
///
/// Diterima: `0812…`, `62812…`, `+62812…`, `812…`, dengan spasi, `-`, `.`,
/// `(`, `)` di antara angka. Hanya seluler (`+628…`), **9–12 digit setelah +62**.
/// Server tetap memvalidasi ulang (E01 422 `NOMOR_TIDAK_VALID`).
class KlPhone {
  const KlPhone._(this.e164);

  static const nationalDigitsMin = 9;
  static const nationalDigitsMax = 12;

  /// `+6281234567890`.
  final String e164;

  /// Null bila tidak valid.
  static KlPhone? tryParse(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return null;
    final hasPlus = trimmed.startsWith('+');
    final rest = hasPlus ? trimmed.substring(1) : trimmed;
    final digits = StringBuffer();
    for (final rune in rest.runes) {
      final c = String.fromCharCode(rune);
      if (RegExp(r'[0-9]').hasMatch(c)) {
        digits.write(c);
      } else if (!' -.()\u00a0'.contains(c)) {
        return null;
      }
    }
    final all = digits.toString();
    if (all.isEmpty) return null;
    String national;
    if (hasPlus) {
      if (!all.startsWith('62')) return null;
      national = all.substring(2);
    } else if (all.startsWith('62')) {
      national = all.substring(2);
    } else if (all.startsWith('0')) {
      national = all.substring(1);
    } else {
      national = all;
    }
    if (!national.startsWith('8')) return null;
    if (national.length < nationalDigitsMin ||
        national.length > nationalDigitsMax) {
      return null;
    }
    return KlPhone._('+62$national');
  }

  static bool isValid(String input) => tryParse(input) != null;

  /// Digit setelah `+62`.
  String get national => e164.substring(3);

  /// Tampilan lokal `0812-3456-7890`.
  String get localDisplay {
    final local = '0$national';
    final head = local.substring(0, 4);
    final rest = local.substring(4);
    final split = rest.length <= 6 ? 3 : 4;
    return '$head-${rest.substring(0, split)}-${rest.substring(split)}';
  }

  @override
  bool operator ==(Object other) => other is KlPhone && other.e164 == e164;

  @override
  int get hashCode => e164.hashCode;

  @override
  String toString() => e164;
}
