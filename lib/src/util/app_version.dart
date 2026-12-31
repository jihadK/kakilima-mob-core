/// Versi `MAJOR.MINOR.PATCH` (metadata `+build` diabaikan) untuk membandingkan
/// versi app dengan `min_version` / `latest_version` dari E10.
class KlAppVersion implements Comparable<KlAppVersion> {
  const KlAppVersion(this.major, this.minor, this.patch);

  /// Null bila [raw] bukan `angka.angka.angka`.
  static KlAppVersion? tryParse(String raw) {
    final m = RegExp(r'^\s*(\d+)\.(\d+)\.(\d+)(?:[+-][0-9A-Za-z.-]*)?\s*$')
        .firstMatch(raw);
    if (m == null) return null;
    return KlAppVersion(
      int.parse(m.group(1)!),
      int.parse(m.group(2)!),
      int.parse(m.group(3)!),
    );
  }

  final int major;
  final int minor;
  final int patch;

  @override
  int compareTo(KlAppVersion other) {
    if (major != other.major) return major.compareTo(other.major);
    if (minor != other.minor) return minor.compareTo(other.minor);
    return patch.compareTo(other.patch);
  }

  bool operator <(KlAppVersion other) => compareTo(other) < 0;

  @override
  bool operator ==(Object other) =>
      other is KlAppVersion && compareTo(other) == 0;

  @override
  int get hashCode => Object.hash(major, minor, patch);

  @override
  String toString() => '$major.$minor.$patch';
}

/// True bila [current] di bawah [minimum]. Versi yang tidak bisa dibaca
/// diperlakukan seperti server (D-21): versi app rusak = perlu pembaruan;
/// `min_version` rusak dari server = diabaikan (tidak memblokir pengguna).
bool isBelowMinVersion(String current, String minimum) {
  final min = KlAppVersion.tryParse(minimum);
  if (min == null) return false;
  final cur = KlAppVersion.tryParse(current);
  if (cur == null) return true;
  return cur < min;
}
