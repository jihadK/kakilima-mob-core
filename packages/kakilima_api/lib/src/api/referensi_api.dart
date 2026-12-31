//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:kakilima_api/src/api_util.dart';
import 'package:kakilima_api/src/model/app_id.dart';
import 'package:kakilima_api/src/model/area_list_response.dart';
import 'package:kakilima_api/src/model/category_list_response.dart';
import 'package:kakilima_api/src/model/error_response.dart';
import 'package:kakilima_api/src/model/reason_group.dart';
import 'package:kakilima_api/src/model/reason_option_list_response.dart';

class ReferensiApi {
  final Dio _dio;

  final Serializers _serializers;

  const ReferensiApi(this._dio, this._serializers);

  /// E09 Daftar kategori dagangan
  /// Publik. Hanya kategori aktif, urut &#x60;sort_order&#x60;. Boleh di-cache 1 jam; kirim &#x60;If-None-Match&#x60; dengan &#x60;ETag&#x60; terakhir untuk mendapat 304. Batas jelajah tamu (D-26); &#x60;X-App-Version&#x60; diperiksa (426, D-21).
  ///
  /// Parameters:
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [xInstallId] - UUID acak yang dibuat app saat instal, untuk rate limit & cache endpoint publik (§7.1a). Bukan id perangkat.
  /// * [ifNoneMatch] - Nilai `ETag` dari respons sebelumnya.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [CategoryListResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<CategoryListResponse>> listCategories({
    AppId? xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    String? xInstallId,
    String? ifNoneMatch,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/categories';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        if (xAppId != null) r'X-App-Id': xAppId,
        if (xAppVersion != null) r'X-App-Version': xAppVersion,
        if (xAppPlatform != null) r'X-App-Platform': xAppPlatform,
        if (xTimezone != null) r'X-Timezone': xTimezone,
        if (xInstallId != null) r'X-Install-Id': xInstallId,
        if (ifNoneMatch != null) r'If-None-Match': ifNoneMatch,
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

    CategoryListResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(CategoryListResponse),
            ) as CategoryListResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<CategoryListResponse>(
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

  /// E16 Daftar alasan
  /// Alasan aktif satu grup, urut &#x60;sort_order&#x60;. Disiapkan untuk PLAN-04 dst.; belum dipakai app di PLAN-01.
  ///
  /// Parameters:
  /// * [group]
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [appliesTo] - Saring per metode (mis. `ANTAR`); tanpa nilai = semua. Alasan dengan `applies_to` kosong selalu ikut.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [ReasonOptionListResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ReasonOptionListResponse>> listReasonOptions({
    required ReasonGroup group,
    AppId? xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    String? appliesTo,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/reason-options';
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
      r'group':
          encodeParameter(_serializers, group, const FullType(ReasonGroup)),
      if (appliesTo != null)
        r'applies_to':
            encodeParameter(_serializers, appliesTo, const FullType(String)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    ReasonOptionListResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(ReasonOptionListResponse),
            ) as ReasonOptionListResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ReasonOptionListResponse>(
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

  /// E19 Cari wilayah (kelurahan/desa &amp; kecamatan)
  /// Publik (tamu). Untuk H15 saat izin lokasi ditolak (AT-28). Data dari kode wilayah resmi Kemendagri (KPT-117). Mencari tingkat **KELURAHAN dan KECAMATAN** (D-23; field &#x60;level&#x60;); kelurahan diurutkan lebih dulu. Pencarian tidak peka huruf besar/kecil &amp; tanda baca, pada nama wilayah beserta kecamatan/kota induknya. &#x60;lat&#x60;/&#x60;lng&#x60; &#x3D; titik pusat wilayah itu sendiri atau induk terdekat yang punya koordinat (D-01); wilayah yang dirinya maupun induknya belum punya koordinat tidak ditampilkan. Setiap item membawa &#x60;code&#x60;. &#x60;limit&#x60; default 10, maksimal 20 (di luar itu 422). Kata pertama dicocokkan dengan awal nama wilayah; kata berikutnya boleh ada di nama atau induknya (mis. &#x60;sukajadi bandung&#x60;). Di antara tingkat yang sama, nama yang persis sama dengan kata kunci tampil lebih dulu. Daftar kosong → app menampilkan \&quot;Daerah tidak ditemukan. Coba nama kelurahan atau kecamatan.\&quot; dan **isian teks bebas opsional** (KPT-117).  **Teks bebas (KPT-117).** Nama daerah yang diketik sendiri (2–80 karakter) disimpan di HP sebagai label bersama satu wilayah resmi yang tetap dipilih dari hasil E19; titik pusat wilayah resmi itu yang dipakai peta. Teks bebas pembeli **tidak pernah** dikirim ke server (D-02).
  ///
  /// Parameters:
  /// * [q] - Nama daerah, minimal 3 huruf/angka.
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [xInstallId] - UUID acak yang dibuat app saat instal, untuk rate limit & cache endpoint publik (§7.1a). Bukan id perangkat.
  /// * [limit] - Jumlah hasil maksimal, 1–20 (default 10). Nilai di luar 1–20 atau bukan bilangan bulat → 422 `errors.limit` (tidak disesuaikan diam-diam ke batas terdekat).
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [AreaListResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<AreaListResponse>> searchAreas({
    required String q,
    AppId? xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    String? xInstallId,
    int? limit = 10,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/areas';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        if (xAppId != null) r'X-App-Id': xAppId,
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

    final _queryParameters = <String, dynamic>{
      r'q': encodeParameter(_serializers, q, const FullType(String)),
      if (limit != null)
        r'limit': encodeParameter(_serializers, limit, const FullType(int)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    AreaListResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(AreaListResponse),
            ) as AreaListResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<AreaListResponse>(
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
