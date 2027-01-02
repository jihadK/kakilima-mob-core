// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_mode_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionModeResponse extends SessionModeResponse {
  @override
  final SessionModeResult data;

  factory _$SessionModeResponse(
          [void Function(SessionModeResponseBuilder)? updates]) =>
      (SessionModeResponseBuilder()..update(updates))._build();

  _$SessionModeResponse._({required this.data}) : super._();
  @override
  SessionModeResponse rebuild(
          void Function(SessionModeResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionModeResponseBuilder toBuilder() =>
      SessionModeResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionModeResponse && data == other.data;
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
    return (newBuiltValueToStringHelper(r'SessionModeResponse')
          ..add('data', data))
        .toString();
  }
}

class SessionModeResponseBuilder
    implements Builder<SessionModeResponse, SessionModeResponseBuilder> {
  _$SessionModeResponse? _$v;

  SessionModeResultBuilder? _data;
  SessionModeResultBuilder get data =>
      _$this._data ??= SessionModeResultBuilder();
  set data(SessionModeResultBuilder? data) => _$this._data = data;

  SessionModeResponseBuilder() {
    SessionModeResponse._defaults(this);
  }

  SessionModeResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionModeResponse other) {
    _$v = other as _$SessionModeResponse;
  }

  @override
  void update(void Function(SessionModeResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionModeResponse build() => _build();

  _$SessionModeResponse _build() {
    _$SessionModeResponse _$result;
    try {
      _$result = _$v ??
          _$SessionModeResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SessionModeResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
