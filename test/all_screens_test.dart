import 'package:fitmasry/core/app_state.dart';
import 'package:fitmasry/core/theme.dart';
import 'package:fitmasry/main.dart' show appFrame;
import 'package:fitmasry/routes.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Opens every screen in English and Arabic on a tiny phone, the Small Phone
/// emulator, a regular phone and a wide Chrome window, and fails on any
/// layout overflow or exception.
void main() {
  const sizes = {
    'tiny 320x568': Size(320, 568),
    'small phone 360x640': Size(360, 640),
    'phone 390x844': Size(390, 844),
    'chrome 1280x720': Size(1280, 720),
  };
  for (final entry in sizes.entries) {
    for (final lang in ['en', 'ar']) {
      for (final route in appRoutes.keys) {
        if (route == Routes.buildingPlan) continue; // auto-navigates on a timer
        testWidgets('$route renders in $lang on ${entry.key}', (tester) async {
          tester.view.physicalSize = entry.value;
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);
          SharedPreferences.setMockInitialValues({'lang': lang});
          final state = await AppState.load();
          await tester.pumpWidget(
            AppScope(
              state: state,
              child: Builder(
                builder: (context) => MaterialApp(
                  theme: buildTheme(),
                  locale: AppScope.of(context).locale,
                  supportedLocales: const [Locale('en'), Locale('ar')],
                  localizationsDelegates: GlobalMaterialLocalizations.delegates,
                  initialRoute: route,
                  routes: appRoutes,
                  onUnknownRoute: unknownRoute,
                  builder: appFrame,
                ),
              ),
            ),
          );
          await tester.pump(const Duration(milliseconds: 300));
          expect(tester.takeException(), isNull);
        });
      }
    }
  }
}
