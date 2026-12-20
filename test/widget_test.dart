import 'package:fitmasry/core/app_state.dart';
import 'package:fitmasry/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Welcome screen switches to Arabic', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final state = await AppState.load();
    await tester.pumpWidget(AppScope(state: state, child: const FitMasryApp()));
    await tester.pump();
    expect(find.text('Get started'), findsOneWidget);
    state.setLanguage('ar');
    await tester.pump();
    expect(find.text('ابدأ الآن'), findsOneWidget);
  });
}
