import 'dart:io';

import 'package:dio/dio.dart';

import '../api/kl_api.dart';

/// Jenis kegagalan, dipakai layar untuk memilih tampilan (error / offline / login ulang / H12 / H13).
enum KlErrorKind {
  offline,
  timeout,
  unauthorized, // 401 BELUM_MASUK -> gerbang login (H02)
  accountDisabled, // 403 AKUN_DINONAKTIFKAN -> H12
  forbidden, // 403 TIDAK_DIIZINKAN
  notFound, // 404
  conflict, // 409 TRANSISI_TIDAK_SAH
  expired, // 410 OTP_KEDALUWARSA
  payloadTooLarge, // 413
  validation, // 422 (lihat juga [KlApiException.isAppConflict])
  updateRequired, // 426 PERLU_PEMBARUAN -> H13
  tooManyRequests, // 429 (+ retryAfter)
  server, // 5xx
  cancelled,
  unknown,
}

/// Pesan cadangan bila server tidak mengirim `message`.
/// TODO(l10n): pindahkan ke ARB saat bahasa kedua ditambahkan.
abstract final class KlErrorMessages {
  static const offline =
      'Tidak ada koneksi internet. Periksa sinyal lalu coba lagi.';
  static const timeout = 'Koneksi lambat. Coba lagi sebentar lagi.';
  static const unauthorized = 'Sesi Anda sudah berakhir. Silakan masuk lagi.';
  static const accountDisabled =
      'Akun Anda dinonaktifkan. Hubungi Admin KAKI LIMA.';
  static const forbidden = 'Anda tidak punya akses untuk aksi ini.';
  static const notFound = 'Data tidak ditemukan.';
  static const conflict = 'Status tidak bisa diubah dari kondisi sekarang.';
  static const expired = 'Kode sudah tidak berlaku. Minta kode baru.';
  static const payloadTooLarge = 'Ukuran foto maksimal 5 MB.';
  static const validation = 'Periksa kembali isian Anda.';
  static const updateRequired =
      'Ada versi baru aplikasi. Perbarui dulu untuk melanjutkan.';
  static const tooManyRequests =
      'Terlalu banyak permintaan. Coba lagi sebentar lagi.';
  static const server = 'Maaf, terjadi gangguan. Coba lagi.';
  static const cancelled = 'Permintaan dibatalkan.';
  static const unknown = 'Maaf, terjadi gangguan. Coba lagi.';
}

/// Error API terpadu dari `ErrorResponse` spec (PLAN-01 §7.1):
/// `{"message": "...", "code": "KODE", "errors": {"field": ["pesan"]}, "retry_after": 30}`.
class KlApiException implements Exception {
  const KlApiException({
    required this.kind,
    required this.message,
    this.statusCode,
    this.code,
    this.fieldErrors = const {},
    this.retryAfter,
  });

  final KlErrorKind kind;

  /// Pesan Bahasa Indonesia yang aman ditampilkan ke pengguna.
  final String message;
  final int? statusCode;

  /// Kode error server mentah (`ErrorCode` di spec), mis. `BELUM_MASUK`.
  /// Disimpan sebagai teks agar kode baru dari server tidak membuat app gagal.
  final String? code;

  /// Hanya untuk 422.
  final Map<String, List<String>> fieldErrors;

  /// Hanya untuk 429: dari body `retry_after` atau header `Retry-After`.
  final Duration? retryAfter;

  bool get isOffline =>
      kind == KlErrorKind.offline || kind == KlErrorKind.timeout;

  /// 422 karena app tidak dikenal / bertentangan dengan scope token (D-22):
  /// `errors.app` (body) atau `errors.X-App-Id` (header). Ini bug build app,
  /// bukan salah isian pengguna — tampilkan pesan umum, jangan di bawah isian.
  bool get isAppConflict =>
      kind == KlErrorKind.validation &&
      (fieldErrors.containsKey('app') || fieldErrors.containsKey('X-App-Id'));

  /// Bandingkan dengan enum hasil generate, mis. `hasCode(ErrorCode.OTP_SALAH)`.
  bool hasCode(ErrorCode errorCode) => code == klWireName(errorCode);

