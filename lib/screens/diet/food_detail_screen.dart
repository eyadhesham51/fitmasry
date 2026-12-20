import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import 'nutrition_plan_screen.dart';

/// 07 Food detail: macros and goal tips for a dish.
class FoodDetailScreen extends StatelessWidget {
  const FoodDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      header: const TitleBar('Food details'),
      bottom: PrimaryButton(
        'Add to today’s meals',
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Added to today’s meals'.tr(context))),
          );
          Navigator.maybePop(context);
        },
      ),
      children: [
        const FoodHero(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Koshari'.tr(context), style: AppText.h1),
            Text('1 bowl · 350 g'.tr(context), style: AppText.caption),
          ],
        ),
        const Row(
          children: [
            Expanded(
              child: MacroTile(
                color: AppColors.primary,
                label: 'Kcal',
                value: '520',
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: MacroTile(
                color: AppColors.protein,
                label: 'Protein',
                value: '16 g',
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: MacroTile(
                color: AppColors.carbs,
                label: 'Carbs',
                value: '90 g',
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: MacroTile(
                color: AppColors.fat,
                label: 'Fat',
                value: '10 g',
              ),
            ),
          ],
        ),
        Text('Make it fit your goal'.tr(context), style: AppText.h2),
        const AppCard(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(
            children: [
              CheckLine('Add grilled chicken for about +30 g protein'),
              CheckLine('Go lighter on fried onions to save ~80 kcal'),
              CheckLine('Add extra chickpeas for more fiber'),
            ],
          ),
        ),
      ],
    );
  }
}
