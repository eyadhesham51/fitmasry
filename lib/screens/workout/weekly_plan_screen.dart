import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../routes.dart';

class PlanDay {
  const PlanDay(this.day, this.title, this.meta, this.exercises);
  final String day;
  final String title;
  final String meta;
  final List<(String, String)> exercises;
}

const planDays = [
  PlanDay('Sat', 'Chest & Triceps', '6 exercises · 55 min', [
    ('Barbell bench press', '4 × 8'),
    ('Incline dumbbell press', '3 × 10'),
    ('Cable fly', '3 × 12'),
  ]),
  PlanDay('Mon', 'Back & Biceps', '6 exercises · 50 min', [
    ('Lat pulldown', '4 × 10'),
    ('Barbell row', '4 × 8'),
    ('Dumbbell curl', '3 × 12'),
  ]),
  PlanDay('Wed', 'Legs & Core', '7 exercises · 60 min', [
    ('Back squat', '4 × 8'),
    ('Romanian deadlift', '3 × 10'),
    ('Plank', '3 × 45s'),
  ]),
  PlanDay('Thu', 'Shoulders & Arms', '6 exercises · 45 min', [
    ('Overhead press', '4 × 8'),
    ('Lateral raise', '3 × 15'),
    ('Triceps pushdown', '3 × 12'),
  ]),
];

/// 05 Weekly workout plan: expandable day cards.
class WeeklyPlanScreen extends StatefulWidget {
  const WeeklyPlanScreen({super.key});

  @override
  State<WeeklyPlanScreen> createState() => _WeeklyPlanScreenState();
}

class _WeeklyPlanScreenState extends State<WeeklyPlanScreen> {
  int _open = 0;

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      gap: 12,
      bottom: PrimaryButton(
        'Start today’s workout',
        onPressed: () => Navigator.pushNamed(context, Routes.activeWorkout),
      ),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                InkResponse(
                  onTap: () => Navigator.maybePop(context),
                  child: const AppIcon('chevL', size: 24),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Your weekly plan'.tr(context),
                    style: AppText.h1,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Intermediate · 4 days · Full gym'.tr(context),
              style: AppText.caption,
            ),
          ],
        ),
        for (var i = 0; i < planDays.length; i++)
          i == _open
              ? _ExpandedDay(
                  day: planDays[i],
                  onTap: () => Navigator.pushNamed(context, Routes.workoutDay),
                )
              : _DayRow(
                  day: planDays[i],
                  onTap: () => setState(() => _open = i),
                ),
      ],
    );
  }
}

class _DayBadge extends StatelessWidget {
  const _DayBadge(this.label, {required this.active});
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: active ? AppColors.primary : AppColors.navySoft,
        shape: BoxShape.circle,
      ),
      child: Text(
        label.tr(context),
        style: AppText.label.copyWith(
          color: active ? AppColors.onDark : AppColors.textPrimary,
        ),
      ),
    );
  }
}

class _ExpandedDay extends StatelessWidget {
  const _ExpandedDay({required this.day, required this.onTap});
  final PlanDay day;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      borderColor: AppColors.primary,
      borderWidth: 2,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                _DayBadge(day.day, active: true),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(day.title.tr(context), style: AppText.h2),
                      Text(day.meta.tr(context), style: AppText.caption),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.border),
          for (final e in day.exercises)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  const IconCircle('dumbbell', size: 32, iconSize: 16),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      e.$1.tr(context),
                      style: AppText.body.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  Text(
                    e.$2.tr(context),
                    style: AppText.label.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _DayRow extends StatelessWidget {
  const _DayRow({required this.day, required this.onTap});
  final PlanDay day;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          _DayBadge(day.day, active: false),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(day.title.tr(context), style: AppText.bodyLarge),
                Text(day.meta.tr(context), style: AppText.caption),
              ],
            ),
          ),
          const AppIcon('chevR', size: 20, color: AppColors.textSecondary),
        ],
      ),
    );
  }
}
