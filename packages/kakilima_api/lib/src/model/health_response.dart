//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'health_response.g.dart';

/// HealthResponse
///
/// Properties:
/// * [status] - `ok` bila semua pemeriksaan lulus.
/// * [db] - Hasil pemeriksaan koneksi database.
@BuiltValue()
abstract class HealthResponse
    implements Built<HealthResponse, HealthResponseBuilder> {
  /// `ok` bila semua pemeriksaan lulus.
  @BuiltValueField(wireName: r'status')
  HealthResponseStatusEnum get status;
  // enum statusEnum {  ok,  error,  };

  /// Hasil pemeriksaan koneksi database.
  @BuiltValueField(wireName: r'db')
  HealthResponseDbEnum get db;
  // enum dbEnum {  ok,  error,  };

  HealthResponse._();

  factory HealthResponse([void updates(HealthResponseBuilder b)]) =
      _$HealthResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HealthResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HealthResponse> get serializer =>
      _$HealthResponseSerializer();
}

class _$HealthResponseSerializer
    implements PrimitiveSerializer<HealthResponse> {
  @override
  final Iterable<Type> types = const [HealthResponse, _$HealthResponse];

  @override
  final String wireName = r'HealthResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HealthResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(HealthResponseStatusEnum),
    );
    yield r'db';
    yield serializers.serialize(
      object.db,
      specifiedType: const FullType(HealthResponseDbEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    HealthResponse object, {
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
    required HealthResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(HealthResponseStatusEnum),
          ) as HealthResponseStatusEnum;
          result.status = valueDes;
          break;
        case r'db':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(HealthResponseDbEnum),
          ) as HealthResponseDbEnum;
          result.db = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HealthResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HealthResponseBuilder();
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

/// `ok` bila semua pemeriksaan lulus.
class HealthResponseStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'ok')
  static const HealthResponseStatusEnum ok = _$healthResponseStatusEnum_ok;
  @BuiltValueEnumConst(wireName: r'error')
  static const HealthResponseStatusEnum error =
      _$healthResponseStatusEnum_error;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const HealthResponseStatusEnum unknownDefaultOpenApi =
      _$healthResponseStatusEnum_unknownDefaultOpenApi;

  static Serializer<HealthResponseStatusEnum> get serializer =>
      _$healthResponseStatusEnumSerializer;

  const HealthResponseStatusEnum._(String name) : super(name);

  static BuiltSet<HealthResponseStatusEnum> get values =>
      _$healthResponseStatusEnumValues;
  static HealthResponseStatusEnum valueOf(String name) =>
      _$healthResponseStatusEnumValueOf(name);
}

/// Hasil pemeriksaan koneksi database.
class HealthResponseDbEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'ok')
  static const HealthResponseDbEnum ok = _$healthResponseDbEnum_ok;
  @BuiltValueEnumConst(wireName: r'error')
  static const HealthResponseDbEnum error = _$healthResponseDbEnum_error;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const HealthResponseDbEnum unknownDefaultOpenApi =
      _$healthResponseDbEnum_unknownDefaultOpenApi;

  static Serializer<HealthResponseDbEnum> get serializer =>
      _$healthResponseDbEnumSerializer;

  const HealthResponseDbEnum._(String name) : super(name);

  static BuiltSet<HealthResponseDbEnum> get values =>
      _$healthResponseDbEnumValues;
  static HealthResponseDbEnum valueOf(String name) =>
      _$healthResponseDbEnumValueOf(name);
}
