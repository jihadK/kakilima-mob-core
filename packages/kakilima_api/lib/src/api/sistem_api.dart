//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:kakilima_api/src/model/app_config_response.dart';
import 'package:kakilima_api/src/model/app_id.dart';
import 'package:kakilima_api/src/model/error_response.dart';
import 'package:kakilima_api/src/model/health_response.dart';

class SistemApi {
  final Dio _dio;

  final Serializers _serializers;

  const SistemApi(this._dio, this._serializers);

  /// E10 Konfigurasi aplikasi
  /// Publik. Dibaca saat app dibuka dan saat kembali ke depan bila &gt; 1 jam sejak terakhir. Hanya parameter publik, sebagai map &#x60;params&#x60; berkunci kode bertitik (D-28); &#x60;kontak.wa_admin&#x60; tidak ada di &#x60;params&#x60; tetapi dikirim sebagai &#x60;app.support_whatsapp&#x60; (D-19). Batas jelajah tamu (D-26). &#x60;X-App-Id&#x60; wajib: &#x60;min_version&#x60;, &#x60;latest_version&#x60;, &#x60;play_store_url&#x60; milik app itu, &#x60;other_app_store_url&#x60; &#x3D; app satunya. Endpoint ini **tidak** menjawab 426 agar app lama tetap bisa membaca &#x60;min_version&#x60; dan tautan pembaruan. &#x60;server_time&#x60; memakai offset zona &#x60;X-Timezone&#x60;. Tenggat yang terlihat pengguna selalu dikirim server pada objek transaksinya, bukan dihitung app dari parameter.
  ///
  /// Parameters:
  /// * [xAppId] - App yang meminta.
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [xInstallId] - UUID acak yang dibuat app saat instal, untuk rate limit & cache endpoint publik (§7.1a). Bukan id perangkat.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AppConfigResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AppConfigResponse>> getAppConfig({
    required AppId xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    String? xInstallId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/app-config';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        r'X-App-Id': xAppId,
        if (xAppVersion != null) r'X-App-Version': xAppVersion,
        if (xAppPlatform != null) r'X-App-Platform': xAppPlatform,
        if (xTimezone != null) r'X-Timezone': xTimezone,
        if (xInstallId != null) r'X-Install-Id': xInstallId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AppConfigResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(AppConfigResponse),
            ) as AppConfigResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AppConfigResponse>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Periksa kesehatan aplikasi &amp; database
  /// Publik, tanpa token. Menjalankan &#x60;SELECT 1&#x60; ke database (batas waktu 3 detik). Respons datar (tanpa pembungkus &#x60;data&#x60;) agar mudah dibaca pemantau. Untuk pemantau server, bukan app: tidak memeriksa &#x60;X-App-Version&#x60; (tidak pernah 426, D-21).
  ///
  /// Parameters:
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [HealthResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<HealthResponse>> getHealth({
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/health';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    HealthResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(HealthResponse),
            ) as HealthResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<HealthResponse>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }
}
