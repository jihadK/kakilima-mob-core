// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_now_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DeliveryNowBody extends DeliveryNowBody {
  @override
  final bool available;

  factory _$DeliveryNowBody([void Function(DeliveryNowBodyBuilder)? updates]) =>
      (DeliveryNowBodyBuilder()..update(updates))._build();

  _$DeliveryNowBody._({required this.available}) : super._();
  @override
  DeliveryNowBody rebuild(void Function(DeliveryNowBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DeliveryNowBodyBuilder toBuilder() => DeliveryNowBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DeliveryNowBody && available == other.available;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, available.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DeliveryNowBody')
          ..add('available', available))
        .toString();
  }
}

class DeliveryNowBodyBuilder
    implements Builder<DeliveryNowBody, DeliveryNowBodyBuilder> {
  _$DeliveryNowBody? _$v;

  bool? _available;
  bool? get available => _$this._available;
  set available(bool? available) => _$this._available = available;

  DeliveryNowBodyBuilder() {
    DeliveryNowBody._defaults(this);
  }

  DeliveryNowBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _available = $v.available;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DeliveryNowBody other) {
    _$v = other as _$DeliveryNowBody;
  }

  @override
  void update(void Function(DeliveryNowBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DeliveryNowBody build() => _build();

  _$DeliveryNowBody _build() {
    final _$result = _$v ??
        _$DeliveryNowBody._(
          available: BuiltValueNullFieldError.checkNotNull(
              available, r'DeliveryNowBody', 'available'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
