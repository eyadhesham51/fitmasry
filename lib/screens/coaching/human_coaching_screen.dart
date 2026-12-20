import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../routes.dart';

class CoachPlan {
  const CoachPlan(this.name, this.desc, this.price, {this.popular = false});
  final String name;
  final String desc;
  final String price;
  final bool popular;
}

const coachPlans = [
  CoachPlan('Basic', 'Chat with your coach + monthly plan review', '399'),
  CoachPlan('Pro', 'Chat + weekly video check-in', '699', popular: true),
  CoachPlan('Elite', 'Daily follow-up, workout & meal tweaks', '1,199'),
];

/// 08 Human coaching (Coach tab root).
class HumanCoachingScreen extends StatefulWidget {
  const HumanCoachingScreen({super.key});

  @override
  State<HumanCoachingScreen> createState() => _HumanCoachingScreenState();
}

class _HumanCoachingScreenState extends State<HumanCoachingScreen> {
  int _selected = 1;

  @override
  Widget build(BuildContext context) {
    final plan = coachPlans[_selected];
    final ar = AppScope.of(context).isArabic;
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              children: [
                Text('Train with a real coach'.tr(context), style: AppText.h1),
                const SizedBox(height: 4),
                Text(
                  'Personal feedback, weekly check-ins, plans adjusted to you.'
                      .tr(context),
                  style: AppText.body,
                ),
                const SizedBox(height: 16),
                CoachBanner(
                  onTap: () => Navigator.pushNamed(context, Routes.coachList),
                ),
                const SizedBox(height: 20),
                Text('Choose your plan'.tr(context), style: AppText.h2),
                const SizedBox(height: 12),
                for (var i = 0; i < coachPlans.length; i++) ...[
                  PlanOption(
                    plan: coachPlans[i],
                    selected: i == _selected,
                    onTap: () => setState(() => _selected = i),
                  ),
                  const SizedBox(height: 12),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              children: [
                PrimaryButton(
                  ar
                      ? 'اشترك في ${plan.name.tr(context)}'
                      : 'Subscribe to ${plan.name}',
                  onPressed: () => Navigator.pushNamed(
                    context,
                    Routes.checkout,
                    arguments: _selected,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Cancel anytime. Billed monthly.'.tr(context),
                  style: AppText.caption,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Navy card featuring a coach.
class CoachBanner extends StatelessWidget {
  const CoachBanner({super.key, this.onTap});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      color: AppColors.navy,
      borderColor: null,
      radius: 20,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const LetterAvatar(
            'K',
            size: 56,
            bg: AppColors.primary,
            fg: AppColors.onDark,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Coach Karim Hassan'.tr(context),
                  style: AppText.h2.copyWith(color: AppColors.onDark),
                ),
                Text(
                  'Muscle building · 8 yrs experience'.tr(context),
                  style: AppText.caption.copyWith(color: AppColors.navySoft),
                ),
              ],
            ),
          ),
          const AppIcon('star', size: 16, color: AppColors.gold),
          const SizedBox(width: 4),
          Text('4.9', style: AppText.caption.copyWith(color: AppColors.onDark)),
        ],
      ),
    );
  }
}

/// Selectable subscription plan with radio, name, price.
class PlanOption extends StatelessWidget {
  const PlanOption({
    super.key,
    required this.plan,
    required this.selected,
    required this.onTap,
  });
  final CoachPlan plan;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      color: selected ? AppColors.primarySoft : AppColors.card,
      borderColor: selected ? AppColors.primary : AppColors.border,
      borderWidth: selected ? 2 : 1,
      child: Row(
        children: [
          RadioDot(selected: selected),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(plan.name.tr(context), style: AppText.h2),
                    if (plan.popular)
                      const Pill(
                        'Most popular',
                        bg: AppColors.goldSoft,
                        fg: AppColors.textPrimary,
                      ),
                  ],
                ),
                Text(plan.desc.tr(context), style: AppText.caption),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(plan.price, style: AppText.h2),
              Text('EGP / month'.tr(context), style: AppText.caption),
            ],
          ),
        ],
      ),
    );
  }
}

/// Round radio indicator (orange check when selected).
class RadioDot extends StatelessWidget {
  const RadioDot({super.key, required this.selected, this.size = 24});
  final bool selected;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : AppColors.card,
        shape: BoxShape.circle,
        border: selected ? null : Border.all(color: AppColors.border, width: 2),
      ),
      child: selected
          ? AppIcon('check', size: size * 0.62, color: AppColors.onDark)
          : null,
    );
  }
}
