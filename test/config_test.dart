import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:kakilima_core/kakilima_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/container.dart';

import 'package:kakilima_core/testing.dart';

void main() {
  const env = KlEnv(
    flavor: KlFlavor.dev,
    apiBaseUrl: 'http://localhost/api/v1',
  );
  const info = KlClientInfo(app: AppId.CUSTOMER, appVersion: '1.0.0');

  Future<(KlAppConfigRepository, FakeAdapter)> repo(
    FakeReply Function() reply,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final dio = createKlDio(
      env: env,
      tokenStorage: MemoryTokenStorage(),
      clientInfo: info,
    );
    final adapter = FakeAdapter((_) => reply());
    dio.httpClientAdapter = adapter;
    return (
      KlAppConfigRepository(
        api: createKlApi(dio),
        prefs: prefs,
        clientInfo: info,
      ),
      adapter,
    );
  }

  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('KlAppConfig (E10, D-28)', () {
    test('pembaca bertipe per kode parameter; kunci asing diabaikan', () async {
      final (r, adapter) = await repo(
        () => const FakeReply(200, klSampleAppConfigJson),
      );
      final c = await r.load();

      expect(adapter.last.headers['X-App-Id'], 'CUSTOMER');
      expect(c.fromCache, isFalse);
      expect(c.intParam(KlParamCode.lokasiIntervalKirimDetik), 30);
      expect(c.doubleParam(KlParamCode.cariRadiusDefaultKm), 3.0);
      expect(c.doubleParam(KlParamCode.pesananRadiusAntarDefaultKm), 2.0);
      expect(
        c.intParam(KlParamCode.lokasiMangkalRadiusM),
        isNull,
        reason: 'tidak dikirim server',
      );
      expect(c.timeParam('contoh.jam'), '06:00');
      final dt = c.dayTimeParam('po.batas_pesan_default')!;
      expect(dt.daysBefore, 1);
      expect(dt.time, '20:00');
      expect(c.app.supportWhatsapp, isNull);
    });

    test('versi minimum & versi terbaru', () async {
      final (r, _) = await repo(
        () => const FakeReply(200, klSampleAppConfigJson),
      );
      final c = await r.load();
      expect(c.requiresUpdate('0.9.9'), isTrue);
      expect(c.requiresUpdate('1.0.0'), isFalse);
      expect(c.requiresUpdate('1.0.0+dev'), isFalse);
      expect(c.hasNewerVersion('1.0.0'), isTrue);
    });

    test(
      'offline memakai salinan terakhir; tanpa salinan melempar offline',
      () async {
        var online = true;
        final (r, _) = await repo(
          () => online
              ? const FakeReply(200, klSampleAppConfigJson)
              : const FakeReply.offline(),
        );

        online = false;
        await expectLater(
          r.load(),
          throwsA(
            isA<KlApiException>().having(
              (e) => e.kind,
              'kind',
              KlErrorKind.offline,
            ),
          ),
        );

        online = true;
        await r.load();
        online = false;
        final cached = await r.load();
        expect(cached.fromCache, isTrue);
        expect(cached.intParam(KlParamCode.lokasiJarakKirimMeter), 50);
      },
    );
  });

  group('KlStartupNotifier (H01)', () {
    test('versi di bawah minimum -> UpdateRequired & flag H13', () async {
      final prefs = await SharedPreferences.getInstance();
      final container = ProviderContainerForTest.create(
        prefs: prefs,
        info: const KlClientInfo(app: AppId.CUSTOMER, appVersion: '0.9.0'),
        reply: const FakeReply(200, klSampleAppConfigJson),
      );
      addTearDown(container.dispose);
      final result = await container.read(klStartupProvider.future);
      expect(result, isA<KlStartupUpdateRequired>());
      expect(container.read(klUpdateRequiredProvider), isTrue);
    });

    test('versi cukup -> Ready', () async {
      final prefs = await SharedPreferences.getInstance();
      final container = ProviderContainerForTest.create(
        prefs: prefs,
        info: info,
        reply: const FakeReply(200, klSampleAppConfigJson),
      );
      addTearDown(container.dispose);
      expect(
        await container.read(klStartupProvider.future),
        isA<KlStartupReady>(),
      );
      expect(container.read(klAppConfigProvider), isNotNull);
    });
  });

  group('KlAppVersion', () {
    test('perbandingan & format rusak', () {
      expect(isBelowMinVersion('1.2.9', '1.10.0'), isTrue);
      expect(isBelowMinVersion('2.0.0', '1.10.0'), isFalse);
      expect(isBelowMinVersion('rusak', '1.0.0'), isTrue);
      expect(isBelowMinVersion('1.0.0', 'rusak'), isFalse);
    });

    test('normalizeAppVersion: akhiran flavor dev jadi metadata +dev', () {
      expect(normalizeAppVersion('1.0.0'), '1.0.0');
      expect(normalizeAppVersion('1.0.0-dev'), '1.0.0+dev');
      expect(normalizeAppVersion('1.2.3+45'), '1.2.3+45');
      expect(
        RegExp(r'^\d+\.\d+\.\d+(\+[0-9A-Za-z.-]+)?$')
            .hasMatch(normalizeAppVersion('1.0.0-dev')),
        isTrue,
        reason: 'pola X-App-Version di spec',
      );
    });
  });

  group('X-Install-Id', () {
    test('UUID v4 dibuat sekali lalu dipakai ulang', () async {
      final prefs = await SharedPreferences.getInstance();
      final a = await loadOrCreateInstallId(prefs, random: Random(1));
      final b = await loadOrCreateInstallId(prefs, random: Random(2));
      expect(a, b);
      expect(isUuid(a), isTrue);
      expect(a[14], '4', reason: 'versi 4');
    });
  });

  group('KlPhone (AT-02, D-09)', () {
    test('semua awalan dinormalkan ke E.164', () {
      for (final input in [
        '0812-3456-7890',
        '+6281234567890',
        '6281234567890',
        '81234567890',
        '0812 3456 7890',
        '  (0812) 3456.7890 ',
        '+62 812-3456-7890',
      ]) {
        expect(KlPhone.tryParse(input)?.e164, '+6281234567890', reason: input);
      }
    });

    test('batas 9-12 digit setelah +62', () {
      expect(KlPhone.isValid('081234567'), isFalse); // 8 digit setelah +62
      expect(KlPhone.tryParse('0812345678')?.e164, '+62812345678'); // 9
      expect(KlPhone.tryParse('0812345678901')?.e164, '+62812345678901'); // 12
      expect(KlPhone.isValid('08123456789012'), isFalse); // 13
    });

    test('telepon rumah, nomor asing, bukan angka ditolak', () {
      for (final input in [
        '',
        '021555123',
        '+6591234567',
        '+62215551234',
        '00 62 812 3456 7890',
        'abc',
        '0812-3456-789O',
        '++6281234567890',
        '0812+34567890',
      ]) {
        expect(KlPhone.isValid(input), isFalse, reason: input);
      }
    });

    test('tampilan lokal', () {
      expect(KlPhone.tryParse('0812345678')!.localDisplay, '0812-345-678');
      expect(KlPhone.tryParse('081234567890')!.localDisplay, '0812-3456-7890');
    });
  });
}
