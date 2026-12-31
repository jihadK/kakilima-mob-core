// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_target.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$NotificationTarget extends NotificationTarget {
  @override
  final String screen;
  @override
  final String? id;

  factory _$NotificationTarget(
          [void Function(NotificationTargetBuilder)? updates]) =>
      (NotificationTargetBuilder()..update(updates))._build();

  _$NotificationTarget._({required this.screen, this.id}) : super._();
  @override
  NotificationTarget rebuild(
          void Function(NotificationTargetBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  NotificationTargetBuilder toBuilder() =>
      NotificationTargetBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is NotificationTarget &&
        screen == other.screen &&
        id == other.id;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, screen.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'NotificationTarget')
          ..add('screen', screen)
          ..add('id', id))
        .toString();
  }
}

class NotificationTargetBuilder
    implements Builder<NotificationTarget, NotificationTargetBuilder> {
  _$NotificationTarget? _$v;

  String? _screen;
  String? get screen => _$this._screen;
  set screen(String? screen) => _$this._screen = screen;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  NotificationTargetBuilder() {
    NotificationTarget._defaults(this);
  }

  NotificationTargetBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _screen = $v.screen;
      _id = $v.id;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(NotificationTarget other) {
    _$v = other as _$NotificationTarget;
  }

  @override
  void update(void Function(NotificationTargetBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  NotificationTarget build() => _build();

  _$NotificationTarget _build() {
    final _$result = _$v ??
        _$NotificationTarget._(
          screen: BuiltValueNullFieldError.checkNotNull(
              screen, r'NotificationTarget', 'screen'),
          id: id,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
