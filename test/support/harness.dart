import 'package:flutter_test/flutter_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:kakilima_core/kakilima_core.dart';
import 'package:material_ui/material_ui.dart';

/// MaterialApp minimal dengan tema & l10n core.
Widget harness(Widget child, {bool merchant = false}) => MaterialApp(
  theme: merchant ? KlTheme.merchant() : KlTheme.buyer(),
  locale: const Locale('id'),
  supportedLocales: KlLocalizations.supportedLocales,
  localizationsDelegates: const [
    KlLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  home: child,
);

/// Ukuran layar HP Android umum (412 x 915 dp) agar tata letak mirip mockup.
void usePhoneSize(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 1080 / 412;
  addTearDown(tester.view.reset);
}
