// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hidden_reason.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const HiddenReason _$LOKASI_LAMA = const HiddenReason._('LOKASI_LAMA');
const HiddenReason _$BELUM_JAWAB_PINDAH =
    const HiddenReason._('BELUM_JAWAB_PINDAH');
const HiddenReason _$unknownDefaultOpenApi =
    const HiddenReason._('unknownDefaultOpenApi');

HiddenReason _$valueOf(String name) {
  switch (name) {
    case 'LOKASI_LAMA':
      return _$LOKASI_LAMA;
    case 'BELUM_JAWAB_PINDAH':
      return _$BELUM_JAWAB_PINDAH;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<HiddenReason> _$values =
    BuiltSet<HiddenReason>(const <HiddenReason>[
  _$LOKASI_LAMA,
  _$BELUM_JAWAB_PINDAH,
  _$unknownDefaultOpenApi,
]);

class _$HiddenReasonMeta {
  const _$HiddenReasonMeta();
  HiddenReason get LOKASI_LAMA => _$LOKASI_LAMA;
  HiddenReason get BELUM_JAWAB_PINDAH => _$BELUM_JAWAB_PINDAH;
  HiddenReason get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  HiddenReason valueOf(String name) => _$valueOf(name);
  BuiltSet<HiddenReason> get values => _$values;
}

abstract class _$HiddenReasonMixin {
  // ignore: non_constant_identifier_names
  _$HiddenReasonMeta get HiddenReason => const _$HiddenReasonMeta();
}

Serializer<HiddenReason> _$hiddenReasonSerializer = _$HiddenReasonSerializer();

class _$HiddenReasonSerializer implements PrimitiveSerializer<HiddenReason> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'LOKASI_LAMA': 'LOKASI_LAMA',
    'BELUM_JAWAB_PINDAH': 'BELUM_JAWAB_PINDAH',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'LOKASI_LAMA': 'LOKASI_LAMA',
    'BELUM_JAWAB_PINDAH': 'BELUM_JAWAB_PINDAH',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[HiddenReason];
  @override
  final String wireName = 'HiddenReason';

  @override
  Object serialize(Serializers serializers, HiddenReason object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  HiddenReason deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      HiddenReason.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
