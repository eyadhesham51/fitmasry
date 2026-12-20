import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';

/// 02 Goal: pick build muscle / lose fat and review body stats.
class GoalScreen extends StatelessWidget {
  const GoalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    return ScreenScaffold(
      gap: 20,
      header: const StepHeader(step: 1, total: 4),
      bottom: PrimaryButton(
        'Continue',
        onPressed: () => Navigator.maybePop(context),
      ),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('What’s your goal?'.tr(context), style: AppText.h1),
            const SizedBox(height: 20),
            Text(
              'We’ll build your workouts and Egyptian meal plan around it.'.tr(
                context,
              ),
              style: AppText.body,
            ),
          ],
        ),
        GoalCard(
          icon: 'dumbbell',
          title: 'Build muscle',
          subtitle: 'Calorie surplus, heavy lifting, high protein',
          selected: app.goal == 'build',
          onTap: () => app.update(() => app.goal = 'build'),
        ),
        GoalCard(
          icon: 'down',
          title: 'Lose fat',
          subtitle: 'Calorie deficit, cardio mix, filling meals',
          selected: app.goal == 'lose',
          onTap: () => app.update(() => app.goal = 'lose'),
        ),
        Text('Your body stats'.tr(context), style: AppText.h2),
        const Row(
          children: [
            Expanded(
              child: StatTile(label: 'Height', value: '175 cm'),
            ),
            SizedBox(width: 12),
            Expanded(
              child: StatTile(label: 'Weight', value: '82 kg'),
            ),
            SizedBox(width: 12),
            Expanded(
              child: StatTile(label: 'Age', value: '24 yrs'),
            ),
          ],
        ),
      ],
    );
  }
}

/// Large selectable goal card.
class GoalCard extends StatelessWidget {
  const GoalCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });
  final String icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(20),
      color: selected ? AppColors.primarySoft : AppColors.card,
      borderColor: selected ? AppColors.primary : AppColors.border,
      borderWidth: 2,
      child: Row(
        children: [
          IconCircle(
            icon,
            size: 56,
            iconSize: 28,
            bg: selected ? AppColors.primary : AppColors.navySoft,
            fg: selected ? AppColors.onDark : AppColors.textPrimary,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title.tr(context), style: AppText.h2),
                const SizedBox(height: 2),
                Text(subtitle.tr(context), style: AppText.caption),
              ],
            ),
          ),
          if (selected) ...[
            const SizedBox(width: 16),
            const IconCircle(
              'check',
              size: 26,
              iconSize: 16,
              bg: AppColors.primary,
              fg: AppColors.onDark,
            ),
          ],
        ],
      ),
    );
  }
}

/// Small stat box: caption label + H2 value.
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
  });
  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.tr(context), style: AppText.caption),
          const SizedBox(height: 2),
          Text(
            value.tr(context),
            style: AppText.h2.copyWith(color: valueColor),
          ),
        ],
      ),
    );
  }
}
