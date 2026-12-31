//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'presence.g.dart';

/// Nilai turunan untuk tampilan, **bukan status** (STATUS_FLOW tidak berubah, AT3-02). `LIVE` = sedang berjualan dengan posisi segar; `USUAL` = \"Biasanya di sini\" (tempat mangkal tersimpan).
class Presence extends EnumClass {
  @BuiltValueEnumConst(wireName: r'LIVE')
  static const Presence LIVE = _$LIVE;
  @BuiltValueEnumConst(wireName: r'USUAL')
  static const Presence USUAL = _$USUAL;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const Presence unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<Presence> get serializer => _$presenceSerializer;

  const Presence._(String name) : super(name);

  static BuiltSet<Presence> get values => _$values;
  static Presence valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class PresenceMixin = Object with _$PresenceMixin;
