// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_registration_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SellerRegistrationResult extends SellerRegistrationResult {
  @override
  final int sellerId;
  @override
  final VerificationStatus verificationStatus;
  @override
  final String verificationLabel;
  @override
  final String message;

  factory _$SellerRegistrationResult(
          [void Function(SellerRegistrationResultBuilder)? updates]) =>
      (SellerRegistrationResultBuilder()..update(updates))._build();

  _$SellerRegistrationResult._(
      {required this.sellerId,
      required this.verificationStatus,
      required this.verificationLabel,
      required this.message})
      : super._();
  @override
  SellerRegistrationResult rebuild(
          void Function(SellerRegistrationResultBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SellerRegistrationResultBuilder toBuilder() =>
      SellerRegistrationResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SellerRegistrationResult &&
        sellerId == other.sellerId &&
        verificationStatus == other.verificationStatus &&
        verificationLabel == other.verificationLabel &&
        message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sellerId.hashCode);
    _$hash = $jc(_$hash, verificationStatus.hashCode);
    _$hash = $jc(_$hash, verificationLabel.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SellerRegistrationResult')
          ..add('sellerId', sellerId)
          ..add('verificationStatus', verificationStatus)
          ..add('verificationLabel', verificationLabel)
          ..add('message', message))
        .toString();
  }
}

class SellerRegistrationResultBuilder
    implements
        Builder<SellerRegistrationResult, SellerRegistrationResultBuilder> {
  _$SellerRegistrationResult? _$v;

  int? _sellerId;
  int? get sellerId => _$this._sellerId;
  set sellerId(int? sellerId) => _$this._sellerId = sellerId;

  VerificationStatus? _verificationStatus;
  VerificationStatus? get verificationStatus => _$this._verificationStatus;
  set verificationStatus(VerificationStatus? verificationStatus) =>
      _$this._verificationStatus = verificationStatus;

  String? _verificationLabel;
  String? get verificationLabel => _$this._verificationLabel;
  set verificationLabel(String? verificationLabel) =>
      _$this._verificationLabel = verificationLabel;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  SellerRegistrationResultBuilder() {
    SellerRegistrationResult._defaults(this);
  }

  SellerRegistrationResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sellerId = $v.sellerId;
      _verificationStatus = $v.verificationStatus;
      _verificationLabel = $v.verificationLabel;
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SellerRegistrationResult other) {
    _$v = other as _$SellerRegistrationResult;
  }

  @override
  void update(void Function(SellerRegistrationResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SellerRegistrationResult build() => _build();

  _$SellerRegistrationResult _build() {
    final _$result = _$v ??
        _$SellerRegistrationResult._(
          sellerId: BuiltValueNullFieldError.checkNotNull(
              sellerId, r'SellerRegistrationResult', 'sellerId'),
          verificationStatus: BuiltValueNullFieldError.checkNotNull(
              verificationStatus,
              r'SellerRegistrationResult',
              'verificationStatus'),
          verificationLabel: BuiltValueNullFieldError.checkNotNull(
              verificationLabel,
              r'SellerRegistrationResult',
              'verificationLabel'),
          message: BuiltValueNullFieldError.checkNotNull(
              message, r'SellerRegistrationResult', 'message'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
