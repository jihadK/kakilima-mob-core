// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_ended.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionEnded extends SessionEnded {
  @override
  final DateTime endedAt;
  @override
  final SessionEndReason endReason;
  @override
  final String text;
  @override
  final String? spotName;
  @override
  final DateTime? lastLocationAt;

  factory _$SessionEnded([void Function(SessionEndedBuilder)? updates]) =>
      (SessionEndedBuilder()..update(updates))._build();

  _$SessionEnded._(
      {required this.endedAt,
      required this.endReason,
      required this.text,
      this.spotName,
      this.lastLocationAt})
      : super._();
  @override
  SessionEnded rebuild(void Function(SessionEndedBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionEndedBuilder toBuilder() => SessionEndedBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionEnded &&
        endedAt == other.endedAt &&
        endReason == other.endReason &&
        text == other.text &&
        spotName == other.spotName &&
        lastLocationAt == other.lastLocationAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, endedAt.hashCode);
    _$hash = $jc(_$hash, endReason.hashCode);
    _$hash = $jc(_$hash, text.hashCode);
    _$hash = $jc(_$hash, spotName.hashCode);
    _$hash = $jc(_$hash, lastLocationAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionEnded')
          ..add('endedAt', endedAt)
          ..add('endReason', endReason)
          ..add('text', text)
          ..add('spotName', spotName)
          ..add('lastLocationAt', lastLocationAt))
        .toString();
  }
}

class SessionEndedBuilder
    implements Builder<SessionEnded, SessionEndedBuilder> {
  _$SessionEnded? _$v;

  DateTime? _endedAt;
  DateTime? get endedAt => _$this._endedAt;
  set endedAt(DateTime? endedAt) => _$this._endedAt = endedAt;

  SessionEndReason? _endReason;
  SessionEndReason? get endReason => _$this._endReason;
  set endReason(SessionEndReason? endReason) => _$this._endReason = endReason;

  String? _text;
  String? get text => _$this._text;
  set text(String? text) => _$this._text = text;

  String? _spotName;
  String? get spotName => _$this._spotName;
  set spotName(String? spotName) => _$this._spotName = spotName;

  DateTime? _lastLocationAt;
  DateTime? get lastLocationAt => _$this._lastLocationAt;
  set lastLocationAt(DateTime? lastLocationAt) =>
      _$this._lastLocationAt = lastLocationAt;

  SessionEndedBuilder() {
    SessionEnded._defaults(this);
  }

  SessionEndedBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _endedAt = $v.endedAt;
      _endReason = $v.endReason;
      _text = $v.text;
      _spotName = $v.spotName;
      _lastLocationAt = $v.lastLocationAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionEnded other) {
    _$v = other as _$SessionEnded;
  }

  @override
  void update(void Function(SessionEndedBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionEnded build() => _build();

  _$SessionEnded _build() {
    final _$result = _$v ??
        _$SessionEnded._(
          endedAt: BuiltValueNullFieldError.checkNotNull(
              endedAt, r'SessionEnded', 'endedAt'),
          endReason: BuiltValueNullFieldError.checkNotNull(
              endReason, r'SessionEnded', 'endReason'),
          text: BuiltValueNullFieldError.checkNotNull(
              text, r'SessionEnded', 'text'),
          spotName: spotName,
          lastLocationAt: lastLocationAt,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
