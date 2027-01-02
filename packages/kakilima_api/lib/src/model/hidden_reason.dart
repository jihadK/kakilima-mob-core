//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'hidden_reason.g.dart';

/// Kenapa pin sedang tidak terlihat pembeli (AT2-50/51, KPT-144). `LOKASI_LAMA` = Keliling tanpa posisi > `lokasi.sembunyi_menit`; `BELUM_JAWAB_PINDAH` = Mangkal keluar radius dan belum dijawab > `lokasi.pindah_sembunyi_menit`. Bukan status.
class HiddenReason extends EnumClass {
  @BuiltValueEnumConst(wireName: r'LOKASI_LAMA')
  static const HiddenReason LOKASI_LAMA = _$LOKASI_LAMA;
  @BuiltValueEnumConst(wireName: r'BELUM_JAWAB_PINDAH')
  static const HiddenReason BELUM_JAWAB_PINDAH = _$BELUM_JAWAB_PINDAH;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const HiddenReason unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<HiddenReason> get serializer => _$hiddenReasonSerializer;

  const HiddenReason._(String name) : super(name);

  static BuiltSet<HiddenReason> get values => _$values;
  static HiddenReason valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class HiddenReasonMixin = Object with _$HiddenReasonMixin;
