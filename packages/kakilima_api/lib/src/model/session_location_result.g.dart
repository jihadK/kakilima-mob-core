// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_location_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionLocationResult extends SessionLocationResult {
  @override
  final bool accepted;
  @override
  final bool visibleToBuyers;
  @override
  final HiddenReason? hiddenReason;
  @override
  final PendingQuestion? pendingQuestion;
  @override
  final DateTime autoEndAt;

  factory _$SessionLocationResult(
          [void Function(SessionLocationResultBuilder)? updates]) =>
      (SessionLocationResultBuilder()..update(updates))._build();

  _$SessionLocationResult._(
      {required this.accepted,
      required this.visibleToBuyers,
      this.hiddenReason,
      this.pendingQuestion,
      required this.autoEndAt})
      : super._();
  @override
  SessionLocationResult rebuild(
          void Function(SessionLocationResultBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionLocationResultBuilder toBuilder() =>
      SessionLocationResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionLocationResult &&
        accepted == other.accepted &&
        visibleToBuyers == other.visibleToBuyers &&
        hiddenReason == other.hiddenReason &&
        pendingQuestion == other.pendingQuestion &&
        autoEndAt == other.autoEndAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, accepted.hashCode);
    _$hash = $jc(_$hash, visibleToBuyers.hashCode);
    _$hash = $jc(_$hash, hiddenReason.hashCode);
    _$hash = $jc(_$hash, pendingQuestion.hashCode);
    _$hash = $jc(_$hash, autoEndAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionLocationResult')
          ..add('accepted', accepted)
          ..add('visibleToBuyers', visibleToBuyers)
          ..add('hiddenReason', hiddenReason)
          ..add('pendingQuestion', pendingQuestion)
          ..add('autoEndAt', autoEndAt))
        .toString();
  }
}

class SessionLocationResultBuilder
    implements Builder<SessionLocationResult, SessionLocationResultBuilder> {
  _$SessionLocationResult? _$v;

  bool? _accepted;
  bool? get accepted => _$this._accepted;
  set accepted(bool? accepted) => _$this._accepted = accepted;

  bool? _visibleToBuyers;
  bool? get visibleToBuyers => _$this._visibleToBuyers;
  set visibleToBuyers(bool? visibleToBuyers) =>
      _$this._visibleToBuyers = visibleToBuyers;

  HiddenReason? _hiddenReason;
  HiddenReason? get hiddenReason => _$this._hiddenReason;
  set hiddenReason(HiddenReason? hiddenReason) =>
      _$this._hiddenReason = hiddenReason;

  PendingQuestion? _pendingQuestion;
  PendingQuestion? get pendingQuestion => _$this._pendingQuestion;
  set pendingQuestion(PendingQuestion? pendingQuestion) =>
      _$this._pendingQuestion = pendingQuestion;

  DateTime? _autoEndAt;
  DateTime? get autoEndAt => _$this._autoEndAt;
  set autoEndAt(DateTime? autoEndAt) => _$this._autoEndAt = autoEndAt;

  SessionLocationResultBuilder() {
    SessionLocationResult._defaults(this);
  }

  SessionLocationResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _accepted = $v.accepted;
      _visibleToBuyers = $v.visibleToBuyers;
      _hiddenReason = $v.hiddenReason;
      _pendingQuestion = $v.pendingQuestion;
      _autoEndAt = $v.autoEndAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionLocationResult other) {
    _$v = other as _$SessionLocationResult;
  }

  @override
  void update(void Function(SessionLocationResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionLocationResult build() => _build();

  _$SessionLocationResult _build() {
    final _$result = _$v ??
        _$SessionLocationResult._(
          accepted: BuiltValueNullFieldError.checkNotNull(
              accepted, r'SessionLocationResult', 'accepted'),
          visibleToBuyers: BuiltValueNullFieldError.checkNotNull(
              visibleToBuyers, r'SessionLocationResult', 'visibleToBuyers'),
          hiddenReason: hiddenReason,
          pendingQuestion: pendingQuestion,
          autoEndAt: BuiltValueNullFieldError.checkNotNull(
              autoEndAt, r'SessionLocationResult', 'autoEndAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