  String? firstFieldError(String field) {
    final list = fieldErrors[field];
    return (list == null || list.isEmpty) ? null : list.first;
  }

  /// Ambil [KlApiException] dari error apa pun (mis. di `catch` repository).
  static KlApiException from(Object error) {
    if (error is KlApiException) return error;
    if (error is DioException) {
      final inner = error.error;
      if (inner is KlApiException) return inner;
      return fromDio(error);
    }
    if (error is SocketException) {
      return const KlApiException(
        kind: KlErrorKind.offline,
        message: KlErrorMessages.offline,
      );
    }
    return const KlApiException(
      kind: KlErrorKind.unknown,
      message: KlErrorMessages.unknown,
    );
  }

  static KlApiException fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const KlApiException(
          kind: KlErrorKind.timeout,
          message: KlErrorMessages.timeout,
        );
      case DioExceptionType.connectionError:
        return const KlApiException(
          kind: KlErrorKind.offline,
          message: KlErrorMessages.offline,
        );
      case DioExceptionType.cancel:
        return const KlApiException(
          kind: KlErrorKind.cancelled,
          message: KlErrorMessages.cancelled,
        );
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        if (e.error is SocketException || e.error is HttpException) {
          return const KlApiException(
            kind: KlErrorKind.offline,
            message: KlErrorMessages.offline,
          );
        }
        return const KlApiException(
          kind: KlErrorKind.unknown,
          message: KlErrorMessages.unknown,
        );
      case DioExceptionType.badResponse:
        return fromResponse(
          e.response?.statusCode,
          e.response?.data,
          retryAfterHeader: e.response?.headers.value('retry-after'),
        );
    }
  }

  static KlApiException fromResponse(
    int? status,
    Object? body, {
    String? retryAfterHeader,
  }) {
    String? message;
    String? code;
    int? retrySeconds;
    var fieldErrors = const <String, List<String>>{};
    if (body is Map) {
      final m = body['message'];
      final c = body['code'];
      if (m is String && m.isNotEmpty) message = m;
      if (c is String && c.isNotEmpty) code = c;
      final errs = body['errors'];
      if (errs is Map) {
        fieldErrors = {
          for (final entry in errs.entries)
            entry.key.toString(): entry.value is List
                ? (entry.value as List).map((v) => v.toString()).toList()
                : [entry.value.toString()],
        };
      }
      final r = body['retry_after'];
      if (r is num && r >= 0) retrySeconds = r.toInt();
    }
    retrySeconds ??= int.tryParse(retryAfterHeader?.trim() ?? '');

    var (kind, fallback) = _kindFor(status);
    if (status == 403 && code == klWireName(ErrorCode.AKUN_DINONAKTIFKAN)) {
      kind = KlErrorKind.accountDisabled;
      fallback = KlErrorMessages.accountDisabled;
    }
    return KlApiException(
      kind: kind,
      message: message ?? fallback,
      statusCode: status,
      code: code,
      fieldErrors: fieldErrors,
      retryAfter: status == 429 && retrySeconds != null
          ? Duration(seconds: retrySeconds)
          : null,
    );
  }

  static (KlErrorKind, String) _kindFor(int? status) => switch (status) {
    401 => (KlErrorKind.unauthorized, KlErrorMessages.unauthorized),
    403 => (KlErrorKind.forbidden, KlErrorMessages.forbidden),
    404 => (KlErrorKind.notFound, KlErrorMessages.notFound),
    409 => (KlErrorKind.conflict, KlErrorMessages.conflict),
    410 => (KlErrorKind.expired, KlErrorMessages.expired),
    413 => (KlErrorKind.payloadTooLarge, KlErrorMessages.payloadTooLarge),
    422 => (KlErrorKind.validation, KlErrorMessages.validation),
    426 => (KlErrorKind.updateRequired, KlErrorMessages.updateRequired),
    429 => (KlErrorKind.tooManyRequests, KlErrorMessages.tooManyRequests),
    final s? when s >= 500 => (KlErrorKind.server, KlErrorMessages.server),
    _ => (KlErrorKind.unknown, KlErrorMessages.unknown),
  };

  /// Tidak memuat token/OTP; aman untuk log.
  @override
  String toString() =>
      'KlApiException(${kind.name}, status: $statusCode, code: $code)';
}
