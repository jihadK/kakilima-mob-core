// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_data.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionData extends SessionData {
  @override
  final SellingSession session;

  factory _$SessionData([void Function(SessionDataBuilder)? updates]) =>
      (SessionDataBuilder()..update(updates))._build();

  _$SessionData._({required this.session}) : super._();
  @override
  SessionData rebuild(void Function(SessionDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionDataBuilder toBuilder() => SessionDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionData && session == other.session;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, session.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionData')
          ..add('session', session))
        .toString();
  }
}

class SessionDataBuilder implements Builder<SessionData, SessionDataBuilder> {
  _$SessionData? _$v;

  SellingSessionBuilder? _session;
  SellingSessionBuilder get session =>
      _$this._session ??= SellingSessionBuilder();
  set session(SellingSessionBuilder? session) => _$this._session = session;

  SessionDataBuilder() {
    SessionData._defaults(this);
  }

  SessionDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _session = $v.session.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionData other) {
    _$v = other as _$SessionData;
  }

  @override
  void update(void Function(SessionDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionData build() => _build();

  _$SessionData _build() {
    _$SessionData _$result;
    try {
      _$result = _$v ??
          _$SessionData._(
            session: session.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'session';
        session.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SessionData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
