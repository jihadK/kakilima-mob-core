import 'package:dio/dio.dart';

import '../config/kl_env.dart';
import '../storage/token_storage.dart';
import 'kl_interceptors.dart';

/// Membuat klien dio dasar untuk API `/api/v1`.
///
/// Klien API hasil generate OpenAPI nanti menerima instance ini.
Dio createKlDio({
  required KlEnv env,
  required TokenStorage tokenStorage,
  required KlClientInfo clientInfo,
  void Function()? onUnauthorized,
  List<Interceptor> extraInterceptors = const [],
}) {
  final baseUrl =
      env.apiBaseUrl.endsWith('/') ? env.apiBaseUrl : '${env.apiBaseUrl}/';
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 20),
      contentType: Headers.jsonContentType,
      responseType: ResponseType.json,
    ),
  );
  dio.interceptors.addAll([
    KlHeaderInterceptor(clientInfo),
    KlAuthInterceptor(tokenStorage, onUnauthorized: onUnauthorized),
    ...extraInterceptors,
    KlErrorInterceptor(),
  ]);
  return dio;
}
