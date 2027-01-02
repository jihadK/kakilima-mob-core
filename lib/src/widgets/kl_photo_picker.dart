import 'dart:io';

import 'package:flutter/services.dart' show PlatformException;
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/kl_localizations.dart';
import '../theme/kl_tokens.dart';

enum KlPhotoSource { camera, gallery }

/// Hasil memilih foto.
sealed class KlPhotoPick {
  const KlPhotoPick();
}

/// Foto siap unggah (sudah diperkecil & dikompres di HP).
class KlPickedPhoto extends KlPhotoPick {
  const KlPickedPhoto({required this.path, required this.bytes});

  final String path;

  /// Ukuran berkas setelah dikompres.
  final int bytes;
}

/// Pengguna menutup kamera/galeri tanpa memilih.
class KlPhotoCancelled extends KlPhotoPick {
  const KlPhotoCancelled();
}

/// Izin kamera/galeri ditolak.
class KlPhotoDenied extends KlPhotoPick {
  const KlPhotoDenied(this.source);

  final KlPhotoSource source;
}

/// Ambil foto dari kamera / galeri. Diganti implementasi palsu di test.
abstract interface class KlPhotoPickerService {
  Future<KlPhotoPick> pick(KlPhotoSource source);
}

/// `image_picker` dengan pengecilan sebelum unggah: sisi terpanjang 1600 px,
/// kualitas JPEG 80 (spec: JPG/PNG/WebP ≤ 5 MB; server membuat salinan
/// 640/160 px). Hasil biasanya < 1 MB sehingga hemat kuota pedagang.
class ImagePickerPhotoService implements KlPhotoPickerService {
  const ImagePickerPhotoService();

  static const maxSide = 1600.0;
  static const quality = 80;

  /// Batas server (5 MB).
  static const maxBytes = 5 * 1024 * 1024;

  @override
  Future<KlPhotoPick> pick(KlPhotoSource source) async {
    try {
      final file = await ImagePicker().pickImage(
        source: source == KlPhotoSource.camera
            ? ImageSource.camera
            : ImageSource.gallery,
        maxWidth: maxSide,
        maxHeight: maxSide,
        imageQuality: quality,
        requestFullMetadata: false,
      );
      if (file == null) return const KlPhotoCancelled();
      // Setelah diperkecil hampir selalu < 5 MB; bila tetap lebih besar,
      // server menjawab 413 dan layar menampilkan pesannya.
      final bytes = await File(file.path).length();
      return KlPickedPhoto(path: file.path, bytes: bytes);
    } on PlatformException catch (e) {
      if (e.code.contains('access_denied') || e.code.contains('denied')) {
        return KlPhotoDenied(source);
      }
      rethrow;
    }
  }
}

/// Dua tombol foto (pola P3): **Ambil Foto** (utama) · **Galeri** (bergaris), 56 dp.
class KlPhotoButtons extends StatelessWidget {
  const KlPhotoButtons({
    super.key,
    required this.onPick,
    this.primaryCamera = true,
    this.longGalleryLabel = false,
    this.enabled = true,
    this.height = KlTapSize.button,
  });

  final ValueChanged<KlPhotoSource> onPick;

  /// False = kedua tombol bergaris (mis. foto tempat, opsional).
  final bool primaryCamera;

  /// "Pilih dari Galeri" (lembar) vs "Galeri" (berdampingan).
  final bool longGalleryLabel;
  final bool enabled;
  final double height;

  @override
  Widget build(BuildContext context) {
    final l10n = KlLocalizations.of(context);
    final camera = primaryCamera
        ? FilledButton.icon(
            onPressed: enabled ? () => onPick(KlPhotoSource.camera) : null,
            icon: const Icon(Icons.photo_camera_outlined),
            label: Text(l10n.photoTake),
            style: FilledButton.styleFrom(minimumSize: Size.fromHeight(height)),
          )
        : OutlinedButton.icon(
            onPressed: enabled ? () => onPick(KlPhotoSource.camera) : null,
            icon: const Icon(Icons.photo_camera_outlined),
            label: Text(l10n.photoTake),
            style: OutlinedButton.styleFrom(
              minimumSize: Size.fromHeight(height),
            ),
          );
    final gallery = OutlinedButton.icon(
      onPressed: enabled ? () => onPick(KlPhotoSource.gallery) : null,
      icon: const Icon(Icons.image_outlined),
      label: Text(longGalleryLabel ? l10n.photoGalleryLong : l10n.photoGallery),
      style: OutlinedButton.styleFrom(minimumSize: Size.fromHeight(height)),
    );
    if (longGalleryLabel) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [camera, const SizedBox(height: 10), gallery],
      );
    }
    return Row(
      children: [
        Expanded(child: camera),
        const SizedBox(width: KlSpacing.betweenButtons),
        Expanded(child: gallery),
      ],
    );
  }
}
