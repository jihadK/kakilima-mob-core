// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_list_meta.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$NotificationListMeta extends NotificationListMeta {
  @override
  final int page;
  @override
  final int perPage;
  @override
  final int total;
  @override
  final int unread;

  factory _$NotificationListMeta(
          [void Function(NotificationListMetaBuilder)? updates]) =>
      (NotificationListMetaBuilder()..update(updates))._build();

  _$NotificationListMeta._(
      {required this.page,
      required this.perPage,
      required this.total,
      required this.unread})
      : super._();
  @override
  NotificationListMeta rebuild(
          void Function(NotificationListMetaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  NotificationListMetaBuilder toBuilder() =>
      NotificationListMetaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is NotificationListMeta &&
        page == other.page &&
        perPage == other.perPage &&
        total == other.total &&
        unread == other.unread;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, page.hashCode);
    _$hash = $jc(_$hash, perPage.hashCode);
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jc(_$hash, unread.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'NotificationListMeta')
          ..add('page', page)
          ..add('perPage', perPage)
          ..add('total', total)
          ..add('unread', unread))
        .toString();
  }
}

class NotificationListMetaBuilder
    implements Builder<NotificationListMeta, NotificationListMetaBuilder> {
  _$NotificationListMeta? _$v;

  int? _page;
  int? get page => _$this._page;
  set page(int? page) => _$this._page = page;

  int? _perPage;
  int? get perPage => _$this._perPage;
  set perPage(int? perPage) => _$this._perPage = perPage;

  int? _total;
  int? get total => _$this._total;
  set total(int? total) => _$this._total = total;

  int? _unread;
  int? get unread => _$this._unread;
  set unread(int? unread) => _$this._unread = unread;

  NotificationListMetaBuilder() {
    NotificationListMeta._defaults(this);
  }

  NotificationListMetaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _page = $v.page;
      _perPage = $v.perPage;
      _total = $v.total;
      _unread = $v.unread;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(NotificationListMeta other) {
    _$v = other as _$NotificationListMeta;
  }

  @override
  void update(void Function(NotificationListMetaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  NotificationListMeta build() => _build();

  _$NotificationListMeta _build() {
    final _$result = _$v ??
        _$NotificationListMeta._(
          page: BuiltValueNullFieldError.checkNotNull(
              page, r'NotificationListMeta', 'page'),
          perPage: BuiltValueNullFieldError.checkNotNull(
              perPage, r'NotificationListMeta', 'perPage'),
          total: BuiltValueNullFieldError.checkNotNull(
              total, r'NotificationListMeta', 'total'),
          unread: BuiltValueNullFieldError.checkNotNull(
              unread, r'NotificationListMeta', 'unread'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
