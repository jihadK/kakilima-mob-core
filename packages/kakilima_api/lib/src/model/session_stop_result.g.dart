// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_stop_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SessionStopResultSellingStatusEnum
    _$sessionStopResultSellingStatusEnum_OFFLINE =
    const SessionStopResultSellingStatusEnum._('OFFLINE');
const SessionStopResultSellingStatusEnum
    _$sessionStopResultSellingStatusEnum_unknownDefaultOpenApi =
    const SessionStopResultSellingStatusEnum._('unknownDefaultOpenApi');

SessionStopResultSellingStatusEnum _$sessionStopResultSellingStatusEnumValueOf(
    String name) {
  switch (name) {
    case 'OFFLINE':
      return _$sessionStopResultSellingStatusEnum_OFFLINE;
    case 'unknownDefaultOpenApi':
      return _$sessionStopResultSellingStatusEnum_unknownDefaultOpenApi;
    default:
      return _$sessionStopResultSellingStatusEnum_unknownDefaultOpenApi;
  }
}

final BuiltSet<SessionStopResultSellingStatusEnum>
    _$sessionStopResultSellingStatusEnumValues = BuiltSet<
        SessionStopResultSellingStatusEnum>(const <SessionStopResultSellingStatusEnum>[
  _$sessionStopResultSellingStatusEnum_OFFLINE,
  _$sessionStopResultSellingStatusEnum_unknownDefaultOpenApi,
]);

Serializer<SessionStopResultSellingStatusEnum>
    _$sessionStopResultSellingStatusEnumSerializer =
    _$SessionStopResultSellingStatusEnumSerializer();

class _$SessionStopResultSellingStatusEnumSerializer
    implements PrimitiveSerializer<SessionStopResultSellingStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'OFFLINE': 'OFFLINE',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'OFFLINE': 'OFFLINE',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[SessionStopResultSellingStatusEnum];
  @override
  final String wireName = 'SessionStopResultSellingStatusEnum';

  @override
  Object serialize(
          Serializers serializers, SessionStopResultSellingStatusEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  SessionStopResultSellingStatusEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      SessionStopResultSellingStatusEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$SessionStopResult extends SessionStopResult {
  @override
  final SessionStopResultSellingStatusEnum sellingStatus;
  @override
  final String sellingStatusLabel;

  factory _$SessionStopResult(
          [void Function(SessionStopResultBuilder)? updates]) =>
      (SessionStopResultBuilder()..update(updates))._build();

  _$SessionStopResult._(
      {required this.sellingStatus, required this.sellingStatusLabel})
      : super._();
  @override
  SessionStopResult rebuild(void Function(SessionStopResultBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionStopResultBuilder toBuilder() =>
      SessionStopResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionStopResult &&
        sellingStatus == other.sellingStatus &&
        sellingStatusLabel == other.sellingStatusLabel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sellingStatus.hashCode);
    _$hash = $jc(_$hash, sellingStatusLabel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionStopResult')
          ..add('sellingStatus', sellingStatus)
          ..add('sellingStatusLabel', sellingStatusLabel))
        .toString();
  }
}

class SessionStopResultBuilder
    implements Builder<SessionStopResult, SessionStopResultBuilder> {
  _$SessionStopResult? _$v;

  SessionStopResultSellingStatusEnum? _sellingStatus;
  SessionStopResultSellingStatusEnum? get sellingStatus =>
      _$this._sellingStatus;
  set sellingStatus(SessionStopResultSellingStatusEnum? sellingStatus) =>
      _$this._sellingStatus = sellingStatus;

  String? _sellingStatusLabel;
  String? get sellingStatusLabel => _$this._sellingStatusLabel;
  set sellingStatusLabel(String? sellingStatusLabel) =>
      _$this._sellingStatusLabel = sellingStatusLabel;

  SessionStopResultBuilder() {
    SessionStopResult._defaults(this);
  }

  SessionStopResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sellingStatus = $v.sellingStatus;
      _sellingStatusLabel = $v.sellingStatusLabel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionStopResult other) {
    _$v = other as _$SessionStopResult;
  }

  @override
  void update(void Function(SessionStopResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionStopResult build() => _build();

  _$SessionStopResult _build() {
    final _$result = _$v ??
        _$SessionStopResult._(
          sellingStatus: BuiltValueNullFieldError.checkNotNull(
              sellingStatus, r'SessionStopResult', 'sellingStatus'),
          sellingStatusLabel: BuiltValueNullFieldError.checkNotNull(
              sellingStatusLabel, r'SessionStopResult', 'sellingStatusLabel'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
