//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/reason_option.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'reason_option_list_response.g.dart';

/// ReasonOptionListResponse
///
/// Properties:
/// * [data]
@BuiltValue()
abstract class ReasonOptionListResponse
    implements
        Built<ReasonOptionListResponse, ReasonOptionListResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<ReasonOption> get data;

  ReasonOptionListResponse._();

  factory ReasonOptionListResponse(
          [void updates(ReasonOptionListResponseBuilder b)]) =
      _$ReasonOptionListResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReasonOptionListResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReasonOptionListResponse> get serializer =>
      _$ReasonOptionListResponseSerializer();
}

class _$ReasonOptionListResponseSerializer
    implements PrimitiveSerializer<ReasonOptionListResponse> {
  @override
  final Iterable<Type> types = const [
    ReasonOptionListResponse,
    _$ReasonOptionListResponse
  ];

  @override
  final String wireName = r'ReasonOptionListResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReasonOptionListResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(ReasonOption)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReasonOptionListResponse object, {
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
    required ReasonOptionListResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ReasonOption)]),
          ) as BuiltList<ReasonOption>;
          result.data.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReasonOptionListResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReasonOptionListResponseBuilder();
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
