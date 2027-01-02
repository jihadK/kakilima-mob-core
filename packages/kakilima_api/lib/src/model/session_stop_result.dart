//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'session_stop_result.g.dart';

/// SessionStopResult
///
/// Properties:
/// * [sellingStatus]
/// * [sellingStatusLabel]
@BuiltValue()
abstract class SessionStopResult
    implements Built<SessionStopResult, SessionStopResultBuilder> {
  @BuiltValueField(wireName: r'selling_status')
  SessionStopResultSellingStatusEnum get sellingStatus;
  // enum sellingStatusEnum {  OFFLINE,  };

  @BuiltValueField(wireName: r'selling_status_label')
  String get sellingStatusLabel;

  SessionStopResult._();

  factory SessionStopResult([void updates(SessionStopResultBuilder b)]) =
      _$SessionStopResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionStopResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionStopResult> get serializer =>
      _$SessionStopResultSerializer();
}

class _$SessionStopResultSerializer
    implements PrimitiveSerializer<SessionStopResult> {
  @override
  final Iterable<Type> types = const [SessionStopResult, _$SessionStopResult];

  @override
  final String wireName = r'SessionStopResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionStopResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'selling_status';
    yield serializers.serialize(
      object.sellingStatus,
      specifiedType: const FullType(SessionStopResultSellingStatusEnum),
    );
    yield r'selling_status_label';
    yield serializers.serialize(
      object.sellingStatusLabel,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionStopResult object, {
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
    required SessionStopResultBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'selling_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SessionStopResultSellingStatusEnum),
          ) as SessionStopResultSellingStatusEnum;
          result.sellingStatus = valueDes;
          break;
        case r'selling_status_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sellingStatusLabel = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionStopResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionStopResultBuilder();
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

class SessionStopResultSellingStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'OFFLINE')
  static const SessionStopResultSellingStatusEnum OFFLINE =
      _$sessionStopResultSellingStatusEnum_OFFLINE;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const SessionStopResultSellingStatusEnum unknownDefaultOpenApi =
      _$sessionStopResultSellingStatusEnum_unknownDefaultOpenApi;

  static Serializer<SessionStopResultSellingStatusEnum> get serializer =>
      _$sessionStopResultSellingStatusEnumSerializer;

  const SessionStopResultSellingStatusEnum._(String name) : super(name);

  static BuiltSet<SessionStopResultSellingStatusEnum> get values =>
      _$sessionStopResultSellingStatusEnumValues;
  static SessionStopResultSellingStatusEnum valueOf(String name) =>
      _$sessionStopResultSellingStatusEnumValueOf(name);
}
