import 'package:dio/dio.dart';

import '../config/kl_env.dart';
import '../error/kl_api_exception.dart';
import '../storage/token_storage.dart';

/// Header wajib PLAN-01 §7.1 / spec: Accept, X-App-Id, X-App-Version,
/// X-App-Platform, X-Timezone, X-Install-Id. Menimpa nilai yang diisi klien
/// hasil generate agar satu sumber (identitas app) saja.
class KlHeaderInterceptor extends Interceptor {
  KlHeaderInterceptor(this.clientInfo);

  final KlClientInfo clientInfo;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final h = options.headers;
    h['Accept'] = 'application/json';
    h['X-App-Id'] = clientInfo.appWireName;
    h['X-App-Version'] = clientInfo.appVersion;
    h['X-App-Platform'] = clientInfo.platform;
    final tz = clientInfo.timezone;
    if (tz != null && tz.isNotEmpty) {
      h['X-Timezone'] = tz;
    } else {
      h.remove('X-Timezone');
    }
    final install = clientInfo.installId;
    if (install != null && install.isNotEmpty) {
      h['X-Install-Id'] = install;
    } else {
      h.remove('X-Install-Id');
    }
    handler.next(options);
  }
}

/// Menambahkan `Authorization: Bearer <token>` bila ada token.
///
/// Endpoint publik (`security: []` di spec) tidak diberi token: klien hasil
/// generate menandainya dengan `extra['secure'] == []`. Request manual dapat
/// menonaktifkannya: `Options(extra: {KlAuthInterceptor.skipAuth: true})`.
/// Pada 401 untuk request bertoken, token lokal dihapus dan [onUnauthorized]
/// dipanggil (arahkan ke layar masuk).
class KlAuthInterceptor extends QueuedInterceptor {
  KlAuthInterceptor(this.tokenStorage, {this.onUnauthorized});

  static const skipAuth = 'kl_skip_auth';

  final TokenStorage tokenStorage;
  final void Function()? onUnauthorized;

  static bool isPublic(RequestOptions options) {
    if (options.extra[skipAuth] == true) return true;
    final secure = options.extra['secure'];
    return secure is List && secure.isEmpty;
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!isPublic(options)) {
      final token = await tokenStorage.read();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final hadAuth = err.requestOptions.headers.containsKey('Authorization');
    if (err.response?.statusCode == 401 && hadAuth) {
      await tokenStorage.clear();
      onUnauthorized?.call();
    }
    handler.next(err);
  }
}

/// Mengubah setiap [DioException] menjadi [KlApiException] di `err.error`,
/// sehingga repository cukup memanggil `KlApiException.from(e)`.
///
/// Status global ikut diumumkan: 426 -> [onUpdateRequired] (layar H13),
/// 403 `AKUN_DINONAKTIFKAN` -> [onAccountDisabled] (layar H12).
class KlErrorInterceptor extends Interceptor {
  KlErrorInterceptor({this.onUpdateRequired, this.onAccountDisabled});

  final void Function()? onUpdateRequired;
  final void Function()? onAccountDisabled;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final mapped = KlApiException.fromDio(err);
    switch (mapped.kind) {
      case KlErrorKind.updateRequired:
        onUpdateRequired?.call();
      case KlErrorKind.accountDisabled:
        onAccountDisabled?.call();
      default:
        break;
    }
    handler.next(err.copyWith(error: mapped));
  }
}
