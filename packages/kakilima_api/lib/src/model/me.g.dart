// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'me.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Me extends Me {
  @override
  final int id;
  @override
  final String? name;
  @override
  final String phone;
  @override
  final BuiltList<Role> roles;
  @override
  final TokenScope tokenScope;
  @override
  final DateTime tokenExpiresAt;
  @override
  final SellerSummary? seller;
  @override
  final int unreadNotifications;

  factory _$Me([void Function(MeBuilder)? updates]) =>
      (MeBuilder()..update(updates))._build();

  _$Me._(
      {required this.id,
      this.name,
      required this.phone,
      required this.roles,
      required this.tokenScope,
      required this.tokenExpiresAt,
      this.seller,
      required this.unreadNotifications})
      : super._();
  @override
  Me rebuild(void Function(MeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MeBuilder toBuilder() => MeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Me &&
        id == other.id &&
        name == other.name &&
        phone == other.phone &&
        roles == other.roles &&
        tokenScope == other.tokenScope &&
        tokenExpiresAt == other.tokenExpiresAt &&
        seller == other.seller &&
        unreadNotifications == other.unreadNotifications;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, phone.hashCode);
    _$hash = $jc(_$hash, roles.hashCode);
    _$hash = $jc(_$hash, tokenScope.hashCode);
    _$hash = $jc(_$hash, tokenExpiresAt.hashCode);
    _$hash = $jc(_$hash, seller.hashCode);
    _$hash = $jc(_$hash, unreadNotifications.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Me')
          ..add('id', id)
          ..add('name', name)
          ..add('phone', phone)
          ..add('roles', roles)
          ..add('tokenScope', tokenScope)
          ..add('tokenExpiresAt', tokenExpiresAt)
          ..add('seller', seller)
          ..add('unreadNotifications', unreadNotifications))
        .toString();
  }
}

class MeBuilder implements Builder<Me, MeBuilder> {
  _$Me? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _phone;
  String? get phone => _$this._phone;
  set phone(String? phone) => _$this._phone = phone;

  ListBuilder<Role>? _roles;
  ListBuilder<Role> get roles => _$this._roles ??= ListBuilder<Role>();
  set roles(ListBuilder<Role>? roles) => _$this._roles = roles;

  TokenScope? _tokenScope;
  TokenScope? get tokenScope => _$this._tokenScope;
  set tokenScope(TokenScope? tokenScope) => _$this._tokenScope = tokenScope;

  DateTime? _tokenExpiresAt;
  DateTime? get tokenExpiresAt => _$this._tokenExpiresAt;
  set tokenExpiresAt(DateTime? tokenExpiresAt) =>
      _$this._tokenExpiresAt = tokenExpiresAt;

  SellerSummaryBuilder? _seller;
  SellerSummaryBuilder get seller => _$this._seller ??= SellerSummaryBuilder();
  set seller(SellerSummaryBuilder? seller) => _$this._seller = seller;

  int? _unreadNotifications;
  int? get unreadNotifications => _$this._unreadNotifications;
  set unreadNotifications(int? unreadNotifications) =>
      _$this._unreadNotifications = unreadNotifications;

  MeBuilder() {
    Me._defaults(this);
  }

  MeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _phone = $v.phone;
      _roles = $v.roles.toBuilder();
      _tokenScope = $v.tokenScope;
      _tokenExpiresAt = $v.tokenExpiresAt;
      _seller = $v.seller?.toBuilder();
      _unreadNotifications = $v.unreadNotifications;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Me other) {
    _$v = other as _$Me;
  }

  @override
  void update(void Function(MeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Me build() => _build();

  _$Me _build() {
    _$Me _$result;
    try {
      _$result = _$v ??
          _$Me._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'Me', 'id'),
            name: name,
            phone: BuiltValueNullFieldError.checkNotNull(phone, r'Me', 'phone'),
            roles: roles.build(),
            tokenScope: BuiltValueNullFieldError.checkNotNull(
                tokenScope, r'Me', 'tokenScope'),
            tokenExpiresAt: BuiltValueNullFieldError.checkNotNull(
                tokenExpiresAt, r'Me', 'tokenExpiresAt'),
            seller: _seller?.build(),
            unreadNotifications: BuiltValueNullFieldError.checkNotNull(
                unreadNotifications, r'Me', 'unreadNotifications'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'roles';
        roles.build();

        _$failedField = 'seller';
        _seller?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'Me', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
