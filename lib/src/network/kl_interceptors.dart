import 'package:dio/dio.dart';

import '../config/kl_env.dart';
import '../error/kl_api_exception.dart';
import '../storage/token_storage.dart';

/// Header wajib PLAN-01 §7.1: Accept, X-App-Version, X-App-Platform, X-Timezone.
class KlHeaderInterceptor extends Interceptor {
  KlHeaderInterceptor(this.clientInfo);

  final KlClientInfo clientInfo;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['Accept'] = 'application/json';
    options.headers['X-App-Version'] = clientInfo.appVersion;
    options.headers['X-App-Platform'] = clientInfo.platform;
    final tz = clientInfo.timezone;
    if (tz != null && tz.isNotEmpty) options.headers['X-Timezone'] = tz;
    handler.next(options);
  }
}

/// Menambahkan `Authorization: Bearer <token>` bila ada token.
/// Request publik dapat menonaktifkannya: `Options(extra: {KlAuthInterceptor.skipAuth: true})`.
/// Pada 401 token lokal dihapus dan [onUnauthorized] dipanggil (arahkan ke layar masuk).
class KlAuthInterceptor extends QueuedInterceptor {
  KlAuthInterceptor(this.tokenStorage, {this.onUnauthorized});

  static const skipAuth = 'kl_skip_auth';

  final TokenStorage tokenStorage;
  final void Function()? onUnauthorized;

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    if (options.extra[skipAuth] != true) {
      final token = await tokenStorage.read();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final hadAuth = err.requestOptions.headers.containsKey('Authorization');
    if (err.response?.statusCode == 401 && hadAuth) {
      await tokenStorage.clear();
      onUnauthorized?.call();
    }
    handler.next(err);
  }
}

/// Mengubah setiap [DioException] menjadi [KlApiException] di `err.error`,
/// sehingga repository cukup memanggil `KlApiException.from(e)`.
class KlErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    handler.next(err.copyWith(error: KlApiException.fromDio(err)));
  }
}
