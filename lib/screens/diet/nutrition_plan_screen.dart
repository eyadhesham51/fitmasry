import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../routes.dart';

class Meal {
  const Meal(this.slot, this.name, this.kcal, {this.gold = false});
  final String slot;
  final String name;
  final int kcal;
  final bool gold;
}

const todaysMeals = [
  Meal('Breakfast', 'Ful medames, 2 eggs, baladi bread', 520, gold: true),
  Meal('Lunch', 'Koshari with grilled chicken', 640),
  Meal('Snack', 'Baked ta’meya, tahini salad', 380, gold: true),
  Meal('Dinner', 'Grilled chicken, rice, green salad', 760),
];

/// 06 Nutrition plan (Nutrition tab root).
class NutritionPlanScreen extends StatelessWidget {
  const NutritionPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Nutrition plan'.tr(context), style: AppText.h1),
              ),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.border, width: 1.5),
                  backgroundColor: AppColors.card,
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
                onPressed: () => Navigator.pushNamed(context, Routes.swapMeal),
                child: Text('Swap meals'.tr(context), style: AppText.label),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const MacroTargetCard(),
          const SizedBox(height: 20),
          SectionTitle(
            'Today’s meals',
            trailing: TextButton(
              onPressed: () => Navigator.pushNamed(context, Routes.dietPlan),
              child: Text(
                'Diet plan'.tr(context),
                style: AppText.label.copyWith(color: AppColors.primary),
              ),
            ),
          ),
          const SizedBox(height: 8),
          for (final m in todaysMeals) ...[
            MealCard(
              meal: m,
              onTap: () => Navigator.pushNamed(context, Routes.foodDetail),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

/// Peach card with daily kcal target and macro split bar.
class MacroTargetCard extends StatelessWidget {
  const MacroTargetCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(24),
      ),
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
                      'Goal: Build muscle'.tr(context),
                      style: AppText.caption,
                    ),
                    Text('2,300 kcal / day'.tr(context), style: AppText.h1),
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
          Row(
            children: [
              _seg(AppColors.protein, 28),
              const SizedBox(width: 4),
              _seg(AppColors.carbs, 45),
              const SizedBox(width: 4),
              _seg(AppColors.fat, 27),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _legend(context, AppColors.protein, 'Protein 160 g'),
              _legend(context, AppColors.carbs, 'Carbs 260 g'),
              _legend(context, AppColors.fat, 'Fat 70 g'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _seg(Color c, int flex) => Expanded(
    flex: flex,
    child: Container(
      height: 10,
      decoration: BoxDecoration(
        color: c,
        borderRadius: BorderRadius.circular(999),
      ),
    ),
  );

  Widget _legend(BuildContext context, Color c, String label) => Row(
    children: [
      Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(color: c, shape: BoxShape.circle),
      ),
      const SizedBox(width: 6),
      Text(
        label.tr(context),
        style: AppText.caption.copyWith(color: AppColors.textPrimary),
      ),
    ],
  );
}

/// Meal row: utensils badge, slot, dish name, kcal.
class MealCard extends StatelessWidget {
  const MealCard({super.key, required this.meal, this.onTap, this.trailing});
  final Meal meal;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          IconCircle(
            'utensils',
            size: 48,
            iconSize: 24,
            bg: meal.gold ? AppColors.goldSoft : AppColors.primarySoft,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(meal.slot.tr(context), style: AppText.caption),
                Text(meal.name.tr(context), style: AppText.bodyLarge),
              ],
            ),
          ),
          const SizedBox(width: 8),
          trailing ??
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${meal.kcal}', style: AppText.h2),
                  Text('kcal'.tr(context), style: AppText.caption),
                ],
              ),
        ],
      ),
    );
  }
}

/// Small macro tile with colored dot (used on food / meal details).
class MacroTile extends StatelessWidget {
  const MacroTile({
    super.key,
    required this.color,
    required this.label,
    required this.value,
  });
  final Color color;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: 16,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Column(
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
                  style: AppText.caption,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(value.tr(context), style: AppText.h2),
        ],
      ),
    );
  }
}

/// Bullet with a green check badge.
class CheckLine extends StatelessWidget {
  const CheckLine(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const IconCircle(
            'check',
            size: 28,
            iconSize: 16,
            bg: AppColors.successSoft,
            fg: AppColors.success,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text.tr(context),
              style: AppText.body.copyWith(color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

/// Big soft illustration block with a centered icon.
class FoodHero extends StatelessWidget {
  const FoodHero({super.key, this.icon = 'utensils', this.height = 170});
  final String icon;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.goldSoft,
        borderRadius: BorderRadius.circular(24),
      ),
      child: AppIcon(icon, size: 56, color: AppColors.gold),
    );
  }
}
