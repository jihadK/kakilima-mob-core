//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:kakilima_api/src/model/error_code.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'error_response.g.dart';

/// ErrorResponse
///
/// Properties:
/// * [message] - Pesan Bahasa Indonesia yang langsung ditampilkan ke pengguna.
/// * [code]
/// * [errors] - Hanya pada 422 — pesan per nama field.
/// * [retryAfter] - Hanya pada 429 — detik tunggu (sama dengan header `Retry-After`).
@BuiltValue()
abstract class ErrorResponse
    implements Built<ErrorResponse, ErrorResponseBuilder> {
  /// Pesan Bahasa Indonesia yang langsung ditampilkan ke pengguna.
  @BuiltValueField(wireName: r'message')
  String get message;

  @BuiltValueField(wireName: r'code')
  ErrorCode get code;
  // enum codeEnum {  BELUM_MASUK,  AKUN_DINONAKTIFKAN,  TIDAK_DIIZINKAN,  TIDAK_DITEMUKAN,  METODE_TIDAK_DIDUKUNG,  TRANSISI_TIDAK_SAH,  FILE_TERLALU_BESAR,  DATA_TIDAK_VALID,  PERLU_PEMBARUAN,  TERLALU_BANYAK_PERMINTAAN,  PERMINTAAN_TIDAK_VALID,  KESALAHAN_SERVER,  NOMOR_TIDAK_VALID,  OTP_TUNGGU,  OTP_BATAS_KIRIM,  OTP_TERKUNCI,  OTP_GAGAL_KIRIM,  OTP_SALAH,  OTP_KEDALUWARSA,  SUDAH_TERDAFTAR_PEDAGANG,  NAMA_BELUM_DIISI,  KONTAK_TIDAK_TERSEDIA,  BELUM_BISA_JUALAN,  SESI_TIDAK_AKTIF,  TEMPAT_SEDANG_DIPAKAI,  BATAS_TERCAPAI,  DATA_BERUBAH,  };

  /// Hanya pada 422 — pesan per nama field.
  @BuiltValueField(wireName: r'errors')
  BuiltMap<String, BuiltList<String>>? get errors;

  /// Hanya pada 429 — detik tunggu (sama dengan header `Retry-After`).
  @BuiltValueField(wireName: r'retry_after')
  int? get retryAfter;

  ErrorResponse._();

  factory ErrorResponse([void updates(ErrorResponseBuilder b)]) =
      _$ErrorResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ErrorResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ErrorResponse> get serializer =>
      _$ErrorResponseSerializer();
}

class _$ErrorResponseSerializer implements PrimitiveSerializer<ErrorResponse> {
  @override
  final Iterable<Type> types = const [ErrorResponse, _$ErrorResponse];

  @override
  final String wireName = r'ErrorResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ErrorResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(String),
    );
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(ErrorCode),
    );
    if (object.errors != null) {
      yield r'errors';
      yield serializers.serialize(
        object.errors,
        specifiedType: const FullType(BuiltMap, [
          FullType(String),
          FullType(BuiltList, [FullType(String)])
        ]),
      );
    }
    if (object.retryAfter != null) {
      yield r'retry_after';
      yield serializers.serialize(
        object.retryAfter,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ErrorResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object,
            specifiedType: specifiedType)
        .toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ErrorResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ErrorCode),
          ) as ErrorCode;
          result.code = valueDes;
          break;
        case r'errors':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [
              FullType(String),
              FullType(BuiltList, [FullType(String)])
            ]),
          ) as BuiltMap<String, BuiltList<String>>?;
          if (valueDes == null) continue;
          result.errors.replace(valueDes);
          break;
        case r'retry_after':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.retryAfter = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ErrorResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ErrorResponseBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}
