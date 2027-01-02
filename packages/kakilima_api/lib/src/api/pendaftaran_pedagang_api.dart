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
import 'package:kakilima_api/src/model/seller_registration_response.dart';
import 'package:kakilima_api/src/model/seller_registration_result_response.dart';
import 'package:kakilima_api/src/model/seller_type.dart';

class PendaftaranPedagangApi {
  final Dio _dio;

  final Serializers _serializers;

  const PendaftaranPedagangApi(this._dio, this._serializers);

  /// E07 Daftar sendiri sebagai pedagang (jalur B, V2)
  /// Akun belum punya profil pedagang dan nama sudah diisi. Hasil: &#x60;MENUNGGU_VERIFIKASI&#x60;. &#x60;timezone&#x60; lapak diisi dari header &#x60;X-Timezone&#x60; bila salah satu dari &#x60;Asia/Jakarta&#x60;, &#x60;Asia/Makassar&#x60;, &#x60;Asia/Jayapura&#x60;; selain itu &#x60;Asia/Jakarta&#x60; (AT-15). Foto JPG/PNG/WebP ≤ 5 MB, dikompres &amp; metadata EXIF dibuang di server (AT-23); KTP disimpan privat (AT-11). Sejak 0.5.0 foto lapak (juga di E08) dibuatkan salinan publik 640/160 px di &#x60;media/stall/&#x60; (AT2-25, KPT-158), asli tetap privat; foto yang tidak bisa dibaca → 422 &#x60;errors.stall_photo&#x60; \&quot;Foto tidak bisa dibaca. Coba foto lain.\&quot; (AT2-27).
  ///
  /// Parameters:
  /// * [businessName]
  /// * [categoryId] - Kategori aktif.
  /// * [sellerType]
  /// * [stallPhoto] - JPG/PNG/WebP ≤ 5 MB, dari kamera atau galeri.
  /// * [ktpPhoto] - JPG/PNG/WebP ≤ 5 MB; disimpan privat.
  /// * [consent] - Harus `true` — persetujuan penggunaan data KTP untuk verifikasi.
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
  /// Returns a [Future] containing a [Response] with a [SellerRegistrationResultResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SellerRegistrationResultResponse>> createSellerRegistration({
    required String businessName,
    required int categoryId,
    required SellerType sellerType,
    required MultipartFile stallPhoto,
    required MultipartFile ktpPhoto,
    required bool consent,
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
    final _path = r'/seller/registration';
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
      contentType: 'multipart/form-data',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      _bodyData = FormData.fromMap(<String, dynamic>{
        r'business_name': encodeParameter(
            _serializers, businessName, const FullType(String),
            forMultipart: true),
        r'category_id': encodeParameter(
            _serializers, categoryId, const FullType(int),
            forMultipart: true),
        r'seller_type': encodeParameter(
            _serializers, sellerType, const FullType(SellerType),
            forMultipart: true),
        r'stall_photo': stallPhoto,
        r'ktp_photo': ktpPhoto,
        r'consent': encodeParameter(_serializers, consent, const FullType(bool),
            forMultipart: true),
      });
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

    SellerRegistrationResultResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SellerRegistrationResultResponse),
            ) as SellerRegistrationResultResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SellerRegistrationResultResponse>(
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

  /// E06 Lihat data pendaftaran pedagang
  /// Foto KTP **tidak pernah** dikembalikan; hanya &#x60;has_ktp_photo&#x60;. Hanya data milik pengguna token.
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
  /// Returns a [Future] containing a [Response] with a [SellerRegistrationResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SellerRegistrationResponse>> getSellerRegistration({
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
    final _path = r'/seller/registration';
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

    SellerRegistrationResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SellerRegistrationResponse),
            ) as SellerRegistrationResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SellerRegistrationResponse>(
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

  /// E20 Kartu sambutan sudah dilihat
  /// Mengisi &#x60;welcome_seen_at&#x60; (AT-22) sehingga &#x60;seller.show_welcome&#x60; menjadi false di semua HP. Idempoten. Akun tanpa profil pedagang → 404.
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
  Future<Response<void>> markSellerWelcomeSeen({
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
    final _path = r'/seller/welcome/seen';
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

  /// E08 Perbaiki / ajukan ulang pendaftaran (V5)
  /// &#x60;POST&#x60; multipart agar upload mudah di Android. Semua field opsional; yang tidak dikirim tetap. - &#x60;MENUNGGU_VERIFIKASI&#x60; → data diperbarui, status &amp; urutan antrian tetap (AT-06). - &#x60;DITOLAK&#x60; → data diperbarui dan status menjadi &#x60;MENUNGGU_VERIFIKASI&#x60; (V5), &#x60;submitted_at&#x60; baru. - &#x60;TERVERIFIKASI&#x60; / &#x60;NONAKTIF&#x60; → 409 (data lapak diubah lewat Pengaturan Lapak, PLAN-02). &#x60;consent: true&#x60; wajib bila &#x60;ktp_photo&#x60; dikirim.
  ///
  /// Parameters:
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [businessName]
  /// * [categoryId]
  /// * [sellerType]
  /// * [stallPhoto]
  /// * [ktpPhoto]
  /// * [consent] - Wajib `true` bila `ktp_photo` dikirim.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [SellerRegistrationResultResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SellerRegistrationResultResponse>> updateSellerRegistration({
    AppId? xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    String? businessName,
    int? categoryId,
    SellerType? sellerType,
    MultipartFile? stallPhoto,
    MultipartFile? ktpPhoto,
    bool? consent,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/seller/registration/update';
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
      contentType: 'multipart/form-data',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      _bodyData = FormData.fromMap(<String, dynamic>{
        if (businessName != null)
          r'business_name': encodeParameter(
              _serializers, businessName, const FullType(String),
              forMultipart: true),
        if (categoryId != null)
          r'category_id': encodeParameter(
              _serializers, categoryId, const FullType(int),
              forMultipart: true),
        if (sellerType != null)
          r'seller_type': encodeParameter(
              _serializers, sellerType, const FullType(SellerType),
              forMultipart: true),
        if (stallPhoto != null) r'stall_photo': stallPhoto,
        if (ktpPhoto != null) r'ktp_photo': ktpPhoto,
        if (consent != null)
          r'consent': encodeParameter(
              _serializers, consent, const FullType(bool),
              forMultipart: true),
      });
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

    SellerRegistrationResultResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SellerRegistrationResultResponse),
            ) as SellerRegistrationResultResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SellerRegistrationResultResponse>(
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
