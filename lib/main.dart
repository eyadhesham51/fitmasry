import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/app_state.dart';
import 'core/theme.dart';
import 'routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final state = await AppState.load();
  runApp(AppScope(state: state, child: const FitMasryApp()));
}

class FitMasryApp extends StatelessWidget {
  const FitMasryApp({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    return MaterialApp(
      title: 'FitMasry',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      // Switching locale to Arabic flips the whole app to RTL automatically.
      locale: app.locale,
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      initialRoute: Routes.welcome,
      routes: appRoutes,
      onUnknownRoute: unknownRoute,
      builder: appFrame,
    );
  }
}

/// The app is designed for phones. On a wide screen (Chrome, desktop, tablet)
/// it is shown as a centered phone-width column so nothing stretches.
const double maxAppWidth = 480;

Widget appFrame(BuildContext context, Widget? child) {
  final media = MediaQuery.of(context);
  if (media.size.width <= maxAppWidth) return child ?? const SizedBox();
  return ColoredBox(
    color: const Color(0xFFE9ECF1),
    child: Center(
      child: Container(
        width: maxAppWidth,
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Color(0x1A0F1B2D), blurRadius: 24)],
        ),
        child: MediaQuery(
          data: media.copyWith(size: Size(maxAppWidth, media.size.height)),
          child: child ?? const SizedBox(),
        ),
      ),
    ),
  );
}
