import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Jawaban palsu untuk satu request.
class FakeReply {
  const FakeReply(this.status, [this.body, this.headers = const {}]);

  /// Tidak pernah dijawab (untuk memotret keadaan "memuat").
  const FakeReply.hang() : status = -2, body = null, headers = const {};

  /// Mensimulasikan HP tanpa sinyal (DioExceptionType.connectionError).
  const FakeReply.offline() : status = -1, body = null, headers = const {};

  final int status;
  final Object? body;
  final Map<String, List<String>> headers;
}

/// Adapter dio palsu: merekam request dan membalas sesuai [handler].
/// Tidak pernah menyentuh jaringan.
class FakeAdapter implements HttpClientAdapter {
  FakeAdapter(this.handler);

  FakeAdapter.always(FakeReply reply) : handler = ((_) => reply);

  final FakeReply Function(RequestOptions options) handler;
  final requests = <RequestOptions>[];

  RequestOptions get last => requests.last;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final reply = handler(options);
    if (reply.status == -2) await Completer<void>().future;
    if (reply.status < 0) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'offline (test)',
      );
    }
    return ResponseBody.fromString(
      reply.body == null ? '' : jsonEncode(reply.body),
      reply.status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
        ...reply.headers,
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Contoh respons E10 (bentuk sesuai spec) untuk test.
const klSampleAppConfigJson = {
  'data': {
    'params': {
      'lokasi.interval_kirim_detik': 30,
      'lokasi.jarak_kirim_meter': 50,
      'pesanan.radius_antar_default_km': 2.0,
      'cari.radius_default_km': 3.0,
      'po.batas_pesan_default': {'days_before': 1, 'time': '20:00'},
      'contoh.jam': '06:00',
    },
    'app': {
      'min_version': '1.0.0',
      'latest_version': '1.2.0',
      'play_store_url':
          'https://play.google.com/store/apps/details?id=id.kakilima.customer',
      'other_app_store_url':
          'https://play.google.com/store/apps/details?id=id.kakilima.merchant',
      'support_whatsapp': null,
    },
    'server_time': '2026-11-17T09:30:00+07:00',
    'updated_at': '2026-11-17T08:00:00+07:00',
    'timezones': [
      {'id': 'Asia/Jakarta', 'label': 'WIB', 'offset': '+07:00'},
    ],
  },
};
