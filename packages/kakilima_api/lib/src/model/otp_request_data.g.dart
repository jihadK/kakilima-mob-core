// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_request_data.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const OtpRequestDataCodeLengthEnum _$otpRequestDataCodeLengthEnum_number6 =
    const OtpRequestDataCodeLengthEnum._('number6');
const OtpRequestDataCodeLengthEnum
    _$otpRequestDataCodeLengthEnum_unknownDefaultOpenApi =
    const OtpRequestDataCodeLengthEnum._('unknownDefaultOpenApi');

OtpRequestDataCodeLengthEnum _$otpRequestDataCodeLengthEnumValueOf(
    String name) {
  switch (name) {
    case 'number6':
      return _$otpRequestDataCodeLengthEnum_number6;
    case 'unknownDefaultOpenApi':
      return _$otpRequestDataCodeLengthEnum_unknownDefaultOpenApi;
    default:
      return _$otpRequestDataCodeLengthEnum_unknownDefaultOpenApi;
  }
}

final BuiltSet<OtpRequestDataCodeLengthEnum>
    _$otpRequestDataCodeLengthEnumValues =
    BuiltSet<OtpRequestDataCodeLengthEnum>(const <OtpRequestDataCodeLengthEnum>[
  _$otpRequestDataCodeLengthEnum_number6,
  _$otpRequestDataCodeLengthEnum_unknownDefaultOpenApi,
]);

Serializer<OtpRequestDataCodeLengthEnum>
    _$otpRequestDataCodeLengthEnumSerializer =
    _$OtpRequestDataCodeLengthEnumSerializer();

class _$OtpRequestDataCodeLengthEnumSerializer
    implements PrimitiveSerializer<OtpRequestDataCodeLengthEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'number6': 6,
    'unknownDefaultOpenApi': 11184809,
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    6: 'number6',
    11184809: 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[OtpRequestDataCodeLengthEnum];
  @override
  final String wireName = 'OtpRequestDataCodeLengthEnum';

  @override
  Object serialize(Serializers serializers, OtpRequestDataCodeLengthEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  OtpRequestDataCodeLengthEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      OtpRequestDataCodeLengthEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$OtpRequestData extends OtpRequestData {
  @override
  final String phone;
  @override
  final OtpChannel channel;
  @override
  final int expiresIn;
  @override
  final int resendIn;
  @override
  final OtpRequestDataCodeLengthEnum codeLength;

  factory _$OtpRequestData([void Function(OtpRequestDataBuilder)? updates]) =>
      (OtpRequestDataBuilder()..update(updates))._build();

  _$OtpRequestData._(
      {required this.phone,
      required this.channel,
      required this.expiresIn,
      required this.resendIn,
      required this.codeLength})
      : super._();
  @override
  OtpRequestData rebuild(void Function(OtpRequestDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OtpRequestDataBuilder toBuilder() => OtpRequestDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OtpRequestData &&
        phone == other.phone &&
        channel == other.channel &&
        expiresIn == other.expiresIn &&
        resendIn == other.resendIn &&
        codeLength == other.codeLength;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, phone.hashCode);
    _$hash = $jc(_$hash, channel.hashCode);
    _$hash = $jc(_$hash, expiresIn.hashCode);
    _$hash = $jc(_$hash, resendIn.hashCode);
    _$hash = $jc(_$hash, codeLength.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OtpRequestData')
          ..add('phone', phone)
          ..add('channel', channel)
          ..add('expiresIn', expiresIn)
          ..add('resendIn', resendIn)
          ..add('codeLength', codeLength))
        .toString();
  }
}

class OtpRequestDataBuilder
    implements Builder<OtpRequestData, OtpRequestDataBuilder> {
  _$OtpRequestData? _$v;

  String? _phone;
  String? get phone => _$this._phone;
  set phone(String? phone) => _$this._phone = phone;

  OtpChannel? _channel;
  OtpChannel? get channel => _$this._channel;
  set channel(OtpChannel? channel) => _$this._channel = channel;

  int? _expiresIn;
  int? get expiresIn => _$this._expiresIn;
  set expiresIn(int? expiresIn) => _$this._expiresIn = expiresIn;

  int? _resendIn;
  int? get resendIn => _$this._resendIn;
  set resendIn(int? resendIn) => _$this._resendIn = resendIn;

  OtpRequestDataCodeLengthEnum? _codeLength;
  OtpRequestDataCodeLengthEnum? get codeLength => _$this._codeLength;
  set codeLength(OtpRequestDataCodeLengthEnum? codeLength) =>
      _$this._codeLength = codeLength;

  OtpRequestDataBuilder() {
    OtpRequestData._defaults(this);
  }

  OtpRequestDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _phone = $v.phone;
      _channel = $v.channel;
      _expiresIn = $v.expiresIn;
      _resendIn = $v.resendIn;
      _codeLength = $v.codeLength;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OtpRequestData other) {
    _$v = other as _$OtpRequestData;
  }

  @override
  void update(void Function(OtpRequestDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OtpRequestData build() => _build();

  _$OtpRequestData _build() {
    final _$result = _$v ??
        _$OtpRequestData._(
          phone: BuiltValueNullFieldError.checkNotNull(
              phone, r'OtpRequestData', 'phone'),
          channel: BuiltValueNullFieldError.checkNotNull(
              channel, r'OtpRequestData', 'channel'),
          expiresIn: BuiltValueNullFieldError.checkNotNull(
              expiresIn, r'OtpRequestData', 'expiresIn'),
          resendIn: BuiltValueNullFieldError.checkNotNull(
              resendIn, r'OtpRequestData', 'resendIn'),
          codeLength: BuiltValueNullFieldError.checkNotNull(
              codeLength, r'OtpRequestData', 'codeLength'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
