import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../routes.dart';
import '../coaching/human_coaching_screen.dart' show RadioDot;
import 'nutrition_plan_screen.dart';

const _dietMeals = [
  Meal('Breakfast', 'Ful medames, 2 eggs, baladi bread', 480, gold: true),
  Meal('Lunch', 'Grilled chicken, rice, salad', 620),
  Meal('Snack', 'Greek yogurt with oats', 260, gold: true),
  Meal('Dinner', 'Light koshari with grilled chicken', 740),
];

/// 22 Diet plan: week strip, goal summary, meals.
class DietPlanScreen extends StatefulWidget {
  const DietPlanScreen({super.key});

  @override
  State<DietPlanScreen> createState() => _DietPlanScreenState();
}

class _DietPlanScreenState extends State<DietPlanScreen> {
  int _day = 0;
  static const _names = ['Sat', 'Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri'];
  static const _dates = ['31', '1', '2', '3', '4', '5', '6'];

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      header: Row(
        children: [
          const BackChevron(),
          Expanded(
            child: Text('Your diet plan'.tr(context), style: AppText.h1),
          ),
          Material(
            color: AppColors.primarySoft,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => Navigator.pushNamed(context, Routes.ramadanPlan),
              child: const SizedBox(
                width: 40,
                height: 40,
                child: Center(
                  child: AppIcon('moon', size: 20, color: AppColors.primary),
                ),
              ),
            ),
          ),
        ],
      ),
      bottom: PrimaryButton(
        'Ask the diet assistant',
        icon: 'sparkles',
        onPressed: () => Navigator.pushNamed(context, Routes.dietChat),
      ),
      children: [
        Row(
          children: [
            for (var i = 0; i < 7; i++)
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _day = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: i == _day ? AppColors.navy : AppColors.card,
                      borderRadius: BorderRadius.circular(14),
                      border: i == _day
                          ? null
                          : Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        Text(
                          _names[i].tr(context),
                          style: AppText.caption.copyWith(
                            fontSize: 11,
                            color: i == _day
                                ? AppColors.navySoft
                                : AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          _dates[i],
                          style: AppText.label.copyWith(
                            color: i == _day
                                ? AppColors.onDark
                                : AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            borderRadius: BorderRadius.circular(20),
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
                          'Goal: lose fat'.tr(context),
                          style: AppText.caption,
                        ),
                        Text('2,100 kcal / day'.tr(context), style: AppText.h1),
                      ],
                    ),
                  ),
                  const IconCircle(
                    'flame',
                    size: 40,
                    iconSize: 20,
                    bg: AppColors.primary,
                    fg: AppColors.onDark,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const MacroSplitBar(protein: 31, carbs: 43, fat: 26),
              const SizedBox(height: 10),
              Wrap(
                spacing: 14,
                children: [
                  _legend(context, AppColors.protein, 'Protein 165 g'),
                  _legend(context, AppColors.carbs, 'Carbs 225 g'),
                  _legend(context, AppColors.fat, 'Fat 62 g'),
                ],
              ),
            ],
          ),
        ),
        for (final m in _dietMeals)
          MealCard(
            meal: m,
            onTap: () =>
                Navigator.pushNamed(context, Routes.mealDetail, arguments: m),
          ),
      ],
    );
  }

  Widget _legend(BuildContext context, Color c, String label) => Row(
    mainAxisSize: MainAxisSize.min,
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

/// Three-segment macro bar.
class MacroSplitBar extends StatelessWidget {
  const MacroSplitBar({
    super.key,
    required this.protein,
    required this.carbs,
    required this.fat,
  });
  final int protein, carbs, fat;

  @override
  Widget build(BuildContext context) {
    Widget seg(Color c, int f) => Expanded(
      flex: f,
      child: Container(
        height: 10,
        decoration: BoxDecoration(
          color: c,
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
    return Row(
      children: [
        seg(AppColors.protein, protein),
        const SizedBox(width: 4),
        seg(AppColors.carbs, carbs),
        const SizedBox(width: 4),
        seg(AppColors.fat, fat),
      ],
    );
  }
}

/// 23 Meal detail: macros and ingredients.
class MealDetailScreen extends StatelessWidget {
  const MealDetailScreen({super.key});

  static const _ingredients = [
    ('Ful medames', '1 small bowl (200 g)'),
    ('Boiled eggs', '2 eggs (100 g)'),
    ('Baladi bread', '½ loaf (45 g)'),
    ('Olive oil', '1 tsp (5 g)'),
  ];

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      header: const TitleBar('Breakfast'),
      bottom: Row(
        children: [
          Expanded(
            child: SecondaryButton(
              'Swap',
              icon: 'swap',
              onPressed: () => Navigator.pushNamed(context, Routes.swapMeal),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: PrimaryButton(
              'Mark as eaten',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Added to today’s log'.tr(context))),
                );
                Navigator.maybePop(context);
              },
            ),
          ),
        ],
      ),
      children: [
        const FoodHero(height: 110),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ful medames bowl'.tr(context), style: AppText.h1),
            Text('1 serving · prep 10 min'.tr(context), style: AppText.caption),
          ],
        ),
        const Row(
          children: [
            Expanded(
              child: MacroTile(
                color: AppColors.primary,
                label: 'Kcal',
                value: '480',
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: MacroTile(
                color: AppColors.protein,
                label: 'Protein',
                value: '32 g',
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: MacroTile(
                color: AppColors.carbs,
                label: 'Carbs',
                value: '52 g',
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: MacroTile(
                color: AppColors.fat,
                label: 'Fat',
                value: '16 g',
              ),
            ),
          ],
        ),
        Text('Ingredients'.tr(context), style: AppText.h2),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Column(
            children: [
              for (var i = 0; i < _ingredients.length; i++) ...[
                if (i > 0) const Divider(height: 1, color: AppColors.border),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          _ingredients[i].$1.tr(context),
                          style: AppText.body.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      Text(
                        _ingredients[i].$2.tr(context),
                        style: AppText.caption,
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// 24 Swap meal: same-calorie alternatives.
class SwapMealScreen extends StatefulWidget {
  const SwapMealScreen({super.key});

  @override
  State<SwapMealScreen> createState() => _SwapMealScreenState();
}

class _SwapMealScreenState extends State<SwapMealScreen> {
  int _sel = 0;
  static const _alts = [
    (
      'Baked ta’meya, tahini salad and bread',
      '470 kcal · 30 g protein',
      '-10 kcal',
    ),
    (
      'Eggs with white cheese and cucumber',
      '450 kcal · 34 g protein',
      '-30 kcal',
    ),
    ('Oats with milk, banana and honey', '490 kcal · 22 g protein', '+10 kcal'),
  ];

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      gap: 12,
      header: const TitleBar('Swap breakfast'),
      bottom: PrimaryButton(
        'Swap meal',
        onPressed: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Meal swapped'.tr(context))));
          Navigator.maybePop(context);
        },
      ),
      children: [
        Text(
          'Same calories and protein, different food.'.tr(context),
          style: AppText.body,
        ),
        for (var i = 0; i < _alts.length; i++)
          AppCard(
            onTap: () => setState(() => _sel = i),
            padding: const EdgeInsets.all(14),
            color: i == _sel ? AppColors.primarySoft : AppColors.card,
            borderColor: i == _sel ? AppColors.primary : AppColors.border,
            borderWidth: i == _sel ? 2 : 1,
            child: Row(
              children: [
                RadioDot(selected: i == _sel),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _alts[i].$1.tr(context),
                        style: AppText.bodyLarge.copyWith(fontSize: 15),
                      ),
                      Text(_alts[i].$2.tr(context), style: AppText.caption),
                    ],
                  ),
                ),
                Text(
                  _alts[i].$3.tr(context),
                  style: AppText.label.copyWith(
                    color: _alts[i].$3.startsWith('-')
                        ? AppColors.success
                        : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        AppCard(
          onTap: () => Navigator.pushNamed(context, Routes.dietChat),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              const AppIcon('sparkles', size: 20, color: AppColors.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Ask the AI assistant for more ideas'.tr(context),
                  style: AppText.label.copyWith(color: AppColors.primary),
                ),
              ),
              const AppIcon('chevR', size: 20, color: AppColors.primary),
            ],
          ),
        ),
      ],
    );
  }
}

/// 26 Ramadan plan: iftar / taraweeh / suhoor meals.
class RamadanPlanScreen extends StatelessWidget {
  const RamadanPlanScreen({super.key});

  static const _meals = [
    (
      '6:00 PM',
      'Iftar',
      'Dates, lentil soup, grilled chicken, rice and salad',
      920,
    ),
    ('9:30 PM', 'After taraweeh', 'Greek yogurt, nuts and fruit', 520),
    ('3:15 AM', 'Suhoor', 'Ful medames, eggs, oats and cucumber', 660),
  ];

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    return ScreenScaffold(
      gap: 12,
      header: const TitleBar('Ramadan plan'),
      children: [
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const IconCircle('moon', size: 44, iconSize: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ramadan mode'.tr(context), style: AppText.bodyLarge),
                    Text(
                      'Meals shifted to iftar and suhoor'.tr(context),
                      style: AppText.caption,
                    ),
                  ],
                ),
              ),
              AppSwitch(
                value: app.ramadanMode,
                onChanged: (v) {
                  if (v) {
                    app.update(() => app.ramadanMode = true);
                  } else {
                    Navigator.pushReplacementNamed(
                      context,
                      Routes.ramadanEnded,
                    );
                  }
                },
              ),
            ],
          ),
        ),
        for (final m in _meals)
          AppCard(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Column(
                  children: [
                    const IconCircle('clock', size: 44, iconSize: 22),
                    const SizedBox(height: 4),
                    Text(
                      m.$1.tr(context),
                      style: AppText.caption.copyWith(fontSize: 11),
                    ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m.$2.tr(context), style: AppText.bodyLarge),
                      Text(m.$3.tr(context), style: AppText.caption),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Text('${m.$4}', style: AppText.h2),
                    Text('kcal'.tr(context), style: AppText.caption),
                  ],
                ),
              ],
            ),
          ),
        const TipRow(
          icon: 'droplet',
          text: 'Drink 2.5 L of water between iftar and suhoor',
        ),
        const TipRow(
          icon: 'dumbbell',
          text: 'Best time to train: 1–2 hours after iftar',
        ),
      ],
    );
  }
}

