// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timezone_info.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TimezoneInfo extends TimezoneInfo {
  @override
  final TimezoneId id;
  @override
  final TimezoneLabel label;
  @override
  final String offset;

  factory _$TimezoneInfo([void Function(TimezoneInfoBuilder)? updates]) =>
      (TimezoneInfoBuilder()..update(updates))._build();

  _$TimezoneInfo._(
      {required this.id, required this.label, required this.offset})
      : super._();
  @override
  TimezoneInfo rebuild(void Function(TimezoneInfoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TimezoneInfoBuilder toBuilder() => TimezoneInfoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TimezoneInfo &&
        id == other.id &&
        label == other.label &&
        offset == other.offset;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, offset.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TimezoneInfo')
          ..add('id', id)
          ..add('label', label)
          ..add('offset', offset))
        .toString();
  }
}

class TimezoneInfoBuilder
    implements Builder<TimezoneInfo, TimezoneInfoBuilder> {
  _$TimezoneInfo? _$v;

  TimezoneId? _id;
  TimezoneId? get id => _$this._id;
  set id(TimezoneId? id) => _$this._id = id;

  TimezoneLabel? _label;
  TimezoneLabel? get label => _$this._label;
  set label(TimezoneLabel? label) => _$this._label = label;

  String? _offset;
  String? get offset => _$this._offset;
  set offset(String? offset) => _$this._offset = offset;

  TimezoneInfoBuilder() {
    TimezoneInfo._defaults(this);
  }

  TimezoneInfoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _label = $v.label;
      _offset = $v.offset;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TimezoneInfo other) {
    _$v = other as _$TimezoneInfo;
  }

  @override
  void update(void Function(TimezoneInfoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TimezoneInfo build() => _build();

  _$TimezoneInfo _build() {
    final _$result = _$v ??
        _$TimezoneInfo._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'TimezoneInfo', 'id'),
          label: BuiltValueNullFieldError.checkNotNull(
              label, r'TimezoneInfo', 'label'),
          offset: BuiltValueNullFieldError.checkNotNull(
              offset, r'TimezoneInfo', 'offset'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
