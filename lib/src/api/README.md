# `lib/src/api/` — klien API hasil generate

Folder ini disiapkan untuk klien API `/api/v1` yang **dibuat otomatis dari spec OpenAPI** backend (Laravel Rust). Spec sedang ditulis; sampai spec tersedia, folder ini sengaja kosong.

## Generator (diputuskan)

**openapi-generator**, target **`dart-dio`**. Belum dijalankan — menunggu spec dari kl-api.

Rencana pemakaian (detail perintah & versi generator ditetapkan saat spec siap):

```bash
openapi-generator-cli generate \
  -i <path-atau-url>/openapi.yaml \
  -g dart-dio \
  -o lib/src/api/generated \
  --additional-properties=pubName=kakilima_api,serializationLibrary=json_serializable
```

## Aturan

- Jangan menulis model/endpoint tangan di sini. Bentuk respons hanya dari spec (sumber: kl-api, ringkasan di `doc/project-plan/PLAN-01-fondasi.md` §7).
- Klien yang dihasilkan memakai `Dio` dari `dioProvider` (`lib/src/providers.dart`), sehingga header, token Bearer, dan pemetaan error (`KlApiException`) tetap terpusat.
- Kode hasil generate tidak diedit tangan; regenerasi bila spec berubah.
