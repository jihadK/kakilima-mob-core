// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_mode_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionModeResult extends SessionModeResult {
  @override
  final SellingSession session;
  @override
  final NeedsConfirmation? needsConfirmation;
  @override
  final SpotSuggestion? suggestion;
  @override
  final bool spotCreated;
  @override
  final bool spotReused;
  @override
  final SpotAutoRemoved? spotAutoRemoved;

  factory _$SessionModeResult(
          [void Function(SessionModeResultBuilder)? updates]) =>
      (SessionModeResultBuilder()..update(updates))._build();

  _$SessionModeResult._(
      {required this.session,
      this.needsConfirmation,
      this.suggestion,
      required this.spotCreated,
      required this.spotReused,
      this.spotAutoRemoved})
      : super._();
  @override
  SessionModeResult rebuild(void Function(SessionModeResultBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionModeResultBuilder toBuilder() =>
      SessionModeResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionModeResult &&
        session == other.session &&
        needsConfirmation == other.needsConfirmation &&
        suggestion == other.suggestion &&
        spotCreated == other.spotCreated &&
        spotReused == other.spotReused &&
        spotAutoRemoved == other.spotAutoRemoved;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, session.hashCode);
    _$hash = $jc(_$hash, needsConfirmation.hashCode);
    _$hash = $jc(_$hash, suggestion.hashCode);
    _$hash = $jc(_$hash, spotCreated.hashCode);
    _$hash = $jc(_$hash, spotReused.hashCode);
    _$hash = $jc(_$hash, spotAutoRemoved.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionModeResult')
          ..add('session', session)
          ..add('needsConfirmation', needsConfirmation)
          ..add('suggestion', suggestion)
          ..add('spotCreated', spotCreated)
          ..add('spotReused', spotReused)
          ..add('spotAutoRemoved', spotAutoRemoved))
        .toString();
  }
}

class SessionModeResultBuilder
    implements Builder<SessionModeResult, SessionModeResultBuilder> {
  _$SessionModeResult? _$v;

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

  bool? _spotCreated;
  bool? get spotCreated => _$this._spotCreated;
  set spotCreated(bool? spotCreated) => _$this._spotCreated = spotCreated;

  bool? _spotReused;
  bool? get spotReused => _$this._spotReused;
  set spotReused(bool? spotReused) => _$this._spotReused = spotReused;

  SpotAutoRemovedBuilder? _spotAutoRemoved;
  SpotAutoRemovedBuilder get spotAutoRemoved =>
      _$this._spotAutoRemoved ??= SpotAutoRemovedBuilder();
  set spotAutoRemoved(SpotAutoRemovedBuilder? spotAutoRemoved) =>
      _$this._spotAutoRemoved = spotAutoRemoved;

  SessionModeResultBuilder() {
    SessionModeResult._defaults(this);
  }

  SessionModeResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _session = $v.session.toBuilder();
      _needsConfirmation = $v.needsConfirmation;
      _suggestion = $v.suggestion?.toBuilder();
      _spotCreated = $v.spotCreated;
      _spotReused = $v.spotReused;
      _spotAutoRemoved = $v.spotAutoRemoved?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionModeResult other) {
    _$v = other as _$SessionModeResult;
  }

  @override
  void update(void Function(SessionModeResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionModeResult build() => _build();

  _$SessionModeResult _build() {
    _$SessionModeResult _$result;
    try {
      _$result = _$v ??
          _$SessionModeResult._(
            session: session.build(),
            needsConfirmation: needsConfirmation,
            suggestion: _suggestion?.build(),
            spotCreated: BuiltValueNullFieldError.checkNotNull(
                spotCreated, r'SessionModeResult', 'spotCreated'),
            spotReused: BuiltValueNullFieldError.checkNotNull(
                spotReused, r'SessionModeResult', 'spotReused'),
            spotAutoRemoved: _spotAutoRemoved?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'session';
        session.build();

        _$failedField = 'suggestion';
        _suggestion?.build();

        _$failedField = 'spotAutoRemoved';
        _spotAutoRemoved?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SessionModeResult', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
