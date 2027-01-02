// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'needs_confirmation.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const NeedsConfirmation _$JUALAN_DI_SINI =
    const NeedsConfirmation._('JUALAN_DI_SINI');
const NeedsConfirmation _$MANGKAL_DI_SINI =
    const NeedsConfirmation._('MANGKAL_DI_SINI');
const NeedsConfirmation _$unknownDefaultOpenApi =
    const NeedsConfirmation._('unknownDefaultOpenApi');

NeedsConfirmation _$valueOf(String name) {
  switch (name) {
    case 'JUALAN_DI_SINI':
      return _$JUALAN_DI_SINI;
    case 'MANGKAL_DI_SINI':
      return _$MANGKAL_DI_SINI;
    case 'unknownDefaultOpenApi':
      return _$unknownDefaultOpenApi;
    default:
      return _$unknownDefaultOpenApi;
  }
}

final BuiltSet<NeedsConfirmation> _$values =
    BuiltSet<NeedsConfirmation>(const <NeedsConfirmation>[
  _$JUALAN_DI_SINI,
  _$MANGKAL_DI_SINI,
  _$unknownDefaultOpenApi,
]);

class _$NeedsConfirmationMeta {
  const _$NeedsConfirmationMeta();
  NeedsConfirmation get JUALAN_DI_SINI => _$JUALAN_DI_SINI;
  NeedsConfirmation get MANGKAL_DI_SINI => _$MANGKAL_DI_SINI;
  NeedsConfirmation get unknownDefaultOpenApi => _$unknownDefaultOpenApi;
  NeedsConfirmation valueOf(String name) => _$valueOf(name);
  BuiltSet<NeedsConfirmation> get values => _$values;
}

abstract class _$NeedsConfirmationMixin {
  // ignore: non_constant_identifier_names
  _$NeedsConfirmationMeta get NeedsConfirmation =>
      const _$NeedsConfirmationMeta();
}

Serializer<NeedsConfirmation> _$needsConfirmationSerializer =
    _$NeedsConfirmationSerializer();

class _$NeedsConfirmationSerializer
    implements PrimitiveSerializer<NeedsConfirmation> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'JUALAN_DI_SINI': 'JUALAN_DI_SINI',
    'MANGKAL_DI_SINI': 'MANGKAL_DI_SINI',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'JUALAN_DI_SINI': 'JUALAN_DI_SINI',
    'MANGKAL_DI_SINI': 'MANGKAL_DI_SINI',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[NeedsConfirmation];
  @override
  final String wireName = 'NeedsConfirmation';

  @override
  Object serialize(Serializers serializers, NeedsConfirmation object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  NeedsConfirmation deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      NeedsConfirmation.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
