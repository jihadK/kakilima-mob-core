/// Pembungkus respons sukses PLAN-01 §7.1.
///
/// - Tunggal: `{"data": {...}}`
/// - Daftar : `{"data": [...], "meta": {"page": 1, "per_page": 20, "total": 53}}`
///
/// Model ditulis manual (tanpa codegen) karena klien API nanti dibuat otomatis
/// dari spec OpenAPI; kelas ini hanya penyangga sampai klien itu ada.
typedef JsonMap = Map<String, dynamic>;

class PageMeta {
  const PageMeta({
    required this.page,
    required this.perPage,
    required this.total,
  });

  factory PageMeta.fromJson(JsonMap json) => PageMeta(
    page: (json['page'] as num?)?.toInt() ?? 1,
    perPage: (json['per_page'] as num?)?.toInt() ?? 20,
    total: (json['total'] as num?)?.toInt() ?? 0,
  );

  final int page;
  final int perPage;
  final int total;

  bool get hasMore => page * perPage < total;
}

class ApiPage<T> {
  const ApiPage({required this.items, required this.meta});

  factory ApiPage.fromJson(JsonMap json, T Function(JsonMap) fromItem) {
    final raw = json['data'] as List<dynamic>? ?? const [];
    return ApiPage(
      items: raw.map((e) => fromItem(e as JsonMap)).toList(growable: false),
      meta: PageMeta.fromJson(json['meta'] as JsonMap? ?? const {}),
    );
  }

  final List<T> items;
  final PageMeta meta;
}

/// Ambil isi `data` dari respons tunggal.
T unwrapData<T>(Object? body, T Function(JsonMap) fromJson) {
  final map = body as JsonMap;
  return fromJson(map['data'] as JsonMap);
}
