// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reason_group.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ReasonGroup _$VERIFIKASI_TOLAK = const ReasonGroup._('VERIFIKASI_TOLAK');
const ReasonGroup _$PEDAGANG_NONAKTIF =
    const ReasonGroup._('PEDAGANG_NONAKTIF');
const ReasonGroup _$AKUN_NONAKTIF = const ReasonGroup._('AKUN_NONAKTIF');
const ReasonGroup _$PESANAN_TOLAK = const ReasonGroup._('PESANAN_TOLAK');
const ReasonGroup _$PRODUK_SEMBUNYI = const ReasonGroup._('PRODUK_SEMBUNYI');
const ReasonGroup _$unknownDefaultOpenApi =
    const ReasonGroup._('unknownDefaultOpenApi');

ReasonGroup _$valueOf(String name) {
  switch (name) {
    case 'VERIFIKASI_TOLAK':
      return _$VERIFIKASI_TOLAK;
    case 'PEDAGANG_NONAKTIF':
      return _$PEDAGANG_NONAKTIF;
    case 'AKUN_NONAKTIF':
      return _$AKUN_NONAKTIF;
    case 'PESANAN_TOLAK':
      return _$PESANAN_TOLAK;
    case 'PRODUK_SEMBUNYI':
      return _$PRODUK_SEMBUNYI;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<ReasonGroup> _$values =
    BuiltSet<ReasonGroup>(const <ReasonGroup>[
  _$VERIFIKASI_TOLAK,
  _$PEDAGANG_NONAKTIF,
  _$AKUN_NONAKTIF,
  _$PESANAN_TOLAK,
  _$PRODUK_SEMBUNYI,
  _$unknownDefaultOpenApi,
]);

class _$ReasonGroupMeta {
  const _$ReasonGroupMeta();
  ReasonGroup get VERIFIKASI_TOLAK => _$VERIFIKASI_TOLAK;
  ReasonGroup get PEDAGANG_NONAKTIF => _$PEDAGANG_NONAKTIF;
  ReasonGroup get AKUN_NONAKTIF => _$AKUN_NONAKTIF;
  ReasonGroup get PESANAN_TOLAK => _$PESANAN_TOLAK;
  ReasonGroup get PRODUK_SEMBUNYI => _$PRODUK_SEMBUNYI;
  ReasonGroup get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  ReasonGroup valueOf(String name) => _$valueOf(name);
  BuiltSet<ReasonGroup> get values => _$values;
}

abstract class _$ReasonGroupMixin {
  // ignore: non_constant_identifier_names
  _$ReasonGroupMeta get ReasonGroup => const _$ReasonGroupMeta();
}

Serializer<ReasonGroup> _$reasonGroupSerializer = _$ReasonGroupSerializer();

class _$ReasonGroupSerializer implements PrimitiveSerializer<ReasonGroup> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'VERIFIKASI_TOLAK': 'VERIFIKASI_TOLAK',
    'PEDAGANG_NONAKTIF': 'PEDAGANG_NONAKTIF',
    'AKUN_NONAKTIF': 'AKUN_NONAKTIF',
    'PESANAN_TOLAK': 'PESANAN_TOLAK',
    'PRODUK_SEMBUNYI': 'PRODUK_SEMBUNYI',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'VERIFIKASI_TOLAK': 'VERIFIKASI_TOLAK',
    'PEDAGANG_NONAKTIF': 'PEDAGANG_NONAKTIF',
    'AKUN_NONAKTIF': 'AKUN_NONAKTIF',
    'PESANAN_TOLAK': 'PESANAN_TOLAK',
    'PRODUK_SEMBUNYI': 'PRODUK_SEMBUNYI',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[ReasonGroup];
  @override
  final String wireName = 'ReasonGroup';

  @override
  Object serialize(Serializers serializers, ReasonGroup object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  ReasonGroup deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      ReasonGroup.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
