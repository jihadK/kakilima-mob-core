//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'session_end_reason.g.dart';

/// Alasan sesi berakhir (PLAN-02 §4.1); atribut sesi, bukan status.
class SessionEndReason extends EnumClass {
  @BuiltValueEnumConst(wireName: r'PEDAGANG')
  static const SessionEndReason PEDAGANG = _$PEDAGANG;
  @BuiltValueEnumConst(wireName: r'PINDAH_TEMPAT_BERHENTI')
  static const SessionEndReason PINDAH_TEMPAT_BERHENTI =
      _$PINDAH_TEMPAT_BERHENTI;
  @BuiltValueEnumConst(wireName: r'AUTO_TANPA_LOKASI')
  static const SessionEndReason AUTO_TANPA_LOKASI = _$AUTO_TANPA_LOKASI;
  @BuiltValueEnumConst(wireName: r'AUTO_JADWAL_SELESAI')
  static const SessionEndReason AUTO_JADWAL_SELESAI = _$AUTO_JADWAL_SELESAI;
  @BuiltValueEnumConst(wireName: r'AUTO_MANGKAL_MAKS')
  static const SessionEndReason AUTO_MANGKAL_MAKS = _$AUTO_MANGKAL_MAKS;
  @BuiltValueEnumConst(wireName: r'ADMIN_NONAKTIF')
  static const SessionEndReason ADMIN_NONAKTIF = _$ADMIN_NONAKTIF;
  @BuiltValueEnumConst(wireName: r'AKUN_NONAKTIF')
  static const SessionEndReason AKUN_NONAKTIF = _$AKUN_NONAKTIF;
  @BuiltValueEnumConst(wireName: r'ADMIN_HENTIKAN')
  static const SessionEndReason ADMIN_HENTIKAN = _$ADMIN_HENTIKAN;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const SessionEndReason unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<SessionEndReason> get serializer =>
      _$sessionEndReasonSerializer;

  const SessionEndReason._(String name) : super(name);

  static BuiltSet<SessionEndReason> get values => _$values;
  static SessionEndReason valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class SessionEndReasonMixin = Object with _$SessionEndReasonMixin;
