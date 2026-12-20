import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/ar.dart';

/// App-wide state: language (EN/AR) plus the user's onboarding choices.
class AppState extends ChangeNotifier {
  AppState._(this._prefs) : _locale = Locale(_prefs.getString('lang') ?? 'en');

  static Future<AppState> load() async =>
      AppState._(await SharedPreferences.getInstance());

  final SharedPreferences _prefs;
  Locale _locale;

  Locale get locale => _locale;
  bool get isArabic => _locale.languageCode == 'ar';

  void setLanguage(String code) {
    if (code == _locale.languageCode) return;
    _locale = Locale(code);
    _prefs.setString('lang', code);
    notifyListeners();
  }

  void toggleLanguage() => setLanguage(isArabic ? 'en' : 'ar');

  // Onboarding / profile choices (kept in memory for now).
  String goal = 'build';
  bool ramadanMode = false;
  bool notifications = true;

  void update(VoidCallback change) {
    change();
    notifyListeners();
  }
}

/// Makes [AppState] available to the widget tree.
class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
    : super(notifier: state);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;

  static AppState read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<AppScope>()!.notifier!;
}

extension TrX on String {
  /// Translates an English UI string to the current language.
  /// The English text is the key; Arabic comes from [arabic].
  String tr(BuildContext context) {
    if (!AppScope.of(context).isArabic) return this;
    return arabic[this] ?? this;
  }
}
