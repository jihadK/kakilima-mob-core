//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:kakilima_api/src/model/app_id.dart';
import 'package:kakilima_api/src/model/error_response.dart';
import 'package:kakilima_api/src/model/me_response.dart';
import 'package:kakilima_api/src/model/update_me_body.dart';

class ProfilApi {
  final Dio _dio;

  final Serializers _serializers;

  const ProfilApi(this._dio, this._serializers);

  /// E04 Profil saya
  /// &#x60;seller&#x60; &#x3D; &#x60;null&#x60; bila belum pedagang. &#x60;unread_notifications&#x60; hanya menghitung notifikasi app sesuai scope token. &#x60;seller.show_welcome&#x60; &#x3D; true bila &#x60;registration_channel &#x3D; ADMIN&#x60; dan kartu sambutan belum ditutup (AT-22, E20). &#x60;can_start_selling&#x60; &#x3D; &#x60;verification_status &#x3D;&#x3D; TERVERIFIKASI&#x60;.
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
  /// Returns a [Future] containing a [Response] with a [MeResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MeResponse>> getMe({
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
    final _path = r'/me';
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

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MeResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(MeResponse),
            ) as MeResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MeResponse>(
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

  /// E05 Ubah profil (nama)
  /// Nama 2–60 karakter (spasi di awal/akhir dibuang, spasi ganda dirapikan). Nomor HP tidak dapat diubah sendiri; ganti nomor lewat Admin (AT-18).
  ///
  /// Parameters:
  /// * [updateMeBody]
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
  /// Returns a [Future] containing a [Response] with a [MeResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MeResponse>> updateMe({
    required UpdateMeBody updateMeBody,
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
    final _path = r'/me';
    final _options = Options(
      method: r'PATCH',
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
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(UpdateMeBody);
      _bodyData = _serializers.serialize(updateMeBody, specifiedType: _type);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    MeResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(MeResponse),
            ) as MeResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MeResponse>(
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
