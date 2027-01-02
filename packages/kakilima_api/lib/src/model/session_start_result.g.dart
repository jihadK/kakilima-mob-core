// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_start_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionStartResult extends SessionStartResult {
  @override
  final SellingSession session;
  @override
  final NeedsConfirmation? needsConfirmation;
  @override
  final SpotSuggestion? suggestion;
  @override
  final bool alreadyRunning;

  factory _$SessionStartResult(
          [void Function(SessionStartResultBuilder)? updates]) =>
      (SessionStartResultBuilder()..update(updates))._build();

  _$SessionStartResult._(
      {required this.session,
      this.needsConfirmation,
      this.suggestion,
      required this.alreadyRunning})
      : super._();
  @override
  SessionStartResult rebuild(
          void Function(SessionStartResultBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionStartResultBuilder toBuilder() =>
      SessionStartResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionStartResult &&
        session == other.session &&
        needsConfirmation == other.needsConfirmation &&
        suggestion == other.suggestion &&
        alreadyRunning == other.alreadyRunning;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, session.hashCode);
    _$hash = $jc(_$hash, needsConfirmation.hashCode);
    _$hash = $jc(_$hash, suggestion.hashCode);
    _$hash = $jc(_$hash, alreadyRunning.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionStartResult')
          ..add('session', session)
          ..add('needsConfirmation', needsConfirmation)
          ..add('suggestion', suggestion)
          ..add('alreadyRunning', alreadyRunning))
        .toString();
  }
}

class SessionStartResultBuilder
    implements Builder<SessionStartResult, SessionStartResultBuilder> {
  _$SessionStartResult? _$v;

  SellingSessionBuilder? _session;
  SellingSessionBuilder get session =>
      _$this._session ??= SellingSessionBuilder();
  set session(SellingSessionBuilder? session) => _$this._session = session;

  NeedsConfirmation? _needsConfirmation;
  NeedsConfirmation? get needsConfirmation => _$this._needsConfirmation;
  set needsConfirmation(NeedsConfirmation? needsConfirmation) =>
      _$this._needsConfirmation = needsConfirmation;

  SpotSuggestionBuilder? _suggestion;
  SpotSuggestionBuilder get suggestion =>
      _$this._suggestion ??= SpotSuggestionBuilder();
  set suggestion(SpotSuggestionBuilder? suggestion) =>
      _$this._suggestion = suggestion;

  bool? _alreadyRunning;
  bool? get alreadyRunning => _$this._alreadyRunning;
  set alreadyRunning(bool? alreadyRunning) =>
      _$this._alreadyRunning = alreadyRunning;

  SessionStartResultBuilder() {
    SessionStartResult._defaults(this);
  }

  SessionStartResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _session = $v.session.toBuilder();
      _needsConfirmation = $v.needsConfirmation;
      _suggestion = $v.suggestion?.toBuilder();
      _alreadyRunning = $v.alreadyRunning;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionStartResult other) {
    _$v = other as _$SessionStartResult;
  }

  @override
  void update(void Function(SessionStartResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionStartResult build() => _build();

  _$SessionStartResult _build() {
    _$SessionStartResult _$result;
    try {
      _$result = _$v ??
          _$SessionStartResult._(
            session: session.build(),
            needsConfirmation: needsConfirmation,
            suggestion: _suggestion?.build(),
            alreadyRunning: BuiltValueNullFieldError.checkNotNull(
                alreadyRunning, r'SessionStartResult', 'alreadyRunning'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'session';
        session.build();

        _$failedField = 'suggestion';
        _suggestion?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SessionStartResult', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
