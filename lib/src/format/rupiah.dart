/// Format Rupiah sesuai design system: `Rp12.000` (tanpa spasi, titik ribuan, tanpa desimal).
String formatRupiah(num amount) {
  final negative = amount < 0;
  final digits = amount.abs().round().toString();
  final buf = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buf.write('.');
    buf.write(digits[i]);
  }
  return '${negative ? '-' : ''}Rp$buf';
}
