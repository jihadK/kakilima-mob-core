// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const HealthResponseStatusEnum _$healthResponseStatusEnum_ok =
    const HealthResponseStatusEnum._('ok');
const HealthResponseStatusEnum _$healthResponseStatusEnum_error =
    const HealthResponseStatusEnum._('error');
const HealthResponseStatusEnum
    _$healthResponseStatusEnum_unknownDefaultOpenApi =
    const HealthResponseStatusEnum._('unknownDefaultOpenApi');

HealthResponseStatusEnum _$healthResponseStatusEnumValueOf(String name) {
  switch (name) {
    case 'ok':
      return _$healthResponseStatusEnum_ok;
    case 'error':
      return _$healthResponseStatusEnum_error;
    case 'unknownDefaultOpenApi':
      return _$healthResponseStatusEnum_unknownDefaultOpenApi;
    default:
      return _$healthResponseStatusEnum_unknownDefaultOpenApi;
  }
}

final BuiltSet<HealthResponseStatusEnum> _$healthResponseStatusEnumValues =
    BuiltSet<HealthResponseStatusEnum>(const <HealthResponseStatusEnum>[
  _$healthResponseStatusEnum_ok,
  _$healthResponseStatusEnum_error,
  _$healthResponseStatusEnum_unknownDefaultOpenApi,
]);

const HealthResponseDbEnum _$healthResponseDbEnum_ok =
    const HealthResponseDbEnum._('ok');
const HealthResponseDbEnum _$healthResponseDbEnum_error =
    const HealthResponseDbEnum._('error');
const HealthResponseDbEnum _$healthResponseDbEnum_unknownDefaultOpenApi =
    const HealthResponseDbEnum._('unknownDefaultOpenApi');

HealthResponseDbEnum _$healthResponseDbEnumValueOf(String name) {
  switch (name) {
    case 'ok':
      return _$healthResponseDbEnum_ok;
    case 'error':
      return _$healthResponseDbEnum_error;
    case 'unknownDefaultOpenApi':
      return _$healthResponseDbEnum_unknownDefaultOpenApi;
    default:
      return _$healthResponseDbEnum_unknownDefaultOpenApi;
  }
}

final BuiltSet<HealthResponseDbEnum> _$healthResponseDbEnumValues =
    BuiltSet<HealthResponseDbEnum>(const <HealthResponseDbEnum>[
  _$healthResponseDbEnum_ok,
  _$healthResponseDbEnum_error,
  _$healthResponseDbEnum_unknownDefaultOpenApi,
]);

Serializer<HealthResponseStatusEnum> _$healthResponseStatusEnumSerializer =
    _$HealthResponseStatusEnumSerializer();
Serializer<HealthResponseDbEnum> _$healthResponseDbEnumSerializer =
    _$HealthResponseDbEnumSerializer();

class _$HealthResponseStatusEnumSerializer
    implements PrimitiveSerializer<HealthResponseStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ok': 'ok',
    'error': 'error',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ok': 'ok',
    'error': 'error',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[HealthResponseStatusEnum];
  @override
  final String wireName = 'HealthResponseStatusEnum';

  @override
  Object serialize(Serializers serializers, HealthResponseStatusEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  HealthResponseStatusEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      HealthResponseStatusEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$HealthResponseDbEnumSerializer
    implements PrimitiveSerializer<HealthResponseDbEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ok': 'ok',
    'error': 'error',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ok': 'ok',
    'error': 'error',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[HealthResponseDbEnum];
  @override
  final String wireName = 'HealthResponseDbEnum';

  @override
  Object serialize(Serializers serializers, HealthResponseDbEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  HealthResponseDbEnum deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      HealthResponseDbEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$HealthResponse extends HealthResponse {
  @override
  final HealthResponseStatusEnum status;
  @override
  final HealthResponseDbEnum db;

  factory _$HealthResponse([void Function(HealthResponseBuilder)? updates]) =>
      (HealthResponseBuilder()..update(updates))._build();

  _$HealthResponse._({required this.status, required this.db}) : super._();
  @override
  HealthResponse rebuild(void Function(HealthResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HealthResponseBuilder toBuilder() => HealthResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HealthResponse && status == other.status && db == other.db;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, db.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HealthResponse')
          ..add('status', status)
          ..add('db', db))
        .toString();
  }
}

class HealthResponseBuilder
    implements Builder<HealthResponse, HealthResponseBuilder> {
  _$HealthResponse? _$v;

  HealthResponseStatusEnum? _status;
  HealthResponseStatusEnum? get status => _$this._status;
  set status(HealthResponseStatusEnum? status) => _$this._status = status;

  HealthResponseDbEnum? _db;
  HealthResponseDbEnum? get db => _$this._db;
  set db(HealthResponseDbEnum? db) => _$this._db = db;

  HealthResponseBuilder() {
    HealthResponse._defaults(this);
  }

  HealthResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _status = $v.status;
      _db = $v.db;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HealthResponse other) {
    _$v = other as _$HealthResponse;
  }

  @override
  void update(void Function(HealthResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HealthResponse build() => _build();

  _$HealthResponse _build() {
    final _$result = _$v ??
        _$HealthResponse._(
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'HealthResponse', 'status'),
          db: BuiltValueNullFieldError.checkNotNull(
              db, r'HealthResponse', 'db'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
