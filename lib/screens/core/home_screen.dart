import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../routes.dart';
import 'main_shell.dart';

/// 03 Home: greeting, calories card, today's plan, quick actions.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
        children: [
          Row(
            children: [
              const LetterAvatar('A'),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Good morning'.tr(context), style: AppText.caption),
                    Text('Ahmed'.tr(context), style: AppText.h2),
                  ],
                ),
              ),
              Material(
                color: AppColors.card,
                shape: const CircleBorder(
                  side: BorderSide(color: AppColors.border),
                ),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => Navigator.pushNamed(context, Routes.reminders),
                  child: const SizedBox(
                    width: 44,
                    height: 44,
                    child: Center(child: AppIcon('bell', size: 22)),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const CaloriesCard(),
          const SizedBox(height: 16),
          Text('Today’s plan'.tr(context), style: AppText.h2),
          const SizedBox(height: 16),
          RowCard(
            icon: 'dumbbell',
            title: 'Push Day: Chest & Triceps',
            subtitle: '55 min · 6 exercises',
            onTap: () => Navigator.pushNamed(context, Routes.workoutDay),
          ),
          const SizedBox(height: 16),
          RowCard(
            icon: 'utensils',
            iconBg: AppColors.goldSoft,
            title: 'Lunch: Koshari bowl',
            subtitle: '520 kcal · 16 g protein',
            onTap: () => Navigator.pushNamed(context, Routes.foodDetail),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _QuickAction(
                  icon: 'sparkles',
                  label: 'Generate workout',
                  onTap: () => MainShell.of(context)?.goTo(1),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _QuickAction(
                  icon: 'utensils',
                  label: 'Meal plan',
                  onTap: () => MainShell.of(context)?.goTo(2),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _QuickAction(
                  icon: 'message',
                  label: 'Ask a coach',
                  onTap: () =>
                      Navigator.pushNamed(context, Routes.coachingIntro),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          RowCard(
            icon: 'trend',
            title: 'Your progress',
            subtitle: 'Weight, body fat and photos',
            onTap: () => Navigator.pushNamed(context, Routes.progress),
          ),
        ],
      ),
    );
  }
}

/// Navy calories card with macro breakdown. Opens Today's log.
class CaloriesCard extends StatelessWidget {
  const CaloriesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: AppColors.navy,
      borderColor: null,
      radius: 24,
      padding: const EdgeInsets.all(20),
      onTap: () => Navigator.pushNamed(context, Routes.todaysLog),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Calories today'.tr(context),
                      style: AppText.caption.copyWith(
                        color: AppColors.navySoft,
                      ),
                    ),
                    Text(
                      '1,450 / 2,300 kcal'.tr(context),
                      style: AppText.h1.copyWith(color: AppColors.onDark),
                    ),
                  ],
                ),
              ),
              const IconCircle(
                'flame',
                size: 44,
                iconSize: 22,
                bg: AppColors.primary,
                fg: AppColors.onDark,
              ),
            ],
          ),
          const SizedBox(height: 14),
          const PillProgress(0.63, track: AppColors.textSecondary),
          const SizedBox(height: 14),
          const Row(
            children: [
              Expanded(
                child: _Macro(
                  color: AppColors.protein,
                  label: 'Protein',
                  value: '98 / 160 g',
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _Macro(
                  color: AppColors.carbs,
                  label: 'Carbs',
                  value: '165 / 260 g',
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _Macro(
                  color: AppColors.fat,
                  label: 'Fat',
                  value: '42 / 70 g',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Macro extends StatelessWidget {
  const _Macro({required this.color, required this.label, required this.value});
  final Color color;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label.tr(context),
                style: AppText.caption.copyWith(color: AppColors.navySoft),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          value.tr(context),
          style: AppText.label.copyWith(color: AppColors.onDark),
        ),
      ],
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final String icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: 16,
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
      child: Column(
        children: [
          IconCircle(icon, size: 40, iconSize: 20),
          const SizedBox(height: 8),
          Text(
            label.tr(context),
            style: AppText.caption.copyWith(color: AppColors.textPrimary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
