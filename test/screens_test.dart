import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kakilima_core/kakilima_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kakilima_core/testing.dart';

import 'support/harness.dart';

void main() {
  const env = KlEnv(
    flavor: KlFlavor.dev,
    apiBaseUrl: 'http://localhost/api/v1',
  );
  const info = KlClientInfo(app: AppId.MERCHANT, appVersion: '1.0.0');

  Future<Widget> splash(
    FakeAdapter adapter,
    List<KlStartupResult> results, {
    KlClientInfo clientInfo = info,
  }) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    return ProviderScope(
      overrides: [
        klEnvProvider.overrideWithValue(env),
        klClientInfoProvider.overrideWithValue(clientInfo),
        klPrefsProvider.overrideWithValue(prefs),
        tokenStorageProvider.overrideWithValue(MemoryTokenStorage()),
        dioProvider.overrideWith((ref) {
          final dio = createKlDio(
            env: env,
            tokenStorage: MemoryTokenStorage(),
            clientInfo: clientInfo,
          );
          dio.httpClientAdapter = adapter;
          return dio;
        }),
      ],
      child: harness(
        KlSplashScreen(
          merchant: true,
          badge: 'Pedagang',
          onResult: (_, r) => results.add(r),
        ),
        merchant: true,
      ),
    );
  }

  // Spinner berputar terus selama memuat; pumpAndSettle tidak pernah selesai.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  group('H01 KlSplashScreen', () {
    testWidgets('memuat lalu memanggil onResult(Ready) sekali', (tester) async {
      usePhoneSize(tester);
      final results = <KlStartupResult>[];
      final adapter = FakeAdapter.always(
        const FakeReply(200, klSampleAppConfigJson),
      );
      await tester.pumpWidget(await splash(adapter, results));
      expect(find.text('KAKI LIMA'), findsOneWidget);
      expect(find.text('Pedagang'), findsOneWidget);
      await settle(tester);
      expect(results, hasLength(1));
      expect(results.single, isA<KlStartupReady>());
      expect(adapter.last.uri.path, '/api/v1/app-config');
    });

    testWidgets('offline tanpa salinan: spanduk + Coba Lagi memanggil ulang', (
      tester,
    ) async {
      usePhoneSize(tester);
      final results = <KlStartupResult>[];
      var online = false;
      final adapter = FakeAdapter(
        (_) => online
            ? const FakeReply(200, klSampleAppConfigJson)
            : const FakeReply.offline(),
      );
      await tester.pumpWidget(await splash(adapter, results));
      await settle(tester);

      expect(find.text('Belum tersambung internet'), findsOneWidget);
      expect(find.text('Coba Lagi'), findsOneWidget);
      expect(results, isEmpty);

      online = true;
      await tester.tap(find.text('Coba Lagi'));
      await settle(tester);
      expect(results.single, isA<KlStartupReady>());
      expect(adapter.requests, hasLength(2));
    });

    testWidgets('versi di bawah minimum -> UpdateRequired', (tester) async {
      usePhoneSize(tester);
      final results = <KlStartupResult>[];
      await tester.pumpWidget(
        await splash(
          FakeAdapter.always(const FakeReply(200, klSampleAppConfigJson)),
          results,
          clientInfo: const KlClientInfo(
            app: AppId.MERCHANT,
            appVersion: '0.1.0',
          ),
        ),
      );
      await settle(tester);
      expect(results.single, isA<KlStartupUpdateRequired>());
    });

    testWidgets('gangguan server: pesan server + Coba Lagi', (tester) async {
      usePhoneSize(tester);
      await tester.pumpWidget(
        await splash(
          FakeAdapter.always(
            const FakeReply(500, {
              'message': 'Maaf, terjadi gangguan. Coba lagi.',
              'code': 'KESALAHAN_SERVER',
            }),
          ),
          [],
        ),
      );
      await settle(tester);
      expect(find.text('Maaf, terjadi gangguan'), findsOneWidget);
      expect(find.text('Coba Lagi'), findsOneWidget);
    });
  });

  group('H13 KlUpdateRequiredScreen', () {
    testWidgets('Perbarui membuka Play Store; gagal = pesan cadangan', (
      tester,
    ) async {
      usePhoneSize(tester);
      final opened = <Uri>[];
      var ok = true;
      await tester.pumpWidget(
        harness(
          KlUpdateRequiredScreen(
            storeUrl: 'https://play.google.com/store/apps/details?id=id.kakilima.merchant',
            appName: 'KAKI LIMA Pedagang',
            openUrl: (uri) async {
              opened.add(uri);
              return ok;
            },
          ),
        ),
      );
      expect(find.text('Ada versi baru'), findsOneWidget);
      await tester.tap(find.text('Perbarui'));
      await tester.pump();
      expect(opened.single.queryParameters['id'], 'id.kakilima.merchant');
      expect(find.byType(SnackBar), findsNothing);

      ok = false;
      await tester.tap(find.text('Perbarui'));
      await tester.pump();
      expect(find.textContaining('Cari "KAKI LIMA Pedagang"'), findsOneWidget);
    });
  });

  group('H02 KlPhoneLoginScreen', () {
    Widget screen(
      List<KlPhone> submitted, {
      Future<void> Function(KlPhone)? onSubmit,
    }) => harness(
      KlPhoneLoginScreen(
        title: 'Masuk untuk mulai jualan',
        lead: 'Ketik nomor HP Anda. Kami kirim kode lewat WhatsApp.',
        brandSubtitle: 'Pedagang',
        merchant: true,
        onSubmit: onSubmit ?? (p) async => submitted.add(p),
      ),
      merchant: true,
    );

    testWidgets('nomor tidak valid -> pesan di bawah isian, tidak dikirim', (
      tester,
    ) async {
      usePhoneSize(tester);
      final submitted = <KlPhone>[];
      await tester.pumpWidget(screen(submitted));
      await tester.enterText(
        find.byKey(const Key('kl-phone-field')),
        '0812 345',
      );
      await tester.tap(find.text('Kirim Kode'));
      await tester.pump();
      expect(
        find.text('Nomor HP tidak valid. Contoh: 0812 3456 7890.'),
        findsOneWidget,
      );
      expect(submitted, isEmpty);

      await tester.enterText(
        find.byKey(const Key('kl-phone-field')),
        '021 555',
      );
      await tester.pump();
      expect(
        find.text('Nomor HP tidak valid. Contoh: 0812 3456 7890.'),
        findsNothing,
        reason: 'pesan hilang saat mengetik lagi',
      );
    });

    testWidgets('nomor valid dinormalkan ke E.164', (tester) async {
      usePhoneSize(tester);
      final submitted = <KlPhone>[];
      await tester.pumpWidget(screen(submitted));
      await tester.enterText(
        find.byKey(const Key('kl-phone-field')),
        '0812-3456-7890',
      );
      await tester.tap(find.text('Kirim Kode'));
      await tester.pump();
      expect(submitted.single.e164, '+6281234567890');
    });

    testWidgets('batas kirim tampil sebagai spanduk & tombol nonaktif', (
      tester,
    ) async {
      usePhoneSize(tester);
      await tester.pumpWidget(
        screen(
          [],
          onSubmit: (_) async {
            throw const KlPhoneSubmitError(
              'Terlalu sering minta kode. Coba lagi pukul 15.10 WIB.',
              blocking: true,
            );
          },
        ),
      );
      await tester.enterText(
        find.byKey(const Key('kl-phone-field')),
        '081234567890',
      );
      await tester.tap(find.text('Kirim Kode'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Coba lagi pukul 15.10'), findsOneWidget);
      final button = tester.widget<FilledButton>(find.byType(FilledButton));
      expect(button.onPressed, isNull);
    });

    testWidgets('tombol pedagang setinggi >= 64', (tester) async {
      usePhoneSize(tester);
      await tester.pumpWidget(screen([]));
      expect(
        tester.getSize(find.byType(FilledButton)).height,
        greaterThanOrEqualTo(64),
      );
    });
  });

  group('H03 KlOtpScreen', () {
    testWidgets('6 angka lengkap memanggil onCompleted; hitung mundur', (
      tester,
    ) async {
      usePhoneSize(tester);
      final codes = <String>[];
      var changed = 0;
      await tester.pumpWidget(
        harness(
          KlOtpScreen(
            phone: KlPhone.tryParse('081234567890')!,
            onCompleted: codes.add,
            onChangeNumber: () => changed++,
          ),
        ),
      );
      expect(find.textContaining('0812-3456-7890'), findsOneWidget);
      expect(find.text('Kirim ulang kode dalam 60 detik'), findsOneWidget);

      await tester.enterText(find.byKey(const Key('kl-otp-field')), '48a29');
      await tester.pump();
      expect(codes, isEmpty);
      await tester.enterText(find.byKey(const Key('kl-otp-field')), '482913');
      await tester.pump();
      expect(codes, ['482913']);

      await tester.pump(const Duration(seconds: 12));
      expect(find.text('Kirim ulang kode dalam 48 detik'), findsOneWidget);
      await tester.pump(const Duration(seconds: 48));
      expect(find.text('Kirim Ulang Kode'), findsOneWidget);

      await tester.tap(find.text('Ganti nomor'));
      expect(changed, 1);
    });
  });
}
