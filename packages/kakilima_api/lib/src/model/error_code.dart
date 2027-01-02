//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'error_code.g.dart';

/// Kode error mesin (PLAN-01 §7.1 + kode khusus endpoint). Plan berikutnya menambah kode di sini lebih dulu. `METODE_TIDAK_DIDUKUNG` (405) dan `PERMINTAAN_TIDAK_VALID` (4xx lain) adalah tambahan fondasi untuk status yang tidak tercantum di PLAN-01 §7.1.
class ErrorCode extends EnumClass {
  @BuiltValueEnumConst(wireName: r'BELUM_MASUK')
  static const ErrorCode BELUM_MASUK = _$BELUM_MASUK;
  @BuiltValueEnumConst(wireName: r'AKUN_DINONAKTIFKAN')
  static const ErrorCode AKUN_DINONAKTIFKAN = _$AKUN_DINONAKTIFKAN;
  @BuiltValueEnumConst(wireName: r'TIDAK_DIIZINKAN')
  static const ErrorCode TIDAK_DIIZINKAN = _$TIDAK_DIIZINKAN;
  @BuiltValueEnumConst(wireName: r'TIDAK_DITEMUKAN')
  static const ErrorCode TIDAK_DITEMUKAN = _$TIDAK_DITEMUKAN;
  @BuiltValueEnumConst(wireName: r'METODE_TIDAK_DIDUKUNG')
  static const ErrorCode METODE_TIDAK_DIDUKUNG = _$METODE_TIDAK_DIDUKUNG;
  @BuiltValueEnumConst(wireName: r'TRANSISI_TIDAK_SAH')
  static const ErrorCode TRANSISI_TIDAK_SAH = _$TRANSISI_TIDAK_SAH;
  @BuiltValueEnumConst(wireName: r'FILE_TERLALU_BESAR')
  static const ErrorCode FILE_TERLALU_BESAR = _$FILE_TERLALU_BESAR;
  @BuiltValueEnumConst(wireName: r'DATA_TIDAK_VALID')
  static const ErrorCode DATA_TIDAK_VALID = _$DATA_TIDAK_VALID;
  @BuiltValueEnumConst(wireName: r'PERLU_PEMBARUAN')
  static const ErrorCode PERLU_PEMBARUAN = _$PERLU_PEMBARUAN;
  @BuiltValueEnumConst(wireName: r'TERLALU_BANYAK_PERMINTAAN')
  static const ErrorCode TERLALU_BANYAK_PERMINTAAN =
      _$TERLALU_BANYAK_PERMINTAAN;
  @BuiltValueEnumConst(wireName: r'PERMINTAAN_TIDAK_VALID')
  static const ErrorCode PERMINTAAN_TIDAK_VALID = _$PERMINTAAN_TIDAK_VALID;
  @BuiltValueEnumConst(wireName: r'KESALAHAN_SERVER')
  static const ErrorCode KESALAHAN_SERVER = _$KESALAHAN_SERVER;
  @BuiltValueEnumConst(wireName: r'NOMOR_TIDAK_VALID')
  static const ErrorCode NOMOR_TIDAK_VALID = _$NOMOR_TIDAK_VALID;
  @BuiltValueEnumConst(wireName: r'OTP_TUNGGU')
  static const ErrorCode OTP_TUNGGU = _$OTP_TUNGGU;
  @BuiltValueEnumConst(wireName: r'OTP_BATAS_KIRIM')
  static const ErrorCode OTP_BATAS_KIRIM = _$OTP_BATAS_KIRIM;
  @BuiltValueEnumConst(wireName: r'OTP_TERKUNCI')
  static const ErrorCode OTP_TERKUNCI = _$OTP_TERKUNCI;
  @BuiltValueEnumConst(wireName: r'OTP_GAGAL_KIRIM')
  static const ErrorCode OTP_GAGAL_KIRIM = _$OTP_GAGAL_KIRIM;
  @BuiltValueEnumConst(wireName: r'OTP_SALAH')
  static const ErrorCode OTP_SALAH = _$OTP_SALAH;
  @BuiltValueEnumConst(wireName: r'OTP_KEDALUWARSA')
  static const ErrorCode OTP_KEDALUWARSA = _$OTP_KEDALUWARSA;
  @BuiltValueEnumConst(wireName: r'SUDAH_TERDAFTAR_PEDAGANG')
  static const ErrorCode SUDAH_TERDAFTAR_PEDAGANG = _$SUDAH_TERDAFTAR_PEDAGANG;
  @BuiltValueEnumConst(wireName: r'NAMA_BELUM_DIISI')
  static const ErrorCode NAMA_BELUM_DIISI = _$NAMA_BELUM_DIISI;
  @BuiltValueEnumConst(wireName: r'KONTAK_TIDAK_TERSEDIA')
  static const ErrorCode KONTAK_TIDAK_TERSEDIA = _$KONTAK_TIDAK_TERSEDIA;
  @BuiltValueEnumConst(wireName: r'BELUM_BISA_JUALAN')
  static const ErrorCode BELUM_BISA_JUALAN = _$BELUM_BISA_JUALAN;
  @BuiltValueEnumConst(wireName: r'SESI_TIDAK_AKTIF')
  static const ErrorCode SESI_TIDAK_AKTIF = _$SESI_TIDAK_AKTIF;
  @BuiltValueEnumConst(wireName: r'TEMPAT_SEDANG_DIPAKAI')
  static const ErrorCode TEMPAT_SEDANG_DIPAKAI = _$TEMPAT_SEDANG_DIPAKAI;
  @BuiltValueEnumConst(wireName: r'BATAS_TERCAPAI')
  static const ErrorCode BATAS_TERCAPAI = _$BATAS_TERCAPAI;
  @BuiltValueEnumConst(wireName: r'DATA_BERUBAH')
  static const ErrorCode DATA_BERUBAH = _$DATA_BERUBAH;
  @BuiltValueEnumConst(wireName: r'unknown_default_open_api', fallback: true)
  static const ErrorCode unknownDefaultOpenApi = _$unknownDefaultOpenApi;

  static Serializer<ErrorCode> get serializer => _$errorCodeSerializer;

  const ErrorCode._(String name) : super(name);

  static BuiltSet<ErrorCode> get values => _$values;
  static ErrorCode valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class ErrorCodeMixin = Object with _$ErrorCodeMixin;