/// Soft tip row with icon.
class TipRow extends StatelessWidget {
  const TipRow({
    super.key,
    required this.icon,
    required this.text,
    this.bg = AppColors.goldSoft,
  });
  final String icon;
  final String text;
  final Color bg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          AppIcon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text.tr(context),
              style: AppText.caption.copyWith(color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

/// Pill switch (52x30) matching the Figma toggle.
class AppSwitch extends StatelessWidget {
  const AppSwitch({super.key, required this.value, required this.onChanged});
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 52,
        height: 30,
        padding: const EdgeInsets.all(3),
        alignment: value
            ? AlignmentDirectional.centerEnd
            : AlignmentDirectional.centerStart,
        decoration: BoxDecoration(
          color: value ? AppColors.primary : AppColors.border,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Container(
          width: 24,
          height: 24,
          decoration: const BoxDecoration(
            color: AppColors.card,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

/// 51 Ramadan starts.
class RamadanStartsScreen extends StatefulWidget {
  const RamadanStartsScreen({super.key});

  @override
  State<RamadanStartsScreen> createState() => _RamadanStartsScreenState();
}

class _RamadanStartsScreenState extends State<RamadanStartsScreen> {
  bool _autoOn = true, _autoOff = true;

  @override
  Widget build(BuildContext context) {
    final app = AppScope.read(context);
    return ScreenScaffold(
      gap: 12,
      header: const TitleBar('Ramadan mode'),
      bottom: PrimaryButton(
        'Switch to Ramadan plan',
        onPressed: () {
          app.update(() => app.ramadanMode = true);
          Navigator.pushReplacementNamed(context, Routes.ramadanPlan);
        },
      ),
      children: [
        AppCard(
          color: AppColors.navy,
          borderColor: null,
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const IconCircle(
                'moon',
                size: 44,
                iconSize: 22,
                bg: AppColors.primary,
                fg: AppColors.onDark,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ramadan starts in 3 days'.tr(context),
                      style: AppText.bodyLarge.copyWith(
                        color: AppColors.onDark,
                      ),
                    ),
                    Text(
                      'We can switch your plan to iftar and suhoor.'.tr(
                        context,
                      ),
                      style: AppText.caption.copyWith(
                        color: AppColors.navySoft,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        AppCard(
          onTap: () {},
          child: Row(
            children: [
              const IconCircle('globe', size: 40, iconSize: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Cairo'.tr(context), style: AppText.bodyLarge),
                    Text(
                      'Iftar 6:00 PM · Suhoor 3:15 AM'.tr(context),
                      style: AppText.caption,
                    ),
                  ],
                ),
              ),
              const AppIcon('chevR', size: 20, color: AppColors.textSecondary),
            ],
          ),
        ),
        Text('What will change'.tr(context), style: AppText.h2),
        const TipRow(
          icon: 'utensils',
          text: 'Meals move to iftar, after taraweeh and suhoor',
        ),
        const TipRow(
          icon: 'dumbbell',
          text: 'Workouts shorten to 30–40 min, after iftar',
        ),
        const TipRow(
          icon: 'droplet',
          text: 'Water reminders spread between iftar and suhoor',
        ),
        _SwitchLine(
          label: 'Turn on automatically when Ramadan starts',
          value: _autoOn,
          onChanged: (v) => setState(() => _autoOn = v),
        ),
        _SwitchLine(
          label: 'Back to regular plan after Eid',
          value: _autoOff,
          onChanged: (v) => setState(() => _autoOff = v),
        ),
      ],
    );
  }
}

class _SwitchLine extends StatelessWidget {
  const _SwitchLine({
    required this.label,
    required this.value,
    required this.onChanged,
  });
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label.tr(context),
              style: AppText.body.copyWith(color: AppColors.textPrimary),
            ),
          ),
          AppSwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

/// 52 Ramadan ended (Eid).
class RamadanEndedScreen extends StatelessWidget {
  const RamadanEndedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.read(context);
    return ScreenScaffold(
      gap: 12,
      header: Text('Eid Mubarak'.tr(context), style: AppText.h2),
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrimaryButton(
            'Start easing back',
            onPressed: () {
              app.update(() => app.ramadanMode = false);
              Navigator.pushNamedAndRemoveUntil(
                context,
                Routes.home,
                (_) => false,
              );
            },
          ),
          const SizedBox(height: 10),
          SecondaryButton(
            'Go straight to my full plan',
            onPressed: () {
              app.update(() => app.ramadanMode = false);
              Navigator.pushNamedAndRemoveUntil(
                context,
                Routes.home,
                (_) => false,
              );
            },
          ),
        ],
      ),
      children: [
        AppCard(
          color: AppColors.goldSoft,
          borderColor: null,
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const IconCircle(
                'star',
                size: 44,
                iconSize: 22,
                bg: AppColors.gold,
                fg: AppColors.onDark,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back, Ahmed'.tr(context),
                      style: AppText.bodyLarge,
                    ),
                    Text(
                      'Ramadan mode is now off.'.tr(context),
                      style: AppText.caption,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Text('Ease back in over 2 weeks'.tr(context), style: AppText.h2),
        for (final w in const [
          ('W1', 'Week 1', 'Meals back to 4 a day, lighter workouts'),
          ('W2', 'Week 2', 'Your full regular program returns'),
        ])
          AppCard(
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.primarySoft,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    w.$1,
                    style: AppText.label.copyWith(color: AppColors.primary),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(w.$2.tr(context), style: AppText.bodyLarge),
                      Text(w.$3.tr(context), style: AppText.caption),
                    ],
                  ),
                ),
              ],
            ),
          ),
        const TipRow(
          icon: 'bed',
          text: 'Sleep and meals are often off after Eid. That’s normal.',
        ),
      ],
    );
  }
}
