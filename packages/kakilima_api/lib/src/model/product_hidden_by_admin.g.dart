// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_hidden_by_admin.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductHiddenByAdmin extends ProductHiddenByAdmin {
  @override
  final String reasonCode;
  @override
  final String reason;
  @override
  final String? note;
  @override
  final DateTime at;

  factory _$ProductHiddenByAdmin(
          [void Function(ProductHiddenByAdminBuilder)? updates]) =>
      (ProductHiddenByAdminBuilder()..update(updates))._build();

  _$ProductHiddenByAdmin._(
      {required this.reasonCode,
      required this.reason,
      this.note,
      required this.at})
      : super._();
  @override
  ProductHiddenByAdmin rebuild(
          void Function(ProductHiddenByAdminBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProductHiddenByAdminBuilder toBuilder() =>
      ProductHiddenByAdminBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductHiddenByAdmin &&
        reasonCode == other.reasonCode &&
        reason == other.reason &&
        note == other.note &&
        at == other.at;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reasonCode.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, note.hashCode);
    _$hash = $jc(_$hash, at.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductHiddenByAdmin')
          ..add('reasonCode', reasonCode)
          ..add('reason', reason)
          ..add('note', note)
          ..add('at', at))
        .toString();
  }
}

class ProductHiddenByAdminBuilder
    implements Builder<ProductHiddenByAdmin, ProductHiddenByAdminBuilder> {
  _$ProductHiddenByAdmin? _$v;

  String? _reasonCode;
  String? get reasonCode => _$this._reasonCode;
  set reasonCode(String? reasonCode) => _$this._reasonCode = reasonCode;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _note;
  String? get note => _$this._note;
  set note(String? note) => _$this._note = note;

  DateTime? _at;
  DateTime? get at => _$this._at;
  set at(DateTime? at) => _$this._at = at;

  ProductHiddenByAdminBuilder() {
    ProductHiddenByAdmin._defaults(this);
  }

  ProductHiddenByAdminBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reasonCode = $v.reasonCode;
      _reason = $v.reason;
      _note = $v.note;
      _at = $v.at;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductHiddenByAdmin other) {
    _$v = other as _$ProductHiddenByAdmin;
  }

  @override
  void update(void Function(ProductHiddenByAdminBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductHiddenByAdmin build() => _build();

  _$ProductHiddenByAdmin _build() {
    final _$result = _$v ??
        _$ProductHiddenByAdmin._(
          reasonCode: BuiltValueNullFieldError.checkNotNull(
              reasonCode, r'ProductHiddenByAdmin', 'reasonCode'),
          reason: BuiltValueNullFieldError.checkNotNull(
              reason, r'ProductHiddenByAdmin', 'reason'),
          note: note,
          at: BuiltValueNullFieldError.checkNotNull(
              at, r'ProductHiddenByAdmin', 'at'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
