import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../coaching/human_coaching_screen.dart';
import '../diet/nutrition_plan_screen.dart';
import '../workout/workout_generator_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

/// Bottom tab shell (TabBar/EN and TabBar/AR from Figma).
class MainShell extends StatefulWidget {
  const MainShell({super.key, this.initialTab = 0});
  final int initialTab;

  static MainShellState? of(BuildContext context) =>
      context.findAncestorStateOfType<MainShellState>();

  @override
  State<MainShell> createState() => MainShellState();
}

class MainShellState extends State<MainShell> {
  late int _index = widget.initialTab;

  void goTo(int tab) => setState(() => _index = tab);

  static const _tabs = [
    ('home', 'Home'),
    ('dumbbell', 'Workouts'),
    ('utensils', 'Nutrition'),
    ('message', 'Coach'),
    ('user', 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: const [
          HomeScreen(),
          WorkoutGeneratorScreen(),
          NutritionPlanScreen(),
          HumanCoachingScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.card,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  for (var i = 0; i < _tabs.length; i++)
                    Expanded(
                      child: InkResponse(
                        onTap: () => goTo(i),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppIcon(
                              _tabs[i].$1,
                              size: 24,
                              color: i == _index
                                  ? AppColors.primary
                                  : AppColors.textSecondary,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _tabs[i].$2.tr(context),
                              maxLines: 1,
                              softWrap: false,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.caption.copyWith(
                                color: i == _index
                                    ? AppColors.primary
                                    : AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
