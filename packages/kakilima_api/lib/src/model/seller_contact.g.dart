// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_contact.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerContact extends SellerContact {
  @override
  final String phone;
  @override
  final String phoneDisplay;
  @override
  final String whatsappUrl;

  factory _$SellerContact([void Function(SellerContactBuilder)? updates]) =>
      (SellerContactBuilder()..update(updates))._build();

  _$SellerContact._(
      {required this.phone,
      required this.phoneDisplay,
      required this.whatsappUrl})
      : super._();
  @override
  SellerContact rebuild(void Function(SellerContactBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerContactBuilder toBuilder() => SellerContactBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerContact &&
        phone == other.phone &&
        phoneDisplay == other.phoneDisplay &&
        whatsappUrl == other.whatsappUrl;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, phone.hashCode);
    _$hash = $jc(_$hash, phoneDisplay.hashCode);
    _$hash = $jc(_$hash, whatsappUrl.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SellerContact')
          ..add('phone', phone)
          ..add('phoneDisplay', phoneDisplay)
          ..add('whatsappUrl', whatsappUrl))
        .toString();
  }
}

class SellerContactBuilder
    implements Builder<SellerContact, SellerContactBuilder> {
  _$SellerContact? _$v;

  String? _phone;
  String? get phone => _$this._phone;
  set phone(String? phone) => _$this._phone = phone;

  String? _phoneDisplay;
  String? get phoneDisplay => _$this._phoneDisplay;
  set phoneDisplay(String? phoneDisplay) => _$this._phoneDisplay = phoneDisplay;

  String? _whatsappUrl;
  String? get whatsappUrl => _$this._whatsappUrl;
  set whatsappUrl(String? whatsappUrl) => _$this._whatsappUrl = whatsappUrl;

  SellerContactBuilder() {
    SellerContact._defaults(this);
  }

  SellerContactBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _phone = $v.phone;
      _phoneDisplay = $v.phoneDisplay;
      _whatsappUrl = $v.whatsappUrl;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerContact other) {
    _$v = other as _$SellerContact;
  }

  @override
  void update(void Function(SellerContactBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerContact build() => _build();

  _$SellerContact _build() {
    final _$result = _$v ??
        _$SellerContact._(
          phone: BuiltValueNullFieldError.checkNotNull(
              phone, r'SellerContact', 'phone'),
          phoneDisplay: BuiltValueNullFieldError.checkNotNull(
              phoneDisplay, r'SellerContact', 'phoneDisplay'),
          whatsappUrl: BuiltValueNullFieldError.checkNotNull(
              whatsappUrl, r'SellerContact', 'whatsappUrl'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
