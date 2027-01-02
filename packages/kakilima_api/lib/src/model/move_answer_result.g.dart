// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'move_answer_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MoveAnswerResult extends MoveAnswerResult {
  @override
  final SellingSession? session;
  @override
  final bool spotCreated;
  @override
  final SpotAutoRemoved? spotAutoRemoved;

  factory _$MoveAnswerResult(
          [void Function(MoveAnswerResultBuilder)? updates]) =>
      (MoveAnswerResultBuilder()..update(updates))._build();

  _$MoveAnswerResult._(
      {this.session, required this.spotCreated, this.spotAutoRemoved})
      : super._();
  @override
  MoveAnswerResult rebuild(void Function(MoveAnswerResultBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MoveAnswerResultBuilder toBuilder() =>
      MoveAnswerResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MoveAnswerResult &&
        session == other.session &&
        spotCreated == other.spotCreated &&
        spotAutoRemoved == other.spotAutoRemoved;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, session.hashCode);
    _$hash = $jc(_$hash, spotCreated.hashCode);
    _$hash = $jc(_$hash, spotAutoRemoved.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MoveAnswerResult')
          ..add('session', session)
          ..add('spotCreated', spotCreated)
          ..add('spotAutoRemoved', spotAutoRemoved))
        .toString();
  }
}

class MoveAnswerResultBuilder
    implements Builder<MoveAnswerResult, MoveAnswerResultBuilder> {
  _$MoveAnswerResult? _$v;

  SellingSessionBuilder? _session;
  SellingSessionBuilder get session =>
      _$this._session ??= SellingSessionBuilder();
  set session(SellingSessionBuilder? session) => _$this._session = session;

  bool? _spotCreated;
  bool? get spotCreated => _$this._spotCreated;
  set spotCreated(bool? spotCreated) => _$this._spotCreated = spotCreated;

  SpotAutoRemovedBuilder? _spotAutoRemoved;
  SpotAutoRemovedBuilder get spotAutoRemoved =>
      _$this._spotAutoRemoved ??= SpotAutoRemovedBuilder();
  set spotAutoRemoved(SpotAutoRemovedBuilder? spotAutoRemoved) =>
      _$this._spotAutoRemoved = spotAutoRemoved;

  MoveAnswerResultBuilder() {
    MoveAnswerResult._defaults(this);
  }

  MoveAnswerResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _session = $v.session?.toBuilder();
      _spotCreated = $v.spotCreated;
      _spotAutoRemoved = $v.spotAutoRemoved?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MoveAnswerResult other) {
    _$v = other as _$MoveAnswerResult;
  }

  @override
  void update(void Function(MoveAnswerResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MoveAnswerResult build() => _build();

  _$MoveAnswerResult _build() {
    _$MoveAnswerResult _$result;
    try {
      _$result = _$v ??
          _$MoveAnswerResult._(
            session: _session?.build(),
            spotCreated: BuiltValueNullFieldError.checkNotNull(
                spotCreated, r'MoveAnswerResult', 'spotCreated'),
            spotAutoRemoved: _spotAutoRemoved?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'session';
        _session?.build();

        _$failedField = 'spotAutoRemoved';
        _spotAutoRemoved?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'MoveAnswerResult', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
