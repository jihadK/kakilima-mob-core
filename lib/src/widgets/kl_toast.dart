import 'package:material_ui/material_ui.dart';

import '../theme/kl_theme_extensions.dart';

/// Toast gelap (ink) di atas navigasi bawah, 3 detik (DESIGN_SYSTEM §6 Toast).
/// Menggantikan toast yang sedang tampil.
void showKlToast(
  BuildContext context,
  String text, {
  IconData? icon,
  Duration duration = const Duration(seconds: 3),
}) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return;
  final kl = KlColors.of(context);
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        duration: duration,
        content: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, color: kl.onInk, size: 22),
              const SizedBox(width: 10),
            ],
            Expanded(child: Text(text)),
          ],
        ),
      ),
    );
}
