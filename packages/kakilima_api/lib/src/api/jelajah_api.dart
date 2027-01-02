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
import 'package:kakilima_api/src/model/product_list_response.dart';
import 'package:kakilima_api/src/model/seller_contact_response.dart';
import 'package:kakilima_api/src/model/seller_detail_response.dart';
import 'package:kakilima_api/src/model/seller_nearby_response.dart';
import 'package:kakilima_api/src/model/selling_mode.dart';

class JelajahApi {
  final Dio _dio;

  final Serializers _serializers;

  const JelajahApi(this._dio, this._serializers);

  /// E31 Detail Lapak
  /// Publik; respons tamu &#x3D; respons pembeli masuk (AT3-16). Profil, status, jarak, info antar, tingkat penyelesaian, &#x60;contact_available&#x60;, dan **semua** tempat mangkal tersimpan (maks. 5; urut: jadwal cocok hari ini → tempat utama → terakhir dipakai). Lapak yang tidak boleh tampil (AT3-01: belum/tidak terverifikasi, nonaktif, akun dinonaktifkan, dihapus) → 404 &#x60;TIDAK_DITEMUKAN&#x60;, sama dengan id yang tidak ada.  &#x60;lat&#x60;/&#x60;lng&#x60; opsional (dibulatkan 3 desimal, tidak disimpan/di-log, AT3-17): untuk &#x60;distance_m&#x60; (ke posisi live, atau ke tempat tersimpan terdekat bila tidak &#x60;LIVE&#x60;) dan &#x60;delivery.available_here&#x60;. Tanpa keduanya: &#x60;distance_m&#x60;, &#x60;distance_label&#x60;, &#x60;delivery.available_here&#x60; &#x3D; &#x60;null&#x60;.  Tidak ada nomor HP (hanya lewat E33). Tahap A: &#x60;presence&#x60; selalu &#x60;USUAL&#x60; / tidak &#x60;LIVE&#x60; (&#x60;status_text&#x60; \&quot;Tidak sedang berjualan\&quot;). Sejak 0.5.2 &#x60;schedules&#x60; berisi jadwal tempat (kosong &#x3D; \&quot;Jadwal tidak tetap\&quot;).
  ///
  /// Parameters:
  /// * [id] - Id lapak (`id` dari E30).
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [xInstallId] - UUID acak yang dibuat app saat instal, untuk rate limit & cache endpoint publik (§7.1a). Bukan id perangkat.
  /// * [lat] - Lintang pembeli (bersama `lng`), kotak Indonesia −11..6.
  /// * [lng] - Bujur pembeli (bersama `lat`), kotak Indonesia 95..141.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [SellerDetailResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SellerDetailResponse>> getSeller({
    required int id,
    AppId? xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    String? xInstallId,
    num? lat,
    num? lng,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/sellers/{id}'.replaceAll(
      '{' r'id' '}',
      encodePathParameter(_serializers, id, const FullType(int)),
    );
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
      if (lat != null)
        r'lat': encodeParameter(_serializers, lat, const FullType(num)),
      if (lng != null)
        r'lng': encodeParameter(_serializers, lng, const FullType(num)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    SellerDetailResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SellerDetailResponse),
            ) as SellerDetailResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SellerDetailResponse>(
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

  /// E32 Katalog lapak
  /// **Tahap B — belum diimplementasikan** (menunggu katalog PLAN-02). Sebelum itu route tidak ada (404) dan app menyembunyikan bagian Dagangan.  Publik; respons tamu &#x3D; respons pembeli masuk. Tanpa paginasi, maks. 200 produk; urut: Tersedia dulu, lalu urutan pedagang, lalu nama. Tidak memuat angka stok (AT3-21, KP3-07), produk terhapus, atau yang disembunyikan Admin. Lapak AT3-01 → 404 seperti E31. Produk tanpa foto tetap tampil dengan &#x60;photo_urls: []&#x60; (KPT-136).
  ///
  /// Parameters:
  /// * [id] - Id lapak (`id` dari E30).
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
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
  /// Returns a [Future] containing a [Response] with a [ProductListResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<ProductListResponse>> listSellerProducts({
    required int id,
    AppId? xAppId,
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
    final _path = r'/sellers/{id}/products'.replaceAll(
      '{' r'id' '}',
      encodePathParameter(_serializers, id, const FullType(int)),
    );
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

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    ProductListResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(ProductListResponse),
            ) as ProductListResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<ProductListResponse>(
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

  /// E33 Kontak pedagang (Telepon / WhatsApp)
  /// **Tahap C — belum diimplementasikan; butuh token login scope &#x60;pembeli&#x60; (KPT-119).** Sampai itu app menyembunyikan tombol Telepon/WA (KP3-14).  Body kosong. POST agar tidak di-cache/prefetch dan diperlakukan sebagai aksi. Tamu tidak pernah mendapat nomor: tanpa token → 401 → app membuka lembar \&quot;Masuk dulu\&quot;, lalu kembali ke Detail Lapak dan melanjutkan aksi (AT3-15, KPT-118). &#x60;whatsapp_url&#x60; membawa pesan awal \&quot;Halo {nama lapak}, saya lihat lapak Anda di KAKI LIMA.\&quot; (KP3-10). Nomor tidak disimpan app di luar aksi. &#x60;show_contact &#x3D; false&#x60; → 403 &#x60;KONTAK_TIDAK_TERSEDIA&#x60;. Lapak AT3-01 → 404.
  ///
  /// Parameters:
  /// * [id] - Id lapak (`id` dari E30).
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
  /// Returns a [Future] containing a [Response] with a [SellerContactResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SellerContactResponse>> revealSellerContact({
    required int id,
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
    final _path = r'/sellers/{id}/contact'.replaceAll(
      '{' r'id' '}',
      encodePathParameter(_serializers, id, const FullType(int)),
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

    SellerContactResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SellerContactResponse),
            ) as SellerContactResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SellerContactResponse>(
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

  /// E30 Cari pedagang sekitar
  /// Publik (tamu &amp; pembeli masuk mendapat respons **identik**; token diabaikan, AT3-16). Peta + daftar Beranda (H06) dan hasil Cari &amp; filter (H30). Batas jelajah tamu bersama E09/E10/E19 (D-26); &#x60;X-App-Id&#x60; (422) dan &#x60;X-App-Version&#x60; (426) diperiksa seperti endpoint publik lain.  **Privasi pembeli (AT3-17, KP3-12).** Server membulatkan &#x60;lat&#x60;/&#x60;lng&#x60; ke **3 desimal** (± 110 m) sebelum menghitung jarak &amp; menyimpan cache; koordinat pembeli tidak disimpan dan tidak dicatat ke log. Pusat yang dipakai dikembalikan di &#x60;meta.center&#x60;. &#x60;distance_m&#x60; dihitung dari pusat itu.  **Siapa yang tampil (AT3-01..AT3-05, KP3-01/02).** Hanya lapak TERVERIFIKASI dengan profil &amp; akun aktif. &#x60;presence &#x3D; LIVE&#x60; &#x3D; sedang berjualan dengan posisi segar (pin mode saat ini); &#x60;presence &#x3D; USUAL&#x60; &#x3D; tidak sedang berjualan (atau tersembunyi BR-LOK-02/08) tetapi punya tempat mangkal tersimpan dalam radius → pin redup \&quot;Biasanya di sini\&quot; pada **tempat tersimpan terdekat**. Satu baris per lapak. Lapak tanpa tempat tersimpan dan tidak &#x60;LIVE&#x60; tidak tampil (E31 tetap bisa dibuka). Untuk &#x60;USUAL&#x60;, &#x60;selling_status&#x60; selalu &#x60;OFFLINE&#x60; (\&quot;Tidak Berjualan\&quot;) dan &#x60;selling_mode&#x60; &#x60;null&#x60;.  **Urutan (AT3-07):** &#x60;LIVE&#x60; dulu, lalu &#x60;USUAL&#x60;; di tiap kelompok jarak naik, jarak sama → &#x60;business_name&#x60;. **Batas (AT3-08):** maks. 50 baris tanpa paginasi; lebih dari itu &#x60;meta.has_more &#x3D; true&#x60;. Daftar kosong bukan error.  **Kata kunci (AT3-09, KP3-11):** dirapikan (huruf kecil, spasi ganda → satu, tanda baca di tepi dibuang), 2–40 huruf. Cocok bila terkandung di nama lapak atau nama kategori (Tahap B: juga nama produk → &#x60;matched_products&#x60;, maks. 3). &#x60;%&#x60; dan &#x60;_&#x60; dicari sebagai huruf biasa. Tidak mencari nama tempat/daerah.  **Filter:** &#x60;category_id&#x60; (kategori ada, boleh nonaktif); &#x60;mode&#x60; (AT3-11, KP3-03: &#x60;LIVE&#x60; menurut mode saat ini, &#x60;USUAL&#x60; menurut tipe lapak — &#x60;KEDUANYA&#x60; cocok dengan keduanya); &#x60;delivery&#x3D;true&#x60; (AT3-10, KP3-05: hanya &#x60;LIVE&#x60; BERJUALAN yang melayani antar, \&quot;Bisa antar sekarang\&quot; menyala, dan pusat dalam radius antar; &#x60;USUAL&#x60; tidak pernah cocok). Filter \&quot;Terima Open PO\&quot; belum ada (KP3-04); parameter tak dikenal diabaikan.  **Tahap A (implementasi saat ini):** hanya &#x60;USUAL&#x60;; &#x60;LIVE&#x60; menyusul data sesi PLAN-02. Hasil di-cache server 15 detik per kombinasi pusat-terbulat + filter (AT3-25: perubahan Admin tampil ≤ 15 detik + &#x60;max-age&#x60; 10 detik). Tidak pernah memuat nomor HP, waktu posisi, atau riwayat posisi (AT3-15, AT3-18, KP3-08).
  ///
  /// Parameters:
  /// * [lat] - Lintang pusat pencarian (lokasi HP atau titik pusat daerah H15), kotak Indonesia −11..6.
  /// * [lng] - Bujur pusat pencarian, kotak Indonesia 95..141.
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [xInstallId] - UUID acak yang dibuat app saat instal, untuk rate limit & cache endpoint publik (§7.1a). Bukan id perangkat.
  /// * [radiusKm] - Radius km (app menawarkan 1 / 3 / 5, KP3-06). Kosong = `cari.radius_default_km` (3). Minimal 0,5; di atas `meta.radius_max_km` (2 × radius awal = 6) **dipotong** ke batas itu tanpa error. Nilai yang dipakai ada di `meta.radius_km`.
  /// * [q] - Kata kunci 2–40 huruf setelah dirapikan. Kosong atau hanya spasi = tanpa kata kunci; tanda baca saja (mis. `!!`) atau 1 huruf → 422.
  /// * [categoryId] - Id kategori (E09). Kategori nonaktif boleh; tidak ada → 422.
  /// * [mode] - Cara jualan (AT3-11). Kosong = semua.
  /// * [delivery] - `true` = hanya yang bisa diantar sekarang (AT3-10).
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [SellerNearbyResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SellerNearbyResponse>> searchNearbySellers({
    required num lat,
    required num lng,
    AppId? xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    String? xInstallId,
    num? radiusKm,
    String? q,
    int? categoryId,
    SellingMode? mode,
    bool? delivery,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/sellers/nearby';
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
      r'lat': encodeParameter(_serializers, lat, const FullType(num)),
      r'lng': encodeParameter(_serializers, lng, const FullType(num)),
      if (radiusKm != null)
        r'radius_km':
            encodeParameter(_serializers, radiusKm, const FullType(num)),
      if (q != null)
        r'q': encodeParameter(_serializers, q, const FullType(String)),
      if (categoryId != null)
        r'category_id':
            encodeParameter(_serializers, categoryId, const FullType(int)),
      if (mode != null)
        r'mode':
            encodeParameter(_serializers, mode, const FullType(SellingMode)),
      if (delivery != null)
        r'delivery':
            encodeParameter(_serializers, delivery, const FullType(bool)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    SellerNearbyResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SellerNearbyResponse),
            ) as SellerNearbyResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SellerNearbyResponse>(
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
