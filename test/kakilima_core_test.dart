import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kakilima_core/kakilima_core.dart';

/// Adapter palsu: merekam request dan membalas status/body tertentu.
class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this.status, this.body);

  final int status;
  final Object body;
  RequestOptions? lastRequest;

  @override
  Future<ResponseBody> fetch(RequestOptions options,
      Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    lastRequest = options;
    return ResponseBody.fromString(jsonEncode(body), status, headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    });
  }

  @override
  void close({bool force = false}) {}
}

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
      final t =
          KlTheme.buyer(brightness: Brightness.dark);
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
      const env = KlEnv(flavor: KlFlavor.prod, apiBaseUrl: 'http://x.id/api/v1');
      expect(env.validate, throwsStateError);
    });
  });

  group('KlApiException.fromResponse', () {
    test('membaca message, code, errors (422)', () {
      final e = KlApiException.fromResponse(422, {
        'message': 'Periksa kembali isian Anda.',
        'code': 'DATA_TIDAK_VALID',
        'errors': {
          'name': ['Nama wajib diisi.']
        },
      });
      expect(e.kind, KlErrorKind.validation);
      expect(e.code, 'DATA_TIDAK_VALID');
      expect(e.firstFieldError('name'), 'Nama wajib diisi.');
    });

    test('pesan cadangan bila body kosong', () {
      final e = KlApiException.fromResponse(503, null);
      expect(e.kind, KlErrorKind.server);
      expect(e.message, KlErrorMessages.server);
    });
  });

  group('createKlDio', () {
    const env = KlEnv(flavor: KlFlavor.dev, apiBaseUrl: 'http://localhost/api/v1');
    const info = KlClientInfo(appVersion: '1.0.0', timezone: 'Asia/Makassar');

    test('mengirim header wajib + Bearer', () async {
      final storage = MemoryTokenStorage('abc');
      final dio = createKlDio(env: env, tokenStorage: storage, clientInfo: info);
      final adapter = _FakeAdapter(200, {'data': {}});
      dio.httpClientAdapter = adapter;

      await dio.get<dynamic>('me');

      final h = adapter.lastRequest!.headers;
      expect(adapter.lastRequest!.uri.toString(), 'http://localhost/api/v1/me');
      expect(h['Authorization'], 'Bearer abc');
      expect(h['Accept'], 'application/json');
      expect(h['X-App-Version'], '1.0.0');
      expect(h['X-App-Platform'], 'android');
      expect(h['X-Timezone'], 'Asia/Makassar');
    });

    test('401 menghapus token dan memberi KlApiException', () async {
      final storage = MemoryTokenStorage('abc');
      var expired = 0;
      final dio = createKlDio(
        env: env,
        tokenStorage: storage,
        clientInfo: info,
        onUnauthorized: () => expired++,
      );
      dio.httpClientAdapter = _FakeAdapter(401, {
        'message': 'Sesi Anda sudah berakhir. Silakan masuk lagi.',
        'code': 'BELUM_MASUK',
      });

      Object? caught;
      try {
        await dio.get<dynamic>('me');
      } catch (e) {
        caught = e;
      }
      final err = KlApiException.from(caught!);
      expect(err.kind, KlErrorKind.unauthorized);
      expect(err.code, 'BELUM_MASUK');
      expect(await storage.read(), isNull);
      expect(expired, 1);
    });
  });

  testWidgets('KlBigButton menampilkan label & tinggi pedagang', (tester) async {
    var tapped = false;
    await tester.pumpWidget(MaterialApp(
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
    ));
    expect(find.text('Mulai Jualan'), findsOneWidget);
    expect(tester.getSize(find.byType(FilledButton)).height, 72);
    await tester.tap(find.byType(FilledButton));
    expect(tapped, isTrue);
  });
}
