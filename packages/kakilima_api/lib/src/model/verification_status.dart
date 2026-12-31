//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'verification_status.g.dart';

/// STATUS_FLOW §4. Label di `verification_label`.
class VerificationStatus extends EnumClass {
  @BuiltValueEnumConst(wireName: r'MENUNGGU_VERIFIKASI')
  static const VerificationStatus MENUNGGU_VERIFIKASI = _$MENUNGGU_VERIFIKASI;
  @BuiltValueEnumConst(wireName: r'TERVERIFIKASI')
  static const VerificationStatus TERVERIFIKASI = _$TERVERIFIKASI;
  @BuiltValueEnumConst(wireName: r'DITOLAK')
  static const VerificationStatus DITOLAK = _$DITOLAK;
  @BuiltValueEnumConst(wireName: r'NONAKTIF')
  static const VerificationStatus NONAKTIF = _$NONAKTIF;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const VerificationStatus unknownDefaultOpenApi =
      _$unknownDefaultOpenApi;

  static Serializer<VerificationStatus> get serializer =>
      _$verificationStatusSerializer;

  const VerificationStatus._(String name) : super(name);

  static BuiltSet<VerificationStatus> get values => _$values;
  static VerificationStatus valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class VerificationStatusMixin = Object with _$VerificationStatusMixin;
