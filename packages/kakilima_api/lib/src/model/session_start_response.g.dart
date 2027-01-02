// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_start_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionStartResponse extends SessionStartResponse {
  @override
  final SessionStartResult data;

  factory _$SessionStartResponse(
          [void Function(SessionStartResponseBuilder)? updates]) =>
      (SessionStartResponseBuilder()..update(updates))._build();

  _$SessionStartResponse._({required this.data}) : super._();
  @override
  SessionStartResponse rebuild(
          void Function(SessionStartResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionStartResponseBuilder toBuilder() =>
      SessionStartResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionStartResponse && data == other.data;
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
    return (newBuiltValueToStringHelper(r'SessionStartResponse')
          ..add('data', data))
        .toString();
  }
}

class SessionStartResponseBuilder
    implements Builder<SessionStartResponse, SessionStartResponseBuilder> {
  _$SessionStartResponse? _$v;

  SessionStartResultBuilder? _data;
  SessionStartResultBuilder get data =>
      _$this._data ??= SessionStartResultBuilder();
  set data(SessionStartResultBuilder? data) => _$this._data = data;

  SessionStartResponseBuilder() {
    SessionStartResponse._defaults(this);
  }

  SessionStartResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionStartResponse other) {
    _$v = other as _$SessionStartResponse;
  }

  @override
  void update(void Function(SessionStartResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionStartResponse build() => _build();

  _$SessionStartResponse _build() {
    _$SessionStartResponse _$result;
    try {
      _$result = _$v ??
          _$SessionStartResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SessionStartResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
