import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kakilima_core/kakilima_core.dart';

import 'package:kakilima_core/testing.dart';

void main() {
  const env = KlEnv(
    flavor: KlFlavor.dev,
    apiBaseUrl: 'http://localhost/api/v1',
  );
  const info = KlClientInfo(
    app: AppId.MERCHANT,
    appVersion: '1.0.0',
    timezone: 'Asia/Makassar',
    installId: '3f2b8c1e-9d4a-4e7b-8c2d-1a2b3c4d5e6f',
  );

  ({
    Dio dio,
    FakeAdapter adapter,
    MemoryTokenStorage storage,
    List<String> events,
  })
  build(FakeReply Function(RequestOptions) handler, {String? token}) {
    final events = <String>[];
    final storage = MemoryTokenStorage(token);
    final dio = createKlDio(
      env: env,
      tokenStorage: storage,
      clientInfo: info,
      onUnauthorized: () => events.add('401'),
      onUpdateRequired: () => events.add('426'),
      onAccountDisabled: () => events.add('disabled'),
    );
    final adapter = FakeAdapter(handler);
    dio.httpClientAdapter = adapter;
    return (dio: dio, adapter: adapter, storage: storage, events: events);
  }

  Future<KlApiException> failing(Future<Object?> Function() call) async {
    try {
      await call();
    } catch (e) {
      return KlApiException.from(e);
    }
    fail('seharusnya gagal');
  }

  group('KlHeaderInterceptor', () {
    test(
      'mengirim semua header §7.1 + Bearer untuk endpoint bertoken',
      () async {
        final t = build(
          (_) => const FakeReply(200, {'data': {}}),
          token: 'abc',
        );
        await t.dio.get<dynamic>('me');

        final h = t.adapter.last.headers;
        expect(t.adapter.last.uri.toString(), 'http://localhost/api/v1/me');
        expect(h['Authorization'], 'Bearer abc');
        expect(h['Accept'], 'application/json');
        expect(h['X-App-Id'], 'MERCHANT');
        expect(h['X-App-Version'], '1.0.0');
        expect(h['X-App-Platform'], 'android');
        expect(h['X-Timezone'], 'Asia/Makassar');
        expect(h['X-Install-Id'], info.installId);
      },
    );

    test('zona & id instalasi kosong tidak dikirim', () async {
      final dio = createKlDio(
        env: env,
        tokenStorage: MemoryTokenStorage(),
        clientInfo: const KlClientInfo(
          app: AppId.CUSTOMER,
          appVersion: '1.0.0',
        ),
      );
      final adapter = FakeAdapter.always(const FakeReply(200, {'data': {}}));
      dio.httpClientAdapter = adapter;
      await dio.get<dynamic>('x');
      expect(adapter.last.headers['X-App-Id'], 'CUSTOMER');
      expect(adapter.last.headers.containsKey('X-Timezone'), isFalse);
      expect(adapter.last.headers.containsKey('X-Install-Id'), isFalse);
    });
  });

  group('klien hasil generate', () {
    test(
      'E10 lewat KakilimaApi: path benar, publik tanpa Bearer, terurai',
      () async {
        final t = build(
          (_) => const FakeReply(200, klSampleAppConfigJson),
          token: 'abc',
        );
        final api = createKlApi(t.dio);

        final res = await api.getSistemApi().getAppConfig(
          xAppId: AppId.MERCHANT,
        );

        expect(
          t.adapter.last.uri.toString(),
          'http://localhost/api/v1/app-config',
        );
        expect(
          t.adapter.last.headers.containsKey('Authorization'),
          isFalse,
          reason: 'security: [] di spec = publik',
        );
        expect(t.adapter.last.headers['X-App-Id'], 'MERCHANT');
        expect(res.data!.data.app.minVersion, '1.0.0');
        expect(
          api.dio.interceptors.whereType<BearerAuthInterceptor>(),
          isEmpty,
          reason: 'interceptor auth bawaan generator tidak dipasang',
        );
      },
    );

    test('E19 mengirim q & limit sebagai query', () async {
      final t = build((_) => const FakeReply(200, {'data': []}));
      final res = await createKlApi(t.dio)
          .getReferensiApi()
          .searchAreas(q: 'sukajadi', limit: 20);
      expect(t.adapter.last.uri.path, '/api/v1/areas');
      expect(t.adapter.last.uri.queryParameters, {
        'q': 'sukajadi',
        'limit': '20',
      });
      expect(res.data!.data, isEmpty);
    });
  });

  group('pemetaan error §7.1', () {
    test('401 bertoken: token dihapus, sesi berakhir diumumkan', () async {
      final t = build(
        (_) => const FakeReply(401, {
          'message': 'Sesi Anda sudah berakhir. Silakan masuk lagi.',
          'code': 'BELUM_MASUK',
        }),
        token: 'abc',
      );
      final err = await failing(() => t.dio.get<dynamic>('me'));
      expect(err.kind, KlErrorKind.unauthorized);
      expect(err.hasCode(ErrorCode.BELUM_MASUK), isTrue);
      expect(await t.storage.read(), isNull);
      expect(t.events, ['401']);
    });

    test('426 -> updateRequired + callback H13', () async {
      final t = build(
        (_) => const FakeReply(426, {
          'message':
              'Ada versi baru aplikasi. Perbarui dulu untuk melanjutkan.',
          'code': 'PERLU_PEMBARUAN',
        }),
      );
      final err = await failing(
        () => createKlApi(t.dio).getReferensiApi().listCategories(),
      );
      expect(err.kind, KlErrorKind.updateRequired);
      expect(err.statusCode, 426);
      expect(t.events, ['426']);
    });

    test('403 AKUN_DINONAKTIFKAN -> accountDisabled + callback H12', () async {
      final t = build(
        (_) => const FakeReply(403, {
          'message': 'Akun Anda dinonaktifkan. Hubungi Admin KAKI LIMA.',
          'code': 'AKUN_DINONAKTIFKAN',
        }),
      );
      final err = await failing(() => t.dio.get<dynamic>('me'));
      expect(err.kind, KlErrorKind.accountDisabled);
      expect(t.events, ['disabled']);
    });

    test('403 TIDAK_DIIZINKAN tetap forbidden', () {
      final e = KlApiException.fromResponse(403, {'code': 'TIDAK_DIIZINKAN'});
      expect(e.kind, KlErrorKind.forbidden);
      expect(e.message, KlErrorMessages.forbidden);
    });

    test('422 konflik app (errors.app / errors.X-App-Id)', () {
      final body = KlApiException.fromResponse(422, {
        'message': 'Periksa kembali isian Anda.',
        'code': 'DATA_TIDAK_VALID',
        'errors': {
          'app': ['Aplikasi tidak dikenal.'],
        },
      });
      final header = KlApiException.fromResponse(422, {
        'code': 'DATA_TIDAK_VALID',
        'errors': {
          'X-App-Id': ['Aplikasi tidak dikenal.'],
        },
      });
      final field = KlApiException.fromResponse(422, {
        'code': 'DATA_TIDAK_VALID',
        'errors': {
          'q': ['Ketik minimal 3 huruf nama daerah.'],
        },
      });
      expect(body.isAppConflict, isTrue);
      expect(header.isAppConflict, isTrue);
      expect(field.isAppConflict, isFalse);
      expect(field.firstFieldError('q'), 'Ketik minimal 3 huruf nama daerah.');
    });

    test(
      '429 membaca retry_after dari body, cadangan header Retry-After',
      () async {
        final fromBody = KlApiException.fromResponse(429, {
          'message': 'Tunggu 40 detik sebelum minta kode lagi.',
          'code': 'OTP_TUNGGU',
          'retry_after': 40,
        });
        expect(fromBody.retryAfter, const Duration(seconds: 40));
        expect(fromBody.message, 'Tunggu 40 detik sebelum minta kode lagi.');

        final t = build(
          (_) => const FakeReply(
            429,
            {'code': 'TERLALU_BANYAK_PERMINTAAN'},
            {
              'retry-after': ['30'],
            },
          ),
        );
        final err = await failing(() => t.dio.get<dynamic>('areas'));
        expect(err.kind, KlErrorKind.tooManyRequests);
        expect(err.retryAfter, const Duration(seconds: 30));
        expect(err.message, KlErrorMessages.tooManyRequests);
      },
    );

    test('410 OTP_KEDALUWARSA -> expired', () {
      final e = KlApiException.fromResponse(410, {
        'message': 'Kode sudah tidak berlaku. Minta kode baru.',
        'code': 'OTP_KEDALUWARSA',
      });
      expect(e.kind, KlErrorKind.expired);
    });

    test('tanpa sinyal -> offline', () async {
      final t = build((_) => const FakeReply.offline());
      final err = await failing(() => t.dio.get<dynamic>('categories'));
      expect(err.kind, KlErrorKind.offline);
      expect(err.isOffline, isTrue);
      expect(err.message, KlErrorMessages.offline);
    });

    test('5xx tanpa body memakai pesan cadangan', () {
      final e = KlApiException.fromResponse(503, null);
      expect(e.kind, KlErrorKind.server);
      expect(e.message, KlErrorMessages.server);
    });

    test('toString tidak memuat pesan (aman untuk log)', () {
      final e = KlApiException.fromResponse(422, {'message': 'rahasia'});
      expect(e.toString(), isNot(contains('rahasia')));
    });
  });
}
