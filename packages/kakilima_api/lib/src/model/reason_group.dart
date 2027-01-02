//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'reason_group.g.dart';

/// `PRODUK_SEMBUNYI` (0.5.0) dipakai portal Admin untuk menyembunyikan produk (AT2-08); app tidak memanggilnya.
class ReasonGroup extends EnumClass {
  @BuiltValueEnumConst(wireName: r'VERIFIKASI_TOLAK')
  static const ReasonGroup VERIFIKASI_TOLAK = _$VERIFIKASI_TOLAK;
  @BuiltValueEnumConst(wireName: r'PEDAGANG_NONAKTIF')
  static const ReasonGroup PEDAGANG_NONAKTIF = _$PEDAGANG_NONAKTIF;
  @BuiltValueEnumConst(wireName: r'AKUN_NONAKTIF')
  static const ReasonGroup AKUN_NONAKTIF = _$AKUN_NONAKTIF;
  @BuiltValueEnumConst(wireName: r'PESANAN_TOLAK')
  static const ReasonGroup PESANAN_TOLAK = _$PESANAN_TOLAK;
  @BuiltValueEnumConst(wireName: r'PRODUK_SEMBUNYI')
  static const ReasonGroup PRODUK_SEMBUNYI = _$PRODUK_SEMBUNYI;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const ReasonGroup unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<ReasonGroup> get serializer => _$reasonGroupSerializer;

  const ReasonGroup._(String name) : super(name);

  static BuiltSet<ReasonGroup> get values => _$values;
  static ReasonGroup valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class ReasonGroupMixin = Object with _$ReasonGroupMixin;
