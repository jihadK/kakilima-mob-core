// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verification_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const VerificationStatus _$MENUNGGU_VERIFIKASI =
    const VerificationStatus._('MENUNGGU_VERIFIKASI');
const VerificationStatus _$TERVERIFIKASI =
    const VerificationStatus._('TERVERIFIKASI');
const VerificationStatus _$DITOLAK = const VerificationStatus._('DITOLAK');
const VerificationStatus _$NONAKTIF = const VerificationStatus._('NONAKTIF');
const VerificationStatus _$unknownDefaultOpenApi =
    const VerificationStatus._('unknownDefaultOpenApi');

VerificationStatus _$valueOf(String name) {
  switch (name) {
    case 'MENUNGGU_VERIFIKASI':
      return _$MENUNGGU_VERIFIKASI;
    case 'TERVERIFIKASI':
      return _$TERVERIFIKASI;
    case 'DITOLAK':
      return _$DITOLAK;
    case 'NONAKTIF':
      return _$NONAKTIF;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<VerificationStatus> _$values =
    BuiltSet<VerificationStatus>(const <VerificationStatus>[
  _$MENUNGGU_VERIFIKASI,
  _$TERVERIFIKASI,
  _$DITOLAK,
  _$NONAKTIF,
  _$unknownDefaultOpenApi,
]);

class _$VerificationStatusMeta {
  const _$VerificationStatusMeta();
  VerificationStatus get MENUNGGU_VERIFIKASI => _$MENUNGGU_VERIFIKASI;
  VerificationStatus get TERVERIFIKASI => _$TERVERIFIKASI;
  VerificationStatus get DITOLAK => _$DITOLAK;
  VerificationStatus get NONAKTIF => _$NONAKTIF;
  VerificationStatus get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  VerificationStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<VerificationStatus> get values => _$values;
}

abstract class _$VerificationStatusMixin {
  // ignore: non_constant_identifier_names
  _$VerificationStatusMeta get VerificationStatus =>
      const _$VerificationStatusMeta();
}

Serializer<VerificationStatus> _$verificationStatusSerializer =
    _$VerificationStatusSerializer();

class _$VerificationStatusSerializer
    implements PrimitiveSerializer<VerificationStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'MENUNGGU_VERIFIKASI': 'MENUNGGU_VERIFIKASI',
    'TERVERIFIKASI': 'TERVERIFIKASI',
    'DITOLAK': 'DITOLAK',
    'NONAKTIF': 'NONAKTIF',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'MENUNGGU_VERIFIKASI': 'MENUNGGU_VERIFIKASI',
    'TERVERIFIKASI': 'TERVERIFIKASI',
    'DITOLAK': 'DITOLAK',
    'NONAKTIF': 'NONAKTIF',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[VerificationStatus];
  @override
  final String wireName = 'VerificationStatus';

  @override
  Object serialize(Serializers serializers, VerificationStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  VerificationStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      VerificationStatus.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
