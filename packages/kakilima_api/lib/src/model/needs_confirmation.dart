//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'needs_confirmation.g.dart';

/// `JUALAN_DI_SINI` (E22): sesi sudah berjalan sebagai Keliling sementara, app membuka lembar H16. `MANGKAL_DI_SINI` (E23): mode belum berubah, app membuka lembar H17.
class NeedsConfirmation extends EnumClass {
  @BuiltValueEnumConst(wireName: r'JUALAN_DI_SINI')
  static const NeedsConfirmation JUALAN_DI_SINI = _$JUALAN_DI_SINI;
  @BuiltValueEnumConst(wireName: r'MANGKAL_DI_SINI')
  static const NeedsConfirmation MANGKAL_DI_SINI = _$MANGKAL_DI_SINI;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const NeedsConfirmation unknownDefaultOpenApi =
      _$unknownDefaultOpenApi;

  static Serializer<NeedsConfirmation> get serializer =>
      _$needsConfirmationSerializer;

  const NeedsConfirmation._(String name) : super(name);

  static BuiltSet<NeedsConfirmation> get values => _$values;
  static NeedsConfirmation valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class NeedsConfirmationMixin = Object with _$NeedsConfirmationMixin;
