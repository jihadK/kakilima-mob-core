import 'package:flutter/services.dart';

/// Memuat Plus Jakarta Sans (aset paket ini) & ikon Material ke mesin test,
/// agar tangkapan layar test (golden) memakai huruf asli, bukan kotak Ahem.
Future<void> klLoadTestFonts() async {
  final jakarta = FontLoader('packages/kakilima_core/PlusJakartaSans');
  for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold']) {
    jakarta.addFont(
      rootBundle.load(
        'packages/kakilima_core/assets/fonts/plus_jakarta_sans/PlusJakartaSans-$w.ttf',
      ),
    );
  }
  await jakarta.load();
  try {
    final icons = FontLoader('MaterialIcons')
      ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
    await icons.load();
  } catch (_) {
    // Bundel test tanpa ikon Material: ikon tampil sebagai kotak.
  }
}
