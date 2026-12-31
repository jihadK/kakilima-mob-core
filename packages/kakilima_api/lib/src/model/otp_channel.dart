//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'otp_channel.g.dart';

/// `LOG` hanya di lingkungan dev (kode ditulis ke log khusus dev, tidak pernah di produksi).
class OtpChannel extends EnumClass {
  @BuiltValueEnumConst(wireName: r'WHATSAPP')
  static const OtpChannel WHATSAPP = _$WHATSAPP;
  @BuiltValueEnumConst(wireName: r'SMS')
  static const OtpChannel SMS = _$SMS;
  @BuiltValueEnumConst(wireName: r'LOG')
  static const OtpChannel LOG = _$LOG;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const OtpChannel unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<OtpChannel> get serializer => _$otpChannelSerializer;

  const OtpChannel._(String name) : super(name);

  static BuiltSet<OtpChannel> get values => _$values;
  static OtpChannel valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class OtpChannelMixin = Object with _$OtpChannelMixin;
