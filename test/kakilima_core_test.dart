import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kakilima_core/kakilima_core.dart';

void main() {
  group('formatRupiah', () {
    test('format sesuai design system', () {
      expect(formatRupiah(0), 'Rp0');
      expect(formatRupiah(500), 'Rp500');
      expect(formatRupiah(12000), 'Rp12.000');
      expect(formatRupiah(1250000), 'Rp1.250.000');
      expect(formatRupiah(-15000), '-Rp15.000');
    });
  });

  group('KlTheme', () {
    test('pembeli: teks dasar 16, tombol 56, warna primer Oranye Sambal', () {
      final t = KlTheme.buyer();
      expect(t.colorScheme.primary, KlPalette.primary);
      expect(t.scaffoldBackgroundColor, KlPalette.bg);
      expect(t.textTheme.bodyMedium?.fontSize, 16);
      expect(t.textTheme.bodyMedium?.fontFamily, KlTypography.fontFamily);
      expect(t.extension<KlMetrics>()?.buttonHeight, 56);
      expect(t.extension<KlColors>()?.success, KlPalette.success);
    });

    test('pedagang: teks dasar 18, tombol >= 64', () {
      final t = KlTheme.merchant();
      expect(t.textTheme.bodyMedium?.fontSize, 18);
      final metrics = t.extension<KlMetrics>()!;
      expect(metrics.buttonHeight, greaterThanOrEqualTo(64));
      expect(metrics.bigButtonHeight, greaterThanOrEqualTo(64));
      expect(metrics.screenPadding, 16);
    });

    test('varian gelap', () {
      final t = KlTheme.buyer(brightness: Brightness.dark);
      expect(t.colorScheme.primary, KlPalette.primaryDark);
      expect(t.extension<KlColors>()?.heroTop, KlPalette.heroTopDark);
    });
  });

  group('KlEnv', () {
    test('bawaan dev memakai alamat emulator', () {
      final env = KlEnv.fromEnvironment();
      expect(env.flavor, KlFlavor.dev);
      expect(env.apiBaseUrl, KlEnv.defaultDevBaseUrl);
    });

    test('prod wajib https', () {
      const env = KlEnv(
        flavor: KlFlavor.prod,
        apiBaseUrl: 'http://x.id/api/v1',
      );
      expect(env.validate, throwsStateError);
    });
  });

  testWidgets('KlBigButton menampilkan label & tinggi pedagang', (
    tester,
  ) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: KlTheme.merchant(),
        home: Scaffold(
          body: KlBigButton(
            label: 'Mulai Jualan',
            icon: Icons.play_arrow_rounded,
            tone: KlButtonTone.success,
            size: KlButtonSize.xlarge,
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );
    expect(find.text('Mulai Jualan'), findsOneWidget);
    expect(tester.getSize(find.byType(FilledButton)).height, 72);
    await tester.tap(find.byType(FilledButton));
    expect(tapped, isTrue);
  });
}
