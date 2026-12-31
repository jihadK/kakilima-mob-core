// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_request_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const OtpRequestBodyChannelEnum _$otpRequestBodyChannelEnum_SMS =
    const OtpRequestBodyChannelEnum._('SMS');
const OtpRequestBodyChannelEnum
    _$otpRequestBodyChannelEnum_unknownDefaultOpenApi =
    const OtpRequestBodyChannelEnum._('unknownDefaultOpenApi');

OtpRequestBodyChannelEnum _$otpRequestBodyChannelEnumValueOf(String name) {
  switch (name) {
    case 'SMS':
      return _$otpRequestBodyChannelEnum_SMS;
    case 'unknownDefaultOpenApi':
      return _$otpRequestBodyChannelEnum_unknownDefaultOpenApi;
    default:
      return _$otpRequestBodyChannelEnum_unknownDefaultOpenApi;
  }
}

final BuiltSet<OtpRequestBodyChannelEnum> _$otpRequestBodyChannelEnumValues =
    BuiltSet<OtpRequestBodyChannelEnum>(const <OtpRequestBodyChannelEnum>[
  _$otpRequestBodyChannelEnum_SMS,
  _$otpRequestBodyChannelEnum_unknownDefaultOpenApi,
]);

Serializer<OtpRequestBodyChannelEnum> _$otpRequestBodyChannelEnumSerializer =
    _$OtpRequestBodyChannelEnumSerializer();

class _$OtpRequestBodyChannelEnumSerializer
    implements PrimitiveSerializer<OtpRequestBodyChannelEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'SMS': 'SMS',
    'unknownDefaultOpenApi': 'unknown_default_open_api',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'SMS': 'SMS',
    'unknown_default_open_api': 'unknownDefaultOpenApi',
  };

  @override
  final Iterable<Type> types = const <Type>[OtpRequestBodyChannelEnum];
  @override
  final String wireName = 'OtpRequestBodyChannelEnum';

  @override
  Object serialize(Serializers serializers, OtpRequestBodyChannelEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  OtpRequestBodyChannelEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      OtpRequestBodyChannelEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$OtpRequestBody extends OtpRequestBody {
  @override
  final String phone;
  @override
  final AppId app;
  @override
  final OtpRequestBodyChannelEnum? channel;

  factory _$OtpRequestBody([void Function(OtpRequestBodyBuilder)? updates]) =>
      (OtpRequestBodyBuilder()..update(updates))._build();

  _$OtpRequestBody._({required this.phone, required this.app, this.channel})
      : super._();
  @override
  OtpRequestBody rebuild(void Function(OtpRequestBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OtpRequestBodyBuilder toBuilder() => OtpRequestBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OtpRequestBody &&
        phone == other.phone &&
        app == other.app &&
        channel == other.channel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, phone.hashCode);
    _$hash = $jc(_$hash, app.hashCode);
    _$hash = $jc(_$hash, channel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OtpRequestBody')
          ..add('phone', phone)
          ..add('app', app)
          ..add('channel', channel))
        .toString();
  }
}

class OtpRequestBodyBuilder
    implements Builder<OtpRequestBody, OtpRequestBodyBuilder> {
  _$OtpRequestBody? _$v;

  String? _phone;
  String? get phone => _$this._phone;
  set phone(String? phone) => _$this._phone = phone;

  AppId? _app;
  AppId? get app => _$this._app;
  set app(AppId? app) => _$this._app = app;

  OtpRequestBodyChannelEnum? _channel;
  OtpRequestBodyChannelEnum? get channel => _$this._channel;
  set channel(OtpRequestBodyChannelEnum? channel) => _$this._channel = channel;

  OtpRequestBodyBuilder() {
    OtpRequestBody._defaults(this);
  }

  OtpRequestBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _phone = $v.phone;
      _app = $v.app;
      _channel = $v.channel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OtpRequestBody other) {
    _$v = other as _$OtpRequestBody;
  }

  @override
  void update(void Function(OtpRequestBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OtpRequestBody build() => _build();

  _$OtpRequestBody _build() {
    final _$result = _$v ??
        _$OtpRequestBody._(
          phone: BuiltValueNullFieldError.checkNotNull(
              phone, r'OtpRequestBody', 'phone'),
          app: BuiltValueNullFieldError.checkNotNull(
              app, r'OtpRequestBody', 'app'),
          channel: channel,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
