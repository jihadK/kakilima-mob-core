//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:kakilima_api/src/model/day_time_value.dart';
import 'dart:core';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'param_value.g.dart';

/// Nilai satu parameter publik — bilangan, teks jam `\"HH:mm\"`, atau objek DAY_TIME.
///
/// Properties:
/// * [daysBefore]
/// * [time]
@BuiltValue()
abstract class ParamValue implements Built<ParamValue, ParamValueBuilder> {
  /// One Of [DayTimeValue], [String], [num]
  OneOf get oneOf;

  ParamValue._();

  factory ParamValue([void updates(ParamValueBuilder b)]) = _$ParamValue;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ParamValueBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ParamValue> get serializer => _$ParamValueSerializer();
}

class _$ParamValueSerializer implements PrimitiveSerializer<ParamValue> {
  @override
  final Iterable<Type> types = const [ParamValue, _$ParamValue];

  @override
  final String wireName = r'ParamValue';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ParamValue object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {}

  @override
  Object serialize(
    Serializers serializers,
    ParamValue object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value,
        specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  ParamValue deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ParamValueBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [
      FullType(num),
      FullType(String),
      FullType(DayTimeValue),
    ]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc,
        specifiedType: targetType) as OneOf;
    return result.build();
  }
}
