import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../routes.dart';

/// 01 Welcome: brand, hero copy, language picker.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    return Scaffold(
      backgroundColor: AppColors.navy,
      body: Stack(
        children: [
          // Decoration circle, anchored to the trailing top corner.
          PositionedDirectional(
            end: -120,
            top: -90,
            child: Container(
              width: 320,
              height: 320,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
          ),
          SafeArea(
            // Scrolls on short screens; on tall ones the Spacer pushes the
            // buttons to the bottom like the design.
            child: LayoutBuilder(
              builder: (context, box) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: box.maxHeight),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const IconCircle(
                                'dumbbell',
                                size: 48,
                                iconSize: 26,
                                bg: AppColors.primary,
                                fg: AppColors.onDark,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'FitMasry'.tr(context),
                                style: AppText.h1.copyWith(
                                  color: AppColors.onDark,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 48),
                          Text(
                            'Eat Egyptian.\nTrain smart.'.tr(context),
                            style: AppText.display.copyWith(
                              color: AppColors.onDark,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'Workouts and nutrition plans built around koshari, ful, ta’meya and the food you actually eat.'
                                .tr(context),
                            style: AppText.bodyLarge.copyWith(
                              color: AppColors.navySoft,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'Choose your language'.tr(context),
                            style: AppText.label.copyWith(
                              color: AppColors.navySoft,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: _LangButton(
                                  label: 'English',
                                  selected: !app.isArabic,
                                  onTap: () => app.setLanguage('en'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _LangButton(
                                  label: 'العربية',
                                  selected: app.isArabic,
                                  onTap: () => app.setLanguage('ar'),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          PrimaryButton(
                            'Get started',
                            onPressed: () =>
                                Navigator.pushNamed(context, Routes.signUp),
                          ),
                          const SizedBox(height: 16),
                          Center(
                            child: TextButton(
                              onPressed: () =>
                                  Navigator.pushNamed(context, Routes.logIn),
                              child: Text(
                                'I already have an account'.tr(context),
                                style: AppText.label.copyWith(
                                  color: AppColors.onDark,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LangButton extends StatelessWidget {
  const _LangButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primary : Colors.transparent,
      shape: StadiumBorder(
        side: selected
            ? BorderSide.none
            : const BorderSide(color: AppColors.navySoft),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppIcon('globe', size: 20, color: AppColors.onDark),
              const SizedBox(width: 8),
              // Language names are shown in their own script, never translated.
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.label.copyWith(color: AppColors.onDark),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
