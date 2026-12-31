import 'package:flutter_test/flutter_test.dart';
import 'package:kakilima_core/kakilima_core.dart';
import 'package:kakilima_core/testing.dart';

void main() {
  KakilimaApi api(FakeReply Function(RequestOptions) handler) {
    final dio = createKlDio(
      env: const KlEnv(
        flavor: KlFlavor.dev,
        apiBaseUrl: 'http://localhost/api/v1',
      ),
      tokenStorage: MemoryTokenStorage(),
      clientInfo: const KlClientInfo(app: AppId.CUSTOMER, appVersion: '1.0.0'),
    );
    dio.httpClientAdapter = FakeAdapter(handler);
    return createKlApi(dio);
  }

  test(
    'E30 contoh spec terbaca oleh klien hasil generate (nullable aman)',
    () async {
      late RequestOptions sent;
      final res =
          await api((o) {
            sent = o;
            return FakeReply(
              200,
              klSampleNearbyResponse([
                klSampleNearbyLiveKeliling(),
                klSampleNearbyRow(),
              ]),
            );
          }).getJelajahApi().searchNearbySellers(
            lat: -6.8899,
            lng: 107.5938,
            radiusKm: 3,
            mode: SellingMode.KELILING,
            q: 'bakso',
          );
      expect(sent.uri.path, '/api/v1/sellers/nearby');
      expect(sent.uri.queryParameters['mode'], 'KELILING');
      expect(sent.uri.queryParameters['q'], 'bakso');
      final data = res.data!;
      expect(data.data.length, 2);
      final live = data.data.first;
      expect(live.presence, Presence.LIVE);
      expect(live.sellingMode, SellingMode.KELILING);
      expect(live.spot, isNull);
      expect(live.deliveryFee, 5000);
      final usual = data.data.last;
      expect(usual.presence, Presence.USUAL);
      expect(usual.sellingMode, isNull);
      expect(usual.spot!.name, 'Depan SDN 3');
      expect(usual.stallPhotoUrl, isNull);
      expect(data.meta.refreshAfterS, 15);
      expect(data.meta.radiusKm, 3.0);
    },
  );

  test('E31 contoh spec terbaca; presence & position boleh null', () async {
    final res = await api(
      (_) => FakeReply(
        200,
        klSampleSellerDetailResponse(presence: null, spots: const []),
      ),
    ).getJelajahApi().getSeller(id: 61);
    final d = res.data!.data;
    expect(d.presence, isNull);
    expect(d.position, isNull);
    expect(d.spots, isEmpty);
    expect(d.delivery.availableHere, isFalse);
    expect(d.completion.isNew, isTrue);
  });

  test('klDirectionsUri memakai URL universal Google Maps', () {
    final uri = klDirectionsUri(-6.8902, 107.593);
    expect(uri.host, 'www.google.com');
    expect(uri.path, '/maps/dir/');
    expect(uri.queryParameters, {'api': '1', 'destination': '-6.8902,107.593'});
  });

  test('nada status jualan sesuai STATUS_FLOW §6', () {
    expect(SellingStatus.BERJUALAN.tone, KlStatusTone.hijau);
    expect(SellingStatus.ISTIRAHAT.tone, KlStatusTone.kuning);
    expect(SellingStatus.OFFLINE.tone, KlStatusTone.abu);
  });
}
