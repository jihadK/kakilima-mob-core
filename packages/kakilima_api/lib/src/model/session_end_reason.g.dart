// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_end_reason.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SessionEndReason _$PEDAGANG = const SessionEndReason._('PEDAGANG');
const SessionEndReason _$PINDAH_TEMPAT_BERHENTI =
    const SessionEndReason._('PINDAH_TEMPAT_BERHENTI');
const SessionEndReason _$AUTO_TANPA_LOKASI =
    const SessionEndReason._('AUTO_TANPA_LOKASI');
const SessionEndReason _$AUTO_JADWAL_SELESAI =
    const SessionEndReason._('AUTO_JADWAL_SELESAI');
const SessionEndReason _$AUTO_MANGKAL_MAKS =
    const SessionEndReason._('AUTO_MANGKAL_MAKS');
const SessionEndReason _$ADMIN_NONAKTIF =
    const SessionEndReason._('ADMIN_NONAKTIF');
const SessionEndReason _$AKUN_NONAKTIF =
    const SessionEndReason._('AKUN_NONAKTIF');
const SessionEndReason _$ADMIN_HENTIKAN =
    const SessionEndReason._('ADMIN_HENTIKAN');
const SessionEndReason _$unknownDefaultOpenApi =
    const SessionEndReason._('unknownDefaultOpenApi');

SessionEndReason _$valueOf(String name) {
  switch (name) {
    case 'PEDAGANG':
      return _$PEDAGANG;
    case 'PINDAH_TEMPAT_BERHENTI':
      return _$PINDAH_TEMPAT_BERHENTI;
    case 'AUTO_TANPA_LOKASI':
      return _$AUTO_TANPA_LOKASI;
    case 'AUTO_JADWAL_SELESAI':
      return _$AUTO_JADWAL_SELESAI;
    case 'AUTO_MANGKAL_MAKS':
      return _$AUTO_MANGKAL_MAKS;
    case 'ADMIN_NONAKTIF':
      return _$ADMIN_NONAKTIF;
    case 'AKUN_NONAKTIF':
      return _$AKUN_NONAKTIF;
    case 'ADMIN_HENTIKAN':
      return _$ADMIN_HENTIKAN;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<SessionEndReason> _$values =
    BuiltSet<SessionEndReason>(const <SessionEndReason>[
  _$PEDAGANG,
  _$PINDAH_TEMPAT_BERHENTI,
  _$AUTO_TANPA_LOKASI,
  _$AUTO_JADWAL_SELESAI,
  _$AUTO_MANGKAL_MAKS,
  _$ADMIN_NONAKTIF,
  _$AKUN_NONAKTIF,
  _$ADMIN_HENTIKAN,
  _$unknownDefaultOpenApi,
]);

class _$SessionEndReasonMeta {
  const _$SessionEndReasonMeta();
  SessionEndReason get PEDAGANG => _$PEDAGANG;
  SessionEndReason get PINDAH_TEMPAT_BERHENTI => _$PINDAH_TEMPAT_BERHENTI;
  SessionEndReason get AUTO_TANPA_LOKASI => _$AUTO_TANPA_LOKASI;
  SessionEndReason get AUTO_JADWAL_SELESAI => _$AUTO_JADWAL_SELESAI;
  SessionEndReason get AUTO_MANGKAL_MAKS => _$AUTO_MANGKAL_MAKS;
  SessionEndReason get ADMIN_NONAKTIF => _$ADMIN_NONAKTIF;
  SessionEndReason get AKUN_NONAKTIF => _$AKUN_NONAKTIF;
  SessionEndReason get ADMIN_HENTIKAN => _$ADMIN_HENTIKAN;
  SessionEndReason get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  SessionEndReason valueOf(String name) => _$valueOf(name);
  BuiltSet<SessionEndReason> get values => _$values;
}

abstract class _$SessionEndReasonMixin {
  // ignore: non_constant_identifier_names
  _$SessionEndReasonMeta get SessionEndReason => const _$SessionEndReasonMeta();
}

Serializer<SessionEndReason> _$sessionEndReasonSerializer =
    _$SessionEndReasonSerializer();

class _$SessionEndReasonSerializer
    implements PrimitiveSerializer<SessionEndReason> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'PEDAGANG': 'PEDAGANG',
    'PINDAH_TEMPAT_BERHENTI': 'PINDAH_TEMPAT_BERHENTI',
    'AUTO_TANPA_LOKASI': 'AUTO_TANPA_LOKASI',
    'AUTO_JADWAL_SELESAI': 'AUTO_JADWAL_SELESAI',
    'AUTO_MANGKAL_MAKS': 'AUTO_MANGKAL_MAKS',
    'ADMIN_NONAKTIF': 'ADMIN_NONAKTIF',
    'AKUN_NONAKTIF': 'AKUN_NONAKTIF',
    'ADMIN_HENTIKAN': 'ADMIN_HENTIKAN',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'PEDAGANG': 'PEDAGANG',
    'PINDAH_TEMPAT_BERHENTI': 'PINDAH_TEMPAT_BERHENTI',
    'AUTO_TANPA_LOKASI': 'AUTO_TANPA_LOKASI',
    'AUTO_JADWAL_SELESAI': 'AUTO_JADWAL_SELESAI',
    'AUTO_MANGKAL_MAKS': 'AUTO_MANGKAL_MAKS',
    'ADMIN_NONAKTIF': 'ADMIN_NONAKTIF',
    'AKUN_NONAKTIF': 'AKUN_NONAKTIF',
    'ADMIN_HENTIKAN': 'ADMIN_HENTIKAN',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[SessionEndReason];
  @override
  final String wireName = 'SessionEndReason';

  @override
  Object serialize(Serializers serializers, SessionEndReason object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  SessionEndReason deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      SessionEndReason.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
