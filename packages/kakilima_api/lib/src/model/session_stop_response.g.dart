// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_stop_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionStopResponse extends SessionStopResponse {
  @override
  final SessionStopResult data;

  factory _$SessionStopResponse(
          [void Function(SessionStopResponseBuilder)? updates]) =>
      (SessionStopResponseBuilder()..update(updates))._build();

  _$SessionStopResponse._({required this.data}) : super._();
  @override
  SessionStopResponse rebuild(
          void Function(SessionStopResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionStopResponseBuilder toBuilder() =>
      SessionStopResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionStopResponse && data == other.data;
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
    return (newBuiltValueToStringHelper(r'SessionStopResponse')
          ..add('data', data))
        .toString();
  }
}

class SessionStopResponseBuilder
    implements Builder<SessionStopResponse, SessionStopResponseBuilder> {
  _$SessionStopResponse? _$v;

  SessionStopResultBuilder? _data;
  SessionStopResultBuilder get data =>
      _$this._data ??= SessionStopResultBuilder();
  set data(SessionStopResultBuilder? data) => _$this._data = data;

  SessionStopResponseBuilder() {
    SessionStopResponse._defaults(this);
  }

  SessionStopResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionStopResponse other) {
    _$v = other as _$SessionStopResponse;
  }

  @override
  void update(void Function(SessionStopResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionStopResponse build() => _build();

  _$SessionStopResponse _build() {
    _$SessionStopResponse _$result;
    try {
      _$result = _$v ??
          _$SessionStopResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SessionStopResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
