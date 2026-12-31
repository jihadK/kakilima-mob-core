import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';
import 'package:kakilima_api/kakilima_api.dart';

export 'package:kakilima_api/kakilima_api.dart';

/// Membungkus klien hasil generate (`packages/kakilima_api`, dari spec OpenAPI)
/// di atas [Dio] milik `kakilima_core`, sehingga header, token, dan pemetaan
/// error tetap terpusat di interceptor core.
///
/// `interceptors: const []` mencegah klien generate memasang interceptor
/// auth bawaannya sendiri (token dipasang `KlAuthInterceptor`).
KakilimaApi createKlApi(Dio dio) =>
    KakilimaApi(dio: dio, interceptors: const []);

/// Nilai kabel (wire name) enum hasil generate, mis. `AppId.CUSTOMER` -> `CUSTOMER`.
String klWireName(Object enumValue) {
  final serialized = standardSerializers.serialize(
    enumValue,
    specifiedType: FullType(enumValue.runtimeType),
  );
  return serialized is String ? serialized : enumValue.toString();
}
