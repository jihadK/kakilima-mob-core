import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../error/kl_api_exception.dart';

/// Perkiraan "ada internet" dari hasil request terakhir: gagal tersambung →
/// `false`, ada jawaban server apa pun → `true`. Dipakai untuk bar gelap
/// "Tidak ada internet" dan menonaktifkan tombol yang butuh server.
class KlOnlineNotifier extends Notifier<bool> {
  @override
  bool build() => true;

  void report({required bool online}) {
    if (state != online) state = online;
  }
}

final klOnlineProvider = NotifierProvider<KlOnlineNotifier, bool>(
  KlOnlineNotifier.new,
);

/// Melaporkan status sambungan ke [onStatus] setelah setiap request.
class KlConnectivityInterceptor extends Interceptor {
  KlConnectivityInterceptor(this.onStatus);

  final void Function(bool online) onStatus;

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    onStatus(true);
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final e = KlApiException.fromDio(err);
    if (e.isOffline) {
      onStatus(false);
    } else if (err.response != null) {
      onStatus(true);
    }
    handler.next(err);
  }
}
