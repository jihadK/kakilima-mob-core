//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:kakilima_api/src/api_util.dart';
import 'package:kakilima_api/src/model/app_id.dart';
import 'package:kakilima_api/src/model/error_response.dart';
import 'package:kakilima_api/src/model/notification_list_response.dart';

class NotifikasiApi {
  final Dio _dio;

  final Serializers _serializers;

  const NotifikasiApi(this._dio, this._serializers);

  /// E13 Daftar notifikasi
  /// Hanya notifikasi untuk app sesuai scope token (&#x60;pembeli&#x60; → &#x60;CUSTOMER&#x60;, &#x60;pedagang&#x60; → &#x60;MERCHANT&#x60;), terbaru di atas, 20 per halaman. Waktu memakai zona &#x60;X-Timezone&#x60;.
  ///
  /// Parameters:
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [page] - Nomor halaman, mulai 1.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [NotificationListResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<NotificationListResponse>> listNotifications({
    AppId? xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    int? page = 1,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/notifications';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        if (xAppId != null) r'X-App-Id': xAppId,
        if (xAppVersion != null) r'X-App-Version': xAppVersion,
        if (xAppPlatform != null) r'X-App-Platform': xAppPlatform,
        if (xTimezone != null) r'X-Timezone': xTimezone,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (page != null)
        r'page': encodeParameter(_serializers, page, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    NotificationListResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(NotificationListResponse),
            ) as NotificationListResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<NotificationListResponse>(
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

  /// E15 Tandai semua notifikasi dibaca
  /// Hanya notifikasi app sesuai scope token.
  ///
  /// Parameters:
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> markAllNotificationsRead({
    AppId? xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/notifications/read-all';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        if (xAppId != null) r'X-App-Id': xAppId,
        if (xAppVersion != null) r'X-App-Version': xAppVersion,
        if (xAppPlatform != null) r'X-App-Platform': xAppPlatform,
        if (xTimezone != null) r'X-Timezone': xTimezone,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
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

    return _response;
  }

  /// E14 Tandai satu notifikasi dibaca
  /// Idempoten. 404 bila notifikasi bukan milik pengguna atau milik app lain.
  ///
  /// Parameters:
  /// * [id]
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> markNotificationRead({
    required String id,
    AppId? xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/notifications/{id}/read'.replaceAll(
      '{' r'id' '}',
      encodePathParameter(_serializers, id, const FullType(String)),
    );
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        if (xAppId != null) r'X-App-Id': xAppId,
        if (xAppVersion != null) r'X-App-Version': xAppVersion,
        if (xAppPlatform != null) r'X-App-Platform': xAppPlatform,
        if (xTimezone != null) r'X-Timezone': xTimezone,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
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

    return _response;
  }
}
