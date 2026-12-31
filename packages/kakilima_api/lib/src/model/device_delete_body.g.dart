// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_delete_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DeviceDeleteBody extends DeviceDeleteBody {
  @override
  final String fcmToken;

  factory _$DeviceDeleteBody(
          [void Function(DeviceDeleteBodyBuilder)? updates]) =>
      (DeviceDeleteBodyBuilder()..update(updates))._build();

  _$DeviceDeleteBody._({required this.fcmToken}) : super._();
  @override
  DeviceDeleteBody rebuild(void Function(DeviceDeleteBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DeviceDeleteBodyBuilder toBuilder() =>
      DeviceDeleteBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DeviceDeleteBody && fcmToken == other.fcmToken;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fcmToken.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DeviceDeleteBody')
          ..add('fcmToken', fcmToken))
        .toString();
  }
}

class DeviceDeleteBodyBuilder
    implements Builder<DeviceDeleteBody, DeviceDeleteBodyBuilder> {
  _$DeviceDeleteBody? _$v;

  String? _fcmToken;
  String? get fcmToken => _$this._fcmToken;
  set fcmToken(String? fcmToken) => _$this._fcmToken = fcmToken;

  DeviceDeleteBodyBuilder() {
    DeviceDeleteBody._defaults(this);
  }

  DeviceDeleteBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fcmToken = $v.fcmToken;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DeviceDeleteBody other) {
    _$v = other as _$DeviceDeleteBody;
  }

  @override
  void update(void Function(DeviceDeleteBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DeviceDeleteBody build() => _build();

  _$DeviceDeleteBody _build() {
    final _$result = _$v ??
        _$DeviceDeleteBody._(
          fcmToken: BuiltValueNullFieldError.checkNotNull(
              fcmToken, r'DeviceDeleteBody', 'fcmToken'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
