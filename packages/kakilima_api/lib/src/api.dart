//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:dio/dio.dart';
import 'package:built_value/serializer.dart';
import 'package:kakilima_api/src/serializers.dart';
import 'package:kakilima_api/src/auth/api_key_auth.dart';
import 'package:kakilima_api/src/auth/basic_auth.dart';
import 'package:kakilima_api/src/auth/bearer_auth.dart';
import 'package:kakilima_api/src/auth/oauth.dart';
import 'package:kakilima_api/src/api/jelajah_api.dart';
import 'package:kakilima_api/src/api/lapak_api.dart';
import 'package:kakilima_api/src/api/masuk_api.dart';
import 'package:kakilima_api/src/api/notifikasi_api.dart';
import 'package:kakilima_api/src/api/pendaftaran_pedagang_api.dart';
import 'package:kakilima_api/src/api/perangkat_api.dart';
import 'package:kakilima_api/src/api/profil_api.dart';
import 'package:kakilima_api/src/api/referensi_api.dart';
import 'package:kakilima_api/src/api/sesi_jualan_api.dart';
import 'package:kakilima_api/src/api/sistem_api.dart';

class KakilimaApi {
  static const String basePath = r'http://127.0.0.1:8000/api/v1';

  final Dio dio;
  final Serializers serializers;

  KakilimaApi({
    Dio? dio,
    Serializers? serializers,
    String? basePathOverride,
    List<Interceptor>? interceptors,
  })  : this.serializers = serializers ?? standardSerializers,
        this.dio = dio ??
            Dio(BaseOptions(
              baseUrl: basePathOverride ?? basePath,
              connectTimeout: const Duration(milliseconds: 5000),
              receiveTimeout: const Duration(milliseconds: 3000),
            )) {
    if (interceptors == null) {
      this.dio.interceptors.addAll([
        OAuthInterceptor(),
        BasicAuthInterceptor(),
        BearerAuthInterceptor(),
        ApiKeyAuthInterceptor(),
      ]);
    } else {
      this.dio.interceptors.addAll(interceptors);
    }
  }

  void setOAuthToken(String name, String token) {
    if (this.dio.interceptors.any((i) => i is OAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is OAuthInterceptor)
              as OAuthInterceptor)
          .tokens[name] = token;
    }
  }

  /// Removes the OAuth token associated with the given [name].
  ///
  /// If no [OAuthInterceptor] is registered or no token exists for the given
  /// [name], this method has no effect.
  void removeOAuthToken(String name) {
    if (this.dio.interceptors.any((i) => i is OAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is OAuthInterceptor)
              as OAuthInterceptor)
          .tokens
          .remove(name);
    }
  }

  void setBearerAuth(String name, String token) {
    if (this.dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor)
              as BearerAuthInterceptor)
          .tokens[name] = token;
    }
  }

  /// Removes the bearer authentication token associated with the given [name].
  ///
  /// If no [BearerAuthInterceptor] is registered or no token exists for the
  /// given [name], this method has no effect.
  void removeBearerAuth(String name) {
    if (this.dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor)
              as BearerAuthInterceptor)
          .tokens
          .remove(name);
    }
  }

  void setBasicAuth(String name, String username, String password) {
    if (this.dio.interceptors.any((i) => i is BasicAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BasicAuthInterceptor)
              as BasicAuthInterceptor)
          .authInfo[name] = BasicAuthInfo(username, password);
    }
  }

  /// Removes the basic authentication credentials associated with the given [name].
  ///
  /// If no [BasicAuthInterceptor] is registered or no credentials exist for the
  /// given [name], this method has no effect.
  void removeBasicAuth(String name) {
    if (this.dio.interceptors.any((i) => i is BasicAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BasicAuthInterceptor)
              as BasicAuthInterceptor)
          .authInfo
          .remove(name);
    }
  }

  void setApiKey(String name, String apiKey) {
    if (this.dio.interceptors.any((i) => i is ApiKeyAuthInterceptor)) {
      (this
                  .dio
                  .interceptors
                  .firstWhere((element) => element is ApiKeyAuthInterceptor)
              as ApiKeyAuthInterceptor)
          .apiKeys[name] = apiKey;
    }
  }

  /// Removes the API key associated with the given [name].
  ///
  /// If no [ApiKeyAuthInterceptor] is registered or no API key exists for the
  /// given [name], this method has no effect.
  void removeApiKey(String name) {
    if (this.dio.interceptors.any((i) => i is ApiKeyAuthInterceptor)) {
      (this
                  .dio
                  .interceptors
                  .firstWhere((element) => element is ApiKeyAuthInterceptor)
              as ApiKeyAuthInterceptor)
          .apiKeys
          .remove(name);
    }
  }

  /// Get JelajahApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  JelajahApi getJelajahApi() {
    return JelajahApi(dio, serializers);
  }

  /// Get LapakApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  LapakApi getLapakApi() {
    return LapakApi(dio, serializers);
  }

  /// Get MasukApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MasukApi getMasukApi() {
    return MasukApi(dio, serializers);
  }

  /// Get NotifikasiApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  NotifikasiApi getNotifikasiApi() {
    return NotifikasiApi(dio, serializers);
  }

  /// Get PendaftaranPedagangApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PendaftaranPedagangApi getPendaftaranPedagangApi() {
    return PendaftaranPedagangApi(dio, serializers);
  }

  /// Get PerangkatApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PerangkatApi getPerangkatApi() {
    return PerangkatApi(dio, serializers);
  }

  /// Get ProfilApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ProfilApi getProfilApi() {
    return ProfilApi(dio, serializers);
  }

  /// Get ReferensiApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ReferensiApi getReferensiApi() {
    return ReferensiApi(dio, serializers);
  }

  /// Get SesiJualanApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  SesiJualanApi getSesiJualanApi() {
    return SesiJualanApi(dio, serializers);
  }

  /// Get SistemApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  SistemApi getSistemApi() {
    return SistemApi(dio, serializers);
  }
}
