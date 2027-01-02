//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:kakilima_api/src/model/app_id.dart';
import 'package:kakilima_api/src/model/delivery_now_body.dart';
import 'package:kakilima_api/src/model/error_response.dart';
import 'package:kakilima_api/src/model/move_answer_body.dart';
import 'package:kakilima_api/src/model/move_answer_response.dart';
import 'package:kakilima_api/src/model/optional_position_body.dart';
import 'package:kakilima_api/src/model/seller_home_response.dart';
import 'package:kakilima_api/src/model/session_location_body.dart';
import 'package:kakilima_api/src/model/session_location_response.dart';
import 'package:kakilima_api/src/model/session_mode_body.dart';
import 'package:kakilima_api/src/model/session_mode_response.dart';
import 'package:kakilima_api/src/model/session_response.dart';
import 'package:kakilima_api/src/model/session_start_body.dart';
import 'package:kakilima_api/src/model/session_start_response.dart';
import 'package:kakilima_api/src/model/session_stop_response.dart';

class SesiJualanApi {
  final Dio _dio;

  final Serializers _serializers;

  const SesiJualanApi(this._dio, this._serializers);

  /// E25 Jawab \&quot;Anda pindah tempat?\&quot;
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Dipanggil dari tombol notifikasi di latar tanpa membuka app (AT2-44).  - &#x60;MANGKAL_DI_SINI&#x60; → tempat tersimpan terdekat dalam radius posisi baru, atau tempat baru dengan   nama otomatis tanpa lembar (M3; dari Keliling &#x3D; M1). Penuh 10 → tempat lama otomatis dihapus   (KPT-139); semua berjadwal/utama → 422 &#x60;BATAS_TERCAPAI&#x60;. - &#x60;KELILING&#x60; → M2. - &#x60;BERHENTI&#x60; → S4 (&#x60;end_reason &#x3D; PINDAH_TEMPAT_BERHENTI&#x60;), &#x60;session &#x3D; null&#x60;. Ketiganya mengosongkan &#x60;left_spot_at&#x60;. Jawaban saat &#x60;left_spot_at&#x60; sudah kosong tetap diterapkan. Berlaku juga saat &#x60;ISTIRAHAT&#x60; (status tetap). Saat OFFLINE → 200 &#x60;session &#x3D; null&#x60; (notifikasi lama, idempoten).
  ///
  /// Parameters:
  /// * [moveAnswerBody]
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
  /// Returns a [Future] containing a [Response] with a [MoveAnswerResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<MoveAnswerResponse>> answerMovedQuestion({
    required MoveAnswerBody moveAnswerBody,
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
    final _path = r'/seller/session/move-answer';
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
      const _type = FullType(MoveAnswerBody);
      _bodyData = _serializers.serialize(moveAnswerBody, specifiedType: _type);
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

    MoveAnswerResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(MoveAnswerResponse),
            ) as MoveAnswerResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<MoveAnswerResponse>(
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

  /// E26 Istirahat (S2)
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Body kosong. Mode &amp; tempat tetap; pin tetap tampil berlabel Istirahat (KPT-149). Sudah &#x60;ISTIRAHAT&#x60; → 200 (idempoten). OFFLINE → 409 &#x60;SESI_TIDAK_AKTIF&#x60;.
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
  /// Returns a [Future] containing a [Response] with a [SessionResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SessionResponse>> breakSellingSession({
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
    final _path = r'/seller/session/break';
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

    SessionResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SessionResponse),
            ) as SessionResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SessionResponse>(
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

  /// E23 Ganti mode / pilih tempat (M1, M2, M3)
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Hanya saat &#x60;BERJUALAN&#x60; (saat &#x60;ISTIRAHAT&#x60; → 409 &#x60;TRANSISI_TIDAK_SAH&#x60;; saat OFFLINE → 409 &#x60;SESI_TIDAK_AKTIF&#x60;).  - &#x60;mode &#x3D; KELILING&#x60; → M2: tempat dilepas, posisi &#x3D; GPS saat itu, &#x60;auto_end_at&#x60; dihitung ulang (AT2-39). - &#x60;mode &#x3D; MANGKAL&#x60; dengan &#x60;spot_id&#x60; → tempat itu (harus milik lapak, boleh di luar radius karena   dipilih sengaja); dengan &#x60;new_spot&#x60; → tempat baru dibuat (AT2-11..14: tempat tersimpan dalam   radius dipakai ulang → &#x60;spot_reused&#x60;; penuh 10 → tempat lama otomatis dihapus →   &#x60;spot_auto_removed&#x60;, KPT-139) lalu M1; tanpa keduanya → tempat tersimpan dalam radius; tidak   ada → **200 tanpa perubahan mode** dengan &#x60;needs_confirmation &#x3D; MANGKAL_DI_SINI&#x60; + &#x60;suggestion&#x60;   (app membuka H17; Batal &#x3D; tetap Keliling). - Posisi live Mangkal &#x3D; koordinat tempat, bukan GPS mentah (BR-LOK-06). &#x60;last_used_at&#x60; tempat   diperbarui; &#x60;auto_end_at&#x60; dihitung ulang (AT2-53/54). Memilih mode/tempat yang sudah dipakai → 200   tanpa perubahan (idempoten).
  ///
  /// Parameters:
  /// * [sessionModeBody]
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
  /// Returns a [Future] containing a [Response] with a [SessionModeResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SessionModeResponse>> changeSellingMode({
    required SessionModeBody sessionModeBody,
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
    final _path = r'/seller/session/mode';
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
      const _type = FullType(SessionModeBody);
      _bodyData = _serializers.serialize(sessionModeBody, specifiedType: _type);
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

    SessionModeResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SessionModeResponse),
            ) as SessionModeResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SessionModeResponse>(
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

  /// E21 Ringkasan Beranda pedagang
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).**  Satu panggilan untuk Beranda app Pedagang (H07): status &amp; sesi berjalan, visibilitas ke pembeli beserta alasan &amp; cara memperbaikinya (AT2-51, KPT-144), ringkasan dagangan, pengaturan antar, jumlah tempat, dan info sesi terakhir yang diakhiri sistem/Admin (H28). &#x60;session &#x3D; null&#x60; saat OFFLINE. &#x60;pending_question &#x3D; PINDAH_TEMPAT&#x60; dipakai app untuk membuka dialog \&quot;Anda pindah tempat?\&quot; saat dibuka (BR-LOK-10). Waktu memakai offset zona lapak. &#x60;last_session_end&#x60; hanya saat OFFLINE, bila sesi terakhir diakhiri sistem/Admin (bukan pedagang) dalam 12 jam terakhir; selain itu &#x60;null&#x60;.  Semua endpoint &#x60;/seller/_*&#x60; PLAN-02: akun tanpa profil pedagang → 404 &#x60;TIDAK_DITEMUKAN&#x60;; data lapak lain tidak pernah terlihat (&#x60;{id}&#x60; milik lapak lain → 404).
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
  /// Returns a [Future] containing a [Response] with a [SellerHomeResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SellerHomeResponse>> getSellerHome({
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
    final _path = r'/seller/home';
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

    SellerHomeResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SellerHomeResponse),
            ) as SellerHomeResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SellerHomeResponse>(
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

  /// E24 Kirim lokasi / laporan geofence
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).**  &#x60;trigger&#x60;: &#x60;GPS_BERKALA&#x60; (Keliling, tiap &#x60;lokasi.interval_kirim_detik&#x60; / &#x60;lokasi.jarak_kirim_meter&#x60;), &#x60;MANUAL&#x60; (\&quot;Saya di sini sekarang\&quot;, AT2-41), &#x60;GEOFENCE_KELUAR&#x60;, &#x60;GEOFENCE_MASUK&#x60;, &#x60;APP_DIBUKA&#x60; (BR-LOK-10).  - **Keliling (AT2-40):** hanya titik terakhir yang disimpan (tanpa riwayat jejak, NFR-06, KPT-146).   Diterima paling sering 1 kali / 10 detik per lapak; titik yang lebih lama dari yang tersimpan   diabaikan; keduanya &#x60;accepted &#x3D; false&#x60; (bukan error). &#x60;recorded_at&#x60; lebih dari 2 menit di depan jam   server → 422. &#x60;auto_end_at&#x60; &#x3D; &#x60;recorded_at&#x60; + &#x60;sesi.auto_selesai_menit&#x60;. Laporan geofence saat   Keliling diabaikan. - **Mangkal (AT2-42/43):** posisi live tidak berpindah. Jarak ke tempat &gt; radius + &#x60;accuracy_m&#x60; →   &#x60;left_spot_at&#x60; diisi (bila belum) dan &#x60;pending_question &#x3D; PINDAH_TEMPAT&#x60;; jarak ≤ radius (atau   &#x60;GEOFENCE_MASUK&#x60; dalam radius + akurasi) → &#x60;left_spot_at&#x60; dikosongkan; di antaranya diabaikan   (GPS melompat). - Tetap berlaku saat &#x60;ISTIRAHAT&#x60; (KPT-149: Keliling tetap mengirim lokasi). - OFFLINE → 409 &#x60;SESI_TIDAK_AKTIF&#x60;: app menghentikan layanan lokasi. Body permintaan tidak dicatat ke log.
  ///
  /// Parameters:
  /// * [sessionLocationBody]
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
  /// Returns a [Future] containing a [Response] with a [SessionLocationResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SessionLocationResponse>> reportSellerLocation({
    required SessionLocationBody sessionLocationBody,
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
    final _path = r'/seller/session/location';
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
      const _type = FullType(SessionLocationBody);
      _bodyData =
          _serializers.serialize(sessionLocationBody, specifiedType: _type);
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

    SessionLocationResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SessionLocationResponse),
            ) as SessionLocationResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SessionLocationResponse>(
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

  /// E27 Lanjut (S3) / \&quot;Masih jualan\&quot;
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Kembali ke &#x60;BERJUALAN&#x60; dengan mode sebelum istirahat. Juga dipakai aksi **Masih jualan** dari pengingat &#x60;SESI_AKAN_BERAKHIR&#x60; (AT2-55, KPT-143), maka boleh dipanggil saat sudah &#x60;BERJUALAN&#x60;: Mangkal → &#x60;auto_end_at&#x60; dihitung ulang dari sekarang (AT2-53/54); Keliling dengan &#x60;lat&#x60;/&#x60;lng&#x60; → diperlakukan sebagai lokasi baru (AT2-40). OFFLINE → 409 &#x60;SESI_TIDAK_AKTIF&#x60;.
  ///
  /// Parameters:
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [optionalPositionBody]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [SessionResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SessionResponse>> resumeSellingSession({
    AppId? xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    OptionalPositionBody? optionalPositionBody,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/seller/session/resume';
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
      const _type = FullType(OptionalPositionBody);
      _bodyData = optionalPositionBody == null
          ? null
          : _serializers.serialize(optionalPositionBody, specifiedType: _type);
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

    SessionResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SessionResponse),
            ) as SessionResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SessionResponse>(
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

  /// E29 Sakelar \&quot;Bisa antar sekarang\&quot;
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Hanya saat &#x60;BERJUALAN&#x60; dan &#x60;delivery_enabled&#x60; (AT2-30, UR-PSN-15). Berlaku seketika, dicatat event &#x60;BISA_ANTAR&#x60;. Nilai sama → 200 tanpa perubahan. OFFLINE → 409 &#x60;SESI_TIDAK_AKTIF&#x60;; &#x60;ISTIRAHAT&#x60; → 409 &#x60;TRANSISI_TIDAK_SAH&#x60;; &#x60;delivery_enabled &#x3D; false&#x60; → 422.
  ///
  /// Parameters:
  /// * [deliveryNowBody]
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
  /// Returns a [Future] containing a [Response] with a [SessionResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SessionResponse>> setDeliveryAvailableNow({
    required DeliveryNowBody deliveryNowBody,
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
    final _path = r'/seller/session/delivery';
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
      const _type = FullType(DeliveryNowBody);
      _bodyData = _serializers.serialize(deliveryNowBody, specifiedType: _type);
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

    SessionResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SessionResponse),
            ) as SessionResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SessionResponse>(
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

  /// E22 Mulai Jualan (S1 + M0)
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).**  Hanya lapak &#x60;TERVERIFIKASI&#x60; dengan akun aktif (AT2-31); selain itu 403 &#x60;BELUM_BISA_JUALAN&#x60; (pesan sesuai status) atau &#x60;AKUN_DINONAKTIFKAN&#x60;. Posisi HP wajib.  - **Idempoten (AT2-35, NFR-04):** sesi sudah berjalan (ketukan ganda, HP kedua, kirim ulang) →   200 dengan sesi itu dan &#x60;already_running &#x3D; true&#x60;; tidak ada sesi kedua. - **Mode awal (AT2-32, M0):** mode sesi terakhir; sesi pertama dari tipe lapak (&#x60;KELILING&#x60; →   Keliling, &#x60;MANGKAL&#x60;/&#x60;KEDUANYA&#x60; → Mangkal). Mangkal memilih tempat tersimpan dalam   &#x60;lokasi.mangkal_radius_m&#x60;: jadwalnya mencakup sekarang → terdekat → tempat utama. - **Keliling sementara (AT2-34, KPT-140):** mode awal Mangkal tetapi tidak ada tempat dalam radius →   sesi tetap dimulai sebagai Keliling (pin langsung tampil) dengan &#x60;needs_confirmation &#x3D;   JUALAN_DI_SINI&#x60; + &#x60;suggestion&#x60;; app membuka lembar H16. \&quot;Ya, mangkal di sini\&quot; → E23 &#x60;MANGKAL&#x60; +   &#x60;new_spot&#x60;; ditutup → tetap Keliling. - **Zona waktu (AT2-33):** bila &#x60;timezone_source &#x3D; OTOMATIS&#x60;, zona lapak diambil dari kecamatan   terdekat dalam 50 km; koreksi Admin tidak pernah ditimpa. - &#x60;delivery_available_now&#x60; direset ke &#x60;delivery_enabled&#x60; (AT2-22, AT-17). - &#x60;auto_end_at&#x60; disimpan saat ini (AT-10): Keliling &#x3D; posisi terakhir + &#x60;sesi.auto_selesai_menit&#x60;;   Mangkal berjadwal &#x3D; akhir jadwal + &#x60;sesi.auto_selesai_menit&#x60; (KPT-141); Mangkal tanpa jadwal &#x3D;   sekarang + &#x60;sesi.mangkal_maks_jam&#x60;. &#x60;suggestion.name&#x60; hanya cadangan: app mengutamakan nama dari geocoder HP (AT2-14, KPT-148).
  ///
  /// Parameters:
  /// * [sessionStartBody]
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
  /// Returns a [Future] containing a [Response] with a [SessionStartResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SessionStartResponse>> startSellingSession({
    required SessionStartBody sessionStartBody,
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
    final _path = r'/seller/session/start';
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
      const _type = FullType(SessionStartBody);
      _bodyData =
          _serializers.serialize(sessionStartBody, specifiedType: _type);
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

    SessionStartResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SessionStartResponse),
            ) as SessionStartResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SessionStartResponse>(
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

  /// E28 Berhenti Jualan (S4 + M4)
  /// **Belum diimplementasikan — butuh token scope &#x60;pedagang&#x60; (KPT-119).** Menutup sesi (&#x60;end_reason &#x3D; PEDAGANG&#x60;), menghapus posisi live, menyimpan mode terakhir untuk M0 berikutnya (AT2-35). &#x60;lat&#x60;/&#x60;lng&#x60; opsional dicatat sebagai posisi event &#x60;BERHENTI&#x60;. Sudah OFFLINE → 200 (idempoten). Pesanan aktif (PLAN-04) tidak dibatalkan.
  ///
  /// Parameters:
  /// * [xAppId] - App pengirim. Dikirim semua app. Pada permintaan bertoken diabaikan — scope token yang menentukan app (D-22).
  /// * [xAppVersion] - Versi app `MAJOR.MINOR.PATCH` (metadata `+build` boleh). Di bawah `min_version` app itu → 426. Tidak ada / tidak bisa dibaca → 426 juga (D-21), kecuali E10 dan `/health`. Dipasang interceptor klien di setiap permintaan, maka `required: false` di spec.
  /// * [xAppPlatform]
  /// * [xTimezone] - Zona waktu HP (IANA). Zona tidak dikenal → `Asia/Jakarta`.
  /// * [optionalPositionBody]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [SessionStopResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SessionStopResponse>> stopSellingSession({
    AppId? xAppId,
    String? xAppVersion,
    String? xAppPlatform,
    String? xTimezone,
    OptionalPositionBody? optionalPositionBody,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/seller/session/stop';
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
      const _type = FullType(OptionalPositionBody);
      _bodyData = optionalPositionBody == null
          ? null
          : _serializers.serialize(optionalPositionBody, specifiedType: _type);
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

    SessionStopResponse? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SessionStopResponse),
            ) as SessionStopResponse;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SessionStopResponse>(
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
