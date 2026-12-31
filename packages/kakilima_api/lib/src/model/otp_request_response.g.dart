// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_request_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OtpRequestResponse extends OtpRequestResponse {
  @override
  final OtpRequestData data;

  factory _$OtpRequestResponse(
          [void Function(OtpRequestResponseBuilder)? updates]) =>
      (OtpRequestResponseBuilder()..update(updates))._build();

  _$OtpRequestResponse._({required this.data}) : super._();
  @override
  OtpRequestResponse rebuild(
          void Function(OtpRequestResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OtpRequestResponseBuilder toBuilder() =>
      OtpRequestResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OtpRequestResponse && data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OtpRequestResponse')
          ..add('data', data))
        .toString();
  }
}

class OtpRequestResponseBuilder
    implements Builder<OtpRequestResponse, OtpRequestResponseBuilder> {
  _$OtpRequestResponse? _$v;

  OtpRequestDataBuilder? _data;
  OtpRequestDataBuilder get data => _$this._data ??= OtpRequestDataBuilder();
  set data(OtpRequestDataBuilder? data) => _$this._data = data;

  OtpRequestResponseBuilder() {
    OtpRequestResponse._defaults(this);
  }

  OtpRequestResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OtpRequestResponse other) {
    _$v = other as _$OtpRequestResponse;
  }

  @override
  void update(void Function(OtpRequestResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OtpRequestResponse build() => _build();

  _$OtpRequestResponse _build() {
    _$OtpRequestResponse _$result;
    try {
      _$result = _$v ??
          _$OtpRequestResponse._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'OtpRequestResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
