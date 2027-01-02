//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/api_util.dart';
import 'package:kakilima_api/src/model/app_id.dart';
import 'package:kakilima_api/src/model/error_response.dart';
import 'package:kakilima_api/src/model/own_product_list_response.dart';
import 'package:kakilima_api/src/model/own_product_response.dart';
import 'package:kakilima_api/src/model/own_spot_list_response.dart';
import 'package:kakilima_api/src/model/own_spot_response.dart';
import 'package:kakilima_api/src/model/product_availability_body.dart';
import 'package:kakilima_api/src/model/product_order_body.dart';
import 'package:kakilima_api/src/model/seller_settings_patch.dart';
import 'package:kakilima_api/src/model/seller_settings_response.dart';
import 'package:kakilima_api/src/model/spot_save_response.dart';
import 'package:kakilima_api/src/model/spot_schedules_body.dart';
import 'package:kakilima_api/src/model/spot_schedules_response.dart';

class LapakApi {
  final Dio _dio;

  final Serializers _serializers;

  const LapakApi(this._dio, this._serializers);

  /// E41 Tambah dagangan
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Wajib &#x60;name&#x60; (2–60 huruf) dan &#x60;price&#x60; (bilangan bulat Rp100–Rp10.000.000). **Foto boleh menyusul (KPT-136):** &#x60;photos[]&#x60; 0–5 berkas JPG/PNG/WebP ≤ 5 MB, disimpan **hanya** sebagai salinan publik JPEG 640 px + 160 px (AT2-26) dengan EXIF dibuang (AT2-09); foto yang tidak bisa dibaca → 422 &#x60;errors.photos&#x60; \&quot;Foto tidak bisa dibaca. Coba foto lain.\&quot; (AT2-27). Produk baru Tersedia dan masuk paling atas (AT2-04/05). Nama boleh kembar (AT2-02). Produk aktif ke-201 → 422 &#x60;BATAS_TERCAPAI&#x60; (AT2-03).
  ///
  /// Parameters:
  /// * [name]
  /// * [price] - Rupiah, bilangan bulat tanpa titik.
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [unit]
  /// * [description]
  /// * [photosLeftSquareBracketRightSquareBracket] - 0–5 foto JPG/PNG/WebP ≤ 5 MB masing-masing.
  /// * [trackStock]
  /// * [stockQty] - Wajib bila `track_stock = true`.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [OwnProductResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<OwnProductResponse>> createOwnProduct({
    required String name,
    required int price,
    AppId? xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    String? unit,
    String? description,
    BuiltList<MultipartFile>? photosLeftSquareBracketRightSquareBracket,
    bool? trackStock,
    int? stockQty,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/seller/products';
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
        r'name': encodeParameter(_serializers, name, const FullType(String),
            forMultipart: true),
        r'price': encodeParameter(_serializers, price, const FullType(int),
            forMultipart: true),
        if (unit != null)
          r'unit': encodeParameter(_serializers, unit, const FullType(String),
              forMultipart: true),
        if (description != null)
          r'description': encodeParameter(
              _serializers, description, const FullType(String),
              forMultipart: true),
        if (photosLeftSquareBracketRightSquareBracket != null)
          r'photos[]': photosLeftSquareBracketRightSquareBracket.toList(),
        if (trackStock != null)
          r'track_stock': encodeParameter(
              _serializers, trackStock, const FullType(bool),
              forMultipart: true),
        if (stockQty != null)
          r'stock_qty': encodeParameter(
              _serializers, stockQty, const FullType(int),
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

    OwnProductResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(OwnProductResponse),
            ) as OwnProductResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<OwnProductResponse>(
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

  /// E47 Tambah tempat dari lokasi sekarang
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Dari H25 \&quot;Tambah dari lokasi saya sekarang\&quot; (AT2-10c). - **Tanpa kembar (AT2-11):** tempat tersimpan dalam &#x60;lokasi.mangkal_radius_m&#x60; → tempat itu dipakai,   200 &#x60;reused_existing &#x3D; true&#x60; (tidak ada baris baru). - **Nama otomatis (AT2-14, KPT-148):** &#x60;name&#x60; kosong → \&quot;Dekat {kelurahan terdekat}\&quot;, selain itu   \&quot;Tempat jualan {n}\&quot;. &#x60;area_code&#x60; diisi server dari wilayah terdekat. - **Batas 10 (AT2-12, KPT-139):** penuh → tempat bukan utama, tanpa jadwal, tidak sedang dipakai,   paling lama tidak dipakai dihapus lunak otomatis (&#x60;spot_auto_removed&#x60;, app menampilkan   \&quot;Tempat lama {nama} dihapus\&quot;); tidak ada yang bisa dihapus → 422 &#x60;BATAS_TERCAPAI&#x60;. - Tempat pertama lapak otomatis menjadi tempat utama. &#x60;address&#x60; opsional (≤ 160, dari geocoder HP),   &#x60;landmark&#x60; ≤ 120. - &#x60;photo&#x60; opsional: disimpan hanya sebagai salinan publik 640/160 px (&#x60;media/spots/&#x60;, AT2-26); tidak bisa   dibaca → 422 &#x60;errors.photo&#x60; \&quot;Foto tidak bisa dibaca. Coba foto lain.\&quot; (AT2-27).
  ///
  /// Parameters:
  /// * [lat]
  /// * [lng]
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [name] - Dari geocoder HP; kosong → nama otomatis.
  /// * [address] - Alamat dari geocoder HP (opsional).
  /// * [landmark]
  /// * [photo]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [SpotSaveResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SpotSaveResponse>> createOwnSpot({
    required num lat,
    required num lng,
    AppId? xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    String? name,
    String? address,
    String? landmark,
    MultipartFile? photo,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/seller/spots';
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
        if (name != null)
          r'name': encodeParameter(_serializers, name, const FullType(String),
              forMultipart: true),
        if (address != null)
          r'address': encodeParameter(
              _serializers, address, const FullType(String),
              forMultipart: true),
        if (landmark != null)
          r'landmark': encodeParameter(
              _serializers, landmark, const FullType(String),
              forMultipart: true),
        r'lat': encodeParameter(_serializers, lat, const FullType(num),
            forMultipart: true),
        r'lng': encodeParameter(_serializers, lng, const FullType(num),
            forMultipart: true),
        if (photo != null) r'photo': photo,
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

    SpotSaveResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SpotSaveResponse),
            ) as SpotSaveResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SpotSaveResponse>(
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

  /// E44 Hapus dagangan
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Hapus lunak (AT2-07); riwayat pesanan memakai salinan nama &amp; harga. Sudah terhapus / lapak lain → 404.
  ///
  /// Parameters:
  /// * [productId] - Id produk milik lapak sendiri (E40). Milik lapak lain / terhapus → 404.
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
  Future<Response<void>> deleteOwnProduct({
    required int productId,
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
    final _path = r'/seller/products/{product_id}'.replaceAll(
      '{' r'product_id' '}',
      encodePathParameter(_serializers, productId, const FullType(int)),
    );
    final _options = Options(
      method: r'DELETE',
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

  /// E49 Hapus tempat
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Hapus lunak; jadwalnya ikut tidak berlaku (AT2-16). Tempat yang sedang dipakai sesi Mangkal → 409 &#x60;TEMPAT_SEDANG_DIPAKAI&#x60;. Menghapus tempat utama → tempat dengan &#x60;last_used_at&#x60; terbaru menjadi utama (AT2-15).
  ///
  /// Parameters:
  /// * [spotId] - Id tempat milik lapak sendiri (E46). Milik lapak lain / terhapus → 404.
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
  Future<Response<void>> deleteOwnSpot({
    required int spotId,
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
    final _path = r'/seller/spots/{spot_id}'.replaceAll(
      '{' r'spot_id' '}',
      encodePathParameter(_serializers, spotId, const FullType(int)),
    );
    final _options = Options(
      method: r'DELETE',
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

  /// E51 Lihat Pengaturan Lapak
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Sumber baca H24: foto lapak (salinan publik 640 px, KPT-158), nama usaha, kategori, tipe lapak (hanya dibaca, diubah lewat Admin, KPT-138), antar/ongkir/radius, &#x60;show_contact&#x60;, dan zona lapak. Bentuk sama dengan respons PATCH &amp; E51b.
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
  /// Returns a [Future] containing a [Response] with a [SellerSettingsResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SellerSettingsResponse>> getSellerSettings({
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
    final _path = r'/seller/settings';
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

    SellerSettingsResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SellerSettingsResponse),
            ) as SellerSettingsResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SellerSettingsResponse>(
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

  /// E40 Dagangan milik sendiri
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Semua produk aktif lapak (maks. 200, tanpa paginasi) termasuk yang disembunyikan Admin (berlabel, AT2-08), urut &#x60;sort_order&#x60; (kecil &#x3D; atas). Angka stok hanya di sini, tidak pernah ke pembeli (KPT-127). Boleh dipakai sebelum lapak terverifikasi.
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
  /// Returns a [Future] containing a [Response] with a [OwnProductListResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<OwnProductListResponse>> listOwnProducts({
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
    final _path = r'/seller/products';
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

    OwnProductListResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(OwnProductListResponse),
            ) as OwnProductListResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<OwnProductListResponse>(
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

  /// E46 Tempat mangkal milik sendiri + jadwal
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Tempat aktif (maks. 10), urut: utama → terakhir dipakai → terbaru. Jadwal dalam jam setempat lapak; baris dengan jam sama digabung per hari (&#x60;days&#x60;). Boleh dipakai sebelum lapak terverifikasi. &#x60;meta.replace_candidate&#x60; &#x3D; tempat yang akan diganti otomatis bila sudah penuh (KPT-139). &#x60;updated_at&#x60; tiap tempat dipakai sebagai kunci optimistik E48/E50.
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
  /// Returns a [Future] containing a [Response] with a [OwnSpotListResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<OwnSpotListResponse>> listOwnSpots({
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
    final _path = r'/seller/spots';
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

    OwnSpotListResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(OwnSpotListResponse),
            ) as OwnSpotListResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<OwnSpotListResponse>(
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

  /// E45 Simpan urutan dagangan
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** &#x60;ids&#x60; harus memuat **semua** produk aktif lapak, masing-masing sekali (termasuk yang disembunyikan Admin); selain itu 422. Urutan di daftar &#x3D; urutan tampil (AT2-05). Respons &#x3D; daftar E40 terbaru.
  ///
  /// Parameters:
  /// * [productOrderBody]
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
  /// Returns a [Future] containing a [Response] with a [OwnProductListResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<OwnProductListResponse>> reorderOwnProducts({
    required ProductOrderBody productOrderBody,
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
    final _path = r'/seller/products/order';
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
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(ProductOrderBody);
      _bodyData =
          _serializers.serialize(productOrderBody, specifiedType: _type);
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

    OwnProductListResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(OwnProductListResponse),
            ) as OwnProductListResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<OwnProductListResponse>(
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

  /// E50 Ganti semua jadwal tempat
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Mengganti seluruh jadwal tempat dalam satu transaksi; daftar kosong &#x3D; hapus jadwal. Jam setempat lapak (BR-WKT-02), hari ISO (1 &#x3D; Senin … 7 &#x3D; Minggu). &#x60;end&#x60; ≤ &#x60;start&#x60; &#x3D; **melewati tengah malam** (KPT-142, mis. 18:00–02:00 selesai keesokan hari, lama &lt; 24 jam); &#x60;start &#x3D; end&#x60; ditolak. Maks. 14 baris. Server menerima menit apa pun (app memakai langkah 15 menit).  **Aturan tumpuk (AT2-13).** Setiap baris dihitung sebagai rentang waktu dalam satu minggu jam lapak; baris lewat tengah malam berlanjut ke hari berikutnya, dan Minggu malam berlanjut ke Senin pagi. Dua rentang bertumpuk bila berbagi waktu; bersentuhan (selesai 10:00, mulai 10:00) tidak bertumpuk. Contoh: Sab 18:00–02:00 dan Min 01:00–05:00 bertumpuk pada **Minggu 01:00–02:00**. - Bertumpuk dengan baris lain **di tempat yang sama** → 422 &#x60;errors.schedules&#x60; \&quot;Jam bertumpuk pada   hari {hari}.\&quot; (hari &#x3D; hari mulainya jam yang bertumpuk). - Bertumpuk dengan jadwal **tempat lain** milik lapak → tetap disimpan, 200 dengan &#x60;warnings[]&#x60;   (kotak kuning di app; bukan penolakan).  &#x60;updated_at&#x60; (opsional) &#x3D; kunci optimistik tempat (&#x60;VersionStamp&#x60;); berbeda → 409 &#x60;DATA_BERUBAH&#x60;. Menyimpan jadwal memperbarui &#x60;updated_at&#x60; tempat. Tidak menghitung ulang &#x60;auto_end_at&#x60; sesi yang sedang berjalan (AT-10).
  ///
  /// Parameters:
  /// * [spotId] - Id tempat milik lapak sendiri (E46). Milik lapak lain / terhapus → 404.
  /// * [spotSchedulesBody]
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
  /// Returns a [Future] containing a [Response] with a [SpotSchedulesResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SpotSchedulesResponse>> replaceOwnSpotSchedules({
    required int spotId,
    required SpotSchedulesBody spotSchedulesBody,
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
    final _path = r'/seller/spots/{spot_id}/schedules'.replaceAll(
      '{' r'spot_id' '}',
      encodePathParameter(_serializers, spotId, const FullType(int)),
    );
    final _options = Options(
      method: r'PUT',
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
      const _type = FullType(SpotSchedulesBody);
      _bodyData =
          _serializers.serialize(spotSchedulesBody, specifiedType: _type);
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

    SpotSchedulesResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SpotSchedulesResponse),
            ) as SpotSchedulesResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SpotSchedulesResponse>(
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

  /// E51b Ganti foto lapak
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Multipart &#x60;photo&#x60; wajib (lapak selalu punya foto; tidak ada hapus). JPG/PNG/WebP ≤ 5 MB. Server menyimpan foto asli di folder privat &#x60;sellers/stall&#x60; dan membuat **dua salinan publik** JPEG yang di-*encode* ulang tanpa metadata (AT2-25, KPT-158): 640 px &#x60;media/stall/{acak}_640.jpg&#x60; dan 160 px &#x60;…_160.jpg&#x60;, di disk/prefiks publik &#x60;media/&#x60; yang terpisah dari folder privat (foto KTP tidak pernah mendapat salinan publik, AT2-27). Respons &#x3D; &#x60;SellerSettingsResponse&#x60; dengan &#x60;stall_photo_url&#x60; &#x3D; salinan **640 px**; E30 memakai 160 px, E31 640 px. Salinan lama dihapus job antrian ± 5 menit kemudian (AT2-28). Gagal membuat salinan → 422 &#x60;errors.photo&#x60; \&quot;Foto tidak bisa dibaca. Coba foto lain.\&quot; (tidak ada foto setengah jadi).
  ///
  /// Parameters:
  /// * [photo] - JPG/PNG/WebP ≤ 5 MB.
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
  /// Returns a [Future] containing a [Response] with a [SellerSettingsResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SellerSettingsResponse>> replaceStallPhoto({
    required MultipartFile photo,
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
    final _path = r'/seller/settings/stall-photo';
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
        r'photo': photo,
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

    SellerSettingsResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SellerSettingsResponse),
            ) as SellerSettingsResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SellerSettingsResponse>(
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

  /// E43 Tersedia / Habis
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Satu geser (AT2-04, BR-STK-01), berlaku seketika (pembeli melihat ≤ 15 detik), bertahan melewati sesi. Habis manual boleh walau stok &gt; 0; Tersedia saat hitung stok menyala dengan stok 0 → 422 (isi stok dulu). Nilai sama → 200 tanpa perubahan. **Tanpa kunci optimistik** — nilai terakhir menang, agar tetap satu ketukan (juga untuk produk yang disembunyikan Admin: nilainya berlaku saat ditampilkan lagi).
  ///
  /// Parameters:
  /// * [productId] - Id produk milik lapak sendiri (E40). Milik lapak lain / terhapus → 404.
  /// * [productAvailabilityBody]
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
  /// Returns a [Future] containing a [Response] with a [OwnProductResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<OwnProductResponse>> setOwnProductAvailability({
    required int productId,
    required ProductAvailabilityBody productAvailabilityBody,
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
    final _path = r'/seller/products/{product_id}/availability'.replaceAll(
      '{' r'product_id' '}',
      encodePathParameter(_serializers, productId, const FullType(int)),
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
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(ProductAvailabilityBody);
      _bodyData =
          _serializers.serialize(productAvailabilityBody, specifiedType: _type);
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

    OwnProductResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(OwnProductResponse),
            ) as OwnProductResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<OwnProductResponse>(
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

  /// E42 Ubah dagangan
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** &#x60;POST&#x60; multipart (pola E08). Semua field opsional; yang tidak dikirim tetap; &#x60;unit&#x60;/&#x60;description&#x60; dikirim kosong &#x3D; dihapus. Foto: &#x60;remove_photo_ids[]&#x60; dihapus, &#x60;photo_order[]&#x60; &#x3D; urutan foto lama yang tersisa (bila dikirim harus memuat semuanya), &#x60;photos[]&#x60; baru ditambahkan di belakang; total maks. 5 → selain itu 422 &#x60;BATAS_TERCAPAI&#x60;. Harga baru hanya untuk pesanan baru (AT2-07). Hitung stok (AT2-06): jumlah 0 → Habis otomatis; dari 0 ke &gt; 0 → Tersedia otomatis. Produk yang disembunyikan Admin boleh diubah isinya tetapi tetap tersembunyi (AT2-08). Produk lapak lain / terhapus → 404. &#x60;updated_at&#x60; (opsional) &#x3D; kunci optimistik (&#x60;VersionStamp&#x60;); berbeda → 409 &#x60;DATA_BERUBAH&#x60;.
  ///
  /// Parameters:
  /// * [productId] - Id produk milik lapak sendiri (E40). Milik lapak lain / terhapus → 404.
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [updatedAt] - Kunci optimistik (lihat `VersionStamp`). Berbeda dengan yang tersimpan → 409 `DATA_BERUBAH`.
  /// * [name]
  /// * [price]
  /// * [unit] - Kosong = dihapus.
  /// * [description] - Kosong = dihapus.
  /// * [photosLeftSquareBracketRightSquareBracket]
  /// * [removePhotoIdsLeftSquareBracketRightSquareBracket]
  /// * [photoOrderLeftSquareBracketRightSquareBracket] - Urutan foto lama yang tersisa; bila dikirim harus memuat semuanya.
  /// * [trackStock]
  /// * [stockQty]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [OwnProductResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<OwnProductResponse>> updateOwnProduct({
    required int productId,
    AppId? xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    DateTime? updatedAt,
    String? name,
    int? price,
    String? unit,
    String? description,
    BuiltList<MultipartFile>? photosLeftSquareBracketRightSquareBracket,
    BuiltList<int>? removePhotoIdsLeftSquareBracketRightSquareBracket,
    BuiltList<int>? photoOrderLeftSquareBracketRightSquareBracket,
    bool? trackStock,
    int? stockQty,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/seller/products/{product_id}'.replaceAll(
      '{' r'product_id' '}',
      encodePathParameter(_serializers, productId, const FullType(int)),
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
      contentType: 'multipart/form-data',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      _bodyData = FormData.fromMap(<String, dynamic>{
        if (updatedAt != null)
          r'updated_at': encodeParameter(
              _serializers, updatedAt, const FullType(DateTime),
              forMultipart: true),
        if (name != null)
          r'name': encodeParameter(_serializers, name, const FullType(String),
              forMultipart: true),
        if (price != null)
          r'price': encodeParameter(_serializers, price, const FullType(int),
              forMultipart: true),
        if (unit != null)
          r'unit': encodeParameter(_serializers, unit, const FullType(String),
              forMultipart: true),
        if (description != null)
          r'description': encodeParameter(
              _serializers, description, const FullType(String),
              forMultipart: true),
        if (photosLeftSquareBracketRightSquareBracket != null)
          r'photos[]': photosLeftSquareBracketRightSquareBracket.toList(),
        if (removePhotoIdsLeftSquareBracketRightSquareBracket != null)
          r'remove_photo_ids[]': encodeParameter(
              _serializers,
              removePhotoIdsLeftSquareBracketRightSquareBracket,
              const FullType(BuiltList, [FullType(int)]),
              forMultipart: true),
        if (photoOrderLeftSquareBracketRightSquareBracket != null)
          r'photo_order[]': encodeParameter(
              _serializers,
              photoOrderLeftSquareBracketRightSquareBracket,
              const FullType(BuiltList, [FullType(int)]),
              forMultipart: true),
        if (trackStock != null)
          r'track_stock': encodeParameter(
              _serializers, trackStock, const FullType(bool),
              forMultipart: true),
        if (stockQty != null)
          r'stock_qty': encodeParameter(
              _serializers, stockQty, const FullType(int),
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

    OwnProductResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(OwnProductResponse),
            ) as OwnProductResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<OwnProductResponse>(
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

  /// E48 Ubah tempat
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** &#x60;POST&#x60; multipart. Semua field opsional: &#x60;name&#x60; (2–60), &#x60;address&#x60; (≤ 160) &amp; &#x60;landmark&#x60; (≤ 120; kosong &#x3D; dihapus), &#x60;photo&#x60; (ganti), &#x60;remove_photo&#x60;, &#x60;updated_at&#x60; (kunci optimistik, berbeda → 409 &#x60;DATA_BERUBAH&#x60;), &#x60;is_primary &#x3D; true&#x60; (tempat utama lama otomatis bukan utama; &#x60;false&#x60; diabaikan — utama dipindah dengan memilih tempat lain). Koordinat tidak diubah (buat tempat baru). Lapak lain / terhapus → 404. Foto baru → salinan publik 640/160 px (AT2-26), salinan lama dihapus job ± 5 menit kemudian (AT2-28); tidak bisa dibaca → 422 &#x60;errors.photo&#x60; \&quot;Foto tidak bisa dibaca. Coba foto lain.\&quot;
  ///
  /// Parameters:
  /// * [spotId] - Id tempat milik lapak sendiri (E46). Milik lapak lain / terhapus → 404.
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [updatedAt] - Kunci optimistik (lihat `VersionStamp`).
  /// * [name]
  /// * [address] - Kosong = dihapus.
  /// * [landmark] - Kosong = dihapus.
  /// * [photo]
  /// * [removePhoto]
  /// * [isPrimary]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [OwnSpotResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<OwnSpotResponse>> updateOwnSpot({
    required int spotId,
    AppId? xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    DateTime? updatedAt,
    String? name,
    String? address,
    String? landmark,
    MultipartFile? photo,
    bool? removePhoto,
    bool? isPrimary,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/seller/spots/{spot_id}'.replaceAll(
      '{' r'spot_id' '}',
      encodePathParameter(_serializers, spotId, const FullType(int)),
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
      contentType: 'multipart/form-data',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      _bodyData = FormData.fromMap(<String, dynamic>{
        if (updatedAt != null)
          r'updated_at': encodeParameter(
              _serializers, updatedAt, const FullType(DateTime),
              forMultipart: true),
        if (name != null)
          r'name': encodeParameter(_serializers, name, const FullType(String),
              forMultipart: true),
        if (address != null)
          r'address': encodeParameter(
              _serializers, address, const FullType(String),
              forMultipart: true),
        if (landmark != null)
          r'landmark': encodeParameter(
              _serializers, landmark, const FullType(String),
              forMultipart: true),
        if (photo != null) r'photo': photo,
        if (removePhoto != null)
          r'remove_photo': encodeParameter(
              _serializers, removePhoto, const FullType(bool),
              forMultipart: true),
        if (isPrimary != null)
          r'is_primary': encodeParameter(
              _serializers, isPrimary, const FullType(bool),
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

    OwnSpotResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(OwnSpotResponse),
            ) as OwnSpotResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<OwnSpotResponse>(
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

  /// E51 Pengaturan Lapak (antar &amp; tombol kontak)
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Semua field opsional. - &#x60;delivery_enabled&#x60; (AT2-20): mengubahnya saat sesi berjalan langsung menyalin nilainya ke   \&quot;Bisa antar sekarang\&quot;. - &#x60;delivery_fee&#x60; Rp0–Rp50.000 (tarif tetap per pesanan, BR-PSN-04). - &#x60;delivery_radius_km&#x60; 0,5–10 km kelipatan 0,5; &#x60;null&#x60; &#x3D; pakai &#x60;pesanan.radius_antar_default_km&#x60;. - &#x60;show_contact&#x60; (AT2-21): tombol telepon &amp; WhatsApp di halaman lapak, berlaku seketika. Nama usaha, kategori, dan tipe lapak **tidak** bisa diubah di sini — lewat Admin (KPT-138); field lain di body → 422.
  ///
  /// Parameters:
  /// * [sellerSettingsPatch]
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
  /// Returns a [Future] containing a [Response] with a [SellerSettingsResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SellerSettingsResponse>> updateSellerSettings({
    required SellerSettingsPatch sellerSettingsPatch,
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
    final _path = r'/seller/settings';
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
      const _type = FullType(SellerSettingsPatch);
      _bodyData =
          _serializers.serialize(sellerSettingsPatch, specifiedType: _type);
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

    SellerSettingsResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SellerSettingsResponse),
            ) as SellerSettingsResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SellerSettingsResponse>(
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
