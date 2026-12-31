//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'registration_channel.g.dart';

class RegistrationChannel extends EnumClass {
  @BuiltValueEnumConst(wireName: r'ADMIN')
  static const RegistrationChannel ADMIN = _$ADMIN;
  @BuiltValueEnumConst(wireName: r'MANDIRI')
  static const RegistrationChannel MANDIRI = _$MANDIRI;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const RegistrationChannel unknownDefaultOpenApi =
      _$unknownDefaultOpenApi;

  static Serializer<RegistrationChannel> get serializer =>
      _$registrationChannelSerializer;

  const RegistrationChannel._(String name) : super(name);

  static BuiltSet<RegistrationChannel> get values => _$values;
  static RegistrationChannel valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class RegistrationChannelMixin = Object
    with _$RegistrationChannelMixin;
