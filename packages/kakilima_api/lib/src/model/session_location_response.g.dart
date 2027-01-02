// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_location_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionLocationResponse extends SessionLocationResponse {
  @override
  final SessionLocationResult data;

  factory _$SessionLocationResponse(
          [void Function(SessionLocationResponseBuilder)? updates]) =>
      (SessionLocationResponseBuilder()..update(updates))._build();

  _$SessionLocationResponse._({required this.data}) : super._();
  @override
  SessionLocationResponse rebuild(
          void Function(SessionLocationResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionLocationResponseBuilder toBuilder() =>
      SessionLocationResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionLocationResponse && data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionLocationResponse')
          ..add('data', data))
        .toString();
  }
}

class SessionLocationResponseBuilder
    implements
        Builder<SessionLocationResponse, SessionLocationResponseBuilder> {
  _$SessionLocationResponse? _$v;

  SessionLocationResultBuilder? _data;
  SessionLocationResultBuilder get data =>
      _$this._data ??= SessionLocationResultBuilder();
  set data(SessionLocationResultBuilder? data) => _$this._data = data;

  SessionLocationResponseBuilder() {
    SessionLocationResponse._defaults(this);
  }

  SessionLocationResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionLocationResponse other) {
    _$v = other as _$SessionLocationResponse;
  }

  @override
  void update(void Function(SessionLocationResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionLocationResponse build() => _build();

  _$SessionLocationResponse _build() {
    _$SessionLocationResponse _$result;
    try {
      _$result = _$v ??
          _$SessionLocationResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SessionLocationResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
