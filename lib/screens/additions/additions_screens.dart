import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../routes.dart';
import '../coaching/human_coaching_screen.dart' show RadioDot;
import '../diet/diet_screens.dart' show AppSwitch;

class Food {
  const Food(
    this.name,
    this.portion,
    this.grams,
    this.kcal,
    this.protein,
    this.carbs,
    this.fat, {
    this.category = 'Egyptian Main Dishes',
    this.unit = 'plate',
  });
  final String name, portion, category, unit;
  final int grams, kcal;
  final double protein, carbs, fat;
}

const foods = [
  Food('Koshari', '1 medium plate · 350 g', 350, 560, 17.5, 101.5, 10.5),
  Food(
    'Ful medames',
    '1 plate · 200 g',
    200,
    240,
    15,
    32,
    6,
    category: 'Breakfast',
  ),
  Food(
    'Ta’meya (falafel)',
    '3 pieces · 60 g',
    60,
    180,
    6,
    15,
    11,
    category: 'Breakfast',
  ),
  Food(
    'Baladi bread',
    '1 small loaf · 90 g',
    90,
    239,
    8,
    49,
    1.5,
    category: 'Bread',
  ),
  Food(
    'Grilled kofta',
    '4 pieces · 120 g',
    120,
    300,
    24,
    3,
    21,
    category: 'Grills',
  ),
];

/// 44 Log food: search Egyptian foods.
class LogFoodScreen extends StatefulWidget {
  const LogFoodScreen({super.key});

  @override
  State<LogFoodScreen> createState() => _LogFoodScreenState();
}

class _LogFoodScreenState extends State<LogFoodScreen> {
  String _filter = 'All';
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final list = foods.where((f) {
      final okFilter = switch (_filter) {
        'Breakfast' => f.category == 'Breakfast',
        'Grills' => f.category == 'Grills',
        'Bread' => f.category == 'Bread',
        _ => true,
      };
      final okQ =
          _q.isEmpty ||
          f.name.toLowerCase().contains(_q.toLowerCase()) ||
          f.name.tr(context).contains(_q);
      return okFilter && okQ;
    }).toList();
    return ScreenScaffold(
      gap: 12,
      header: const TitleBar('Log food'),
      bottom: SecondaryButton(
        'Scan a barcode',
        icon: 'camera',
        onPressed: () {},
      ),
      children: [
        Container(
          height: 47,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: AppColors.border, width: 1.5),
          ),
          child: Row(
            children: [
              const AppIcon('search', size: 20, color: AppColors.textSecondary),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  onChanged: (v) => setState(() => _q = v),
                  style: AppText.body.copyWith(color: AppColors.textPrimary),
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    hintText: 'Search Egyptian foods…'.tr(context),
                    hintStyle: AppText.body,
                  ),
                ),
              ),
            ],
          ),
        ),
        ChipGroup(
          expand: false,
          options: const ['All', 'Breakfast', 'Grills', 'Bread'],
          selected: _filter,
          onChanged: (v) => setState(() => _filter = v),
        ),
        for (final f in list)
          AppCard(
            onTap: () =>
                Navigator.pushNamed(context, Routes.addPortion, arguments: f),
            child: Row(
              children: [
                const IconCircle(
                  'utensils',
                  size: 40,
                  iconSize: 20,
                  bg: AppColors.goldSoft,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(f.name.tr(context), style: AppText.bodyLarge),
                      Text(f.portion.tr(context), style: AppText.caption),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Text('${f.kcal}', style: AppText.h2),
                    Text('kcal'.tr(context), style: AppText.caption),
                  ],
                ),
                const SizedBox(width: 10),
                const IconCircle(
                  'plus',
                  size: 32,
                  iconSize: 16,
                  bg: AppColors.primary,
                  fg: AppColors.onDark,
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// 45 Add portion.
class AddPortionScreen extends StatefulWidget {
  const AddPortionScreen({super.key});

  @override
  State<AddPortionScreen> createState() => _AddPortionScreenState();
}

class _AddPortionScreenState extends State<AddPortionScreen> {
  double _qty = 1;
  String _slot = 'Lunch';

  @override
  Widget build(BuildContext context) {
    final f =
        (ModalRoute.of(context)?.settings.arguments as Food?) ?? foods.first;
    final ar = AppScope.of(context).isArabic;
    String n(double v) =>
        v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
    final g = (f.grams * _qty).round();
    return ScreenScaffold(
      gap: 14,
      header: const TitleBar('Add to log'),
      bottom: PrimaryButton(
        'Add to log',
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Added to today’s log'.tr(context))),
          );
          Navigator.pushReplacementNamed(context, Routes.todaysLog);
        },
      ),
      children: [
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const IconCircle(
                'utensils',
                size: 56,
                iconSize: 28,
                bg: AppColors.goldSoft,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(f.name.tr(context), style: AppText.h2),
                    Text(f.category.tr(context), style: AppText.caption),
                  ],
                ),
              ),
            ],
          ),
        ),
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Portion'.tr(context), style: AppText.label),
              const SizedBox(height: 12),
              Row(
                children: [
                  InkResponse(
                    onTap: _qty > 0.5
                        ? () => setState(() => _qty -= 0.5)
                        : null,
                    child: const IconCircle('minus', size: 44, iconSize: 22),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          ar
                              ? '${n(_qty)} × ${f.portion.tr(context).split(' · ').first}'
                              : '${n(_qty)} × ${f.portion.split(' · ').first}',
                          style: AppText.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                        Text(ar ? '$g جم' : '$g g', style: AppText.caption),
                      ],
                    ),
                  ),
                  InkResponse(
                    onTap: () => setState(() => _qty += 0.5),
                    child: const IconCircle('plus', size: 44, iconSize: 22),
                  ),
                ],
              ),
            ],
          ),
        ),
        AppCard(
          color: AppColors.navy,
          borderColor: null,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '${(f.kcal * _qty).round()}',
                    style: AppText.display.copyWith(color: AppColors.onDark),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'kcal'.tr(context),
                    style: AppText.body.copyWith(color: AppColors.navySoft),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 14,
                children: [
                  for (final m in [
                    (AppColors.protein, ar ? 'بروتين' : 'Protein', f.protein),
                    (AppColors.carbs, ar ? 'كربوهيدرات' : 'Carbs', f.carbs),
                    (AppColors.fat, ar ? 'دهون' : 'Fat', f.fat),
                  ])
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: m.$1,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${m.$2} ${n(m.$3 * _qty)} ${ar ? 'جم' : 'g'}',
                          style: AppText.caption.copyWith(
                            color: AppColors.navySoft,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
        Text('Add to'.tr(context), style: AppText.label.copyWith(fontSize: 15)),
        ChipGroup(
          expand: false,
          options: const ['Breakfast', 'Lunch', 'Snack', 'Dinner'],
          selected: _slot,
          onChanged: (v) => setState(() => _slot = v),
        ),
      ],
    );
  }
}

/// 46 Today's log: calories, water and meal slots.
class TodaysLogScreen extends StatefulWidget {
  const TodaysLogScreen({super.key});

  @override
  State<TodaysLogScreen> createState() => _TodaysLogScreenState();
}

class _TodaysLogScreenState extends State<TodaysLogScreen> {
  int _glasses = 6;

  @override
  Widget build(BuildContext context) {
    final ar = AppScope.of(context).isArabic;
    final liters = (_glasses * 0.25).toStringAsFixed(_glasses % 4 == 0 ? 0 : 1);
    return ScreenScaffold(
      gap: 12,
      header: const TitleBar('Today’s log'),
      bottom: PrimaryButton(
        'Log food',
        icon: 'plus',
        onPressed: () => Navigator.pushNamed(context, Routes.logFood),
      ),
      children: [
        AppCard(
          color: AppColors.navy,
          borderColor: null,
          radius: 24,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Calories today'.tr(context),
                style: AppText.caption.copyWith(color: AppColors.navySoft),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '1,371',
                    style: AppText.h1.copyWith(color: AppColors.onDark),
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      '/ 2,300 kcal · 929 left'.tr(context),
                      style: AppText.caption.copyWith(
                        color: AppColors.navySoft,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const PillProgress(0.6, track: AppColors.textSecondary),
              const SizedBox(height: 10),
              Wrap(
                spacing: 12,
                children: [
                  for (final m in const [
                    (AppColors.protein, 'Protein 59 / 160 g'),
                    (AppColors.carbs, 'Carbs 215 / 260 g'),
                    (AppColors.fat, 'Fat 33 / 70 g'),
                  ])
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: m.$1,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            m.$2.tr(context),
                            style: AppText.caption.copyWith(
                              color: AppColors.navySoft,
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
        AppCard(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              Row(
                children: [
                  const IconCircle(
                    'droplet',
                    size: 40,
                    iconSize: 20,
                    bg: Color(0xFFE6EEFF),
                    fg: AppColors.protein,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Water'.tr(context), style: AppText.bodyLarge),
                        Text(
                          ar ? '$liters / 2.5 لتر' : '$liters / 2.5 L',
                          style: AppText.caption,
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () =>
                        setState(() => _glasses = (_glasses + 1).clamp(0, 10)),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6EEFF),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        children: [
                          const AppIcon(
                            'plus',
                            size: 14,
                            color: AppColors.protein,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '250 ml'.tr(context),
                            style: AppText.caption.copyWith(
                              color: AppColors.protein,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  for (var i = 0; i < 10; i++)
                    Flexible(
                      child: GestureDetector(
                        onTap: () => setState(() => _glasses = i + 1),
                        child: Container(
                          width: 26,
                          height: 32,
                          margin: const EdgeInsets.symmetric(horizontal: 1),
                          decoration: BoxDecoration(
                            color: i < _glasses
                                ? AppColors.protein
                                : AppColors.navySoft,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(4),
                              bottom: Radius.circular(8),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        for (final s in const [
          ('Breakfast', 'Ful medames, 2 eggs, baladi bread', '634'),
          ('Lunch', 'Koshari', '560'),
          ('Snack', 'Plain yogurt, 3 dates', '177'),
          ('Dinner', 'Not logged yet', ''),
        ])
          AppCard(
            onTap: s.$3.isEmpty
                ? () => Navigator.pushNamed(context, Routes.logFood)
                : null,
            child: Row(
              children: [
                IconCircle(
                  'utensils',
                  size: 40,
                  iconSize: 20,
                  bg: s.$3.isEmpty ? AppColors.navySoft : AppColors.primarySoft,
                  fg: s.$3.isEmpty
                      ? AppColors.textSecondary
                      : AppColors.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.$1.tr(context), style: AppText.caption),
                      Text(
                        s.$2.tr(context),
                        style: AppText.bodyLarge.copyWith(
                          color: s.$3.isEmpty ? AppColors.textSecondary : null,
                        ),
                      ),
                    ],
                  ),
                ),
                if (s.$3.isEmpty)
                  const IconCircle(
                    'plus',
                    size: 32,
                    iconSize: 16,
                    bg: AppColors.primary,
                    fg: AppColors.onDark,
                  )
                else
                  Column(
                    children: [
                      Text(s.$3, style: AppText.h2),
                      Text('kcal'.tr(context), style: AppText.caption),
                    ],
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// 48 Reminders.
class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  final _on = <String, bool>{
    'Meal reminders': true,
    'Workout reminder': true,
    'Water reminder': true,
    'Weekly check-in': true,
    'Coach messages': true,
    'Ramadan alerts': false,
  };
  static const _items = [
    ('utensils', 'Meal reminders', '3 meals · 8:30 AM, 2:00 PM, 8:00 PM'),
    ('dumbbell', 'Workout reminder', 'Sat, Mon, Wed, Thu · 6:00 PM'),
    ('droplet', 'Water reminder', 'Every 2 hours, 9 AM to 9 PM'),
    ('calendar', 'Weekly check-in', 'Sunday · 9:00 PM'),
    ('message', 'Coach messages', 'Replies and plan updates'),
    ('moon', 'Ramadan alerts', 'Iftar and suhoor times'),
  ];

  @override
  Widget build(BuildContext context) {
    final app = AppScope.read(context);
    return ScreenScaffold(
      gap: 10,
      header: const TitleBar('Reminders'),
      children: [
        for (final it in _items)
          AppCard(
            child: Row(
              children: [
                IconCircle(it.$1, size: 40, iconSize: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        it.$2.tr(context),
                        style: AppText.bodyLarge.copyWith(fontSize: 15),
                      ),
                      Text(it.$3.tr(context), style: AppText.caption),
                    ],
                  ),
                ),
                AppSwitch(
                  value: _on[it.$2]!,
                  onChanged: (v) {
                    setState(() => _on[it.$2] = v);
                    app.update(
                      () => app.notifications = _on.values.any((e) => e),
                    );
                  },
                ),
              ],
            ),
          ),
        AppCard(
          onTap: () {},
          child: Row(
            children: [
              const IconCircle(
                'bed',
                size: 40,
                iconSize: 20,
                bg: AppColors.navySoft,
                fg: AppColors.textPrimary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Quiet hours'.tr(context),
                      style: AppText.bodyLarge.copyWith(fontSize: 15),
                    ),
                    Text(
                      'No alerts · 11:00 PM to 7:00 AM'.tr(context),
                      style: AppText.caption,
                    ),
                  ],
                ),
              ),
              const AppIcon('chevR', size: 20, color: AppColors.textSecondary),
            ],
          ),
        ),
      ],
    );
  }
}

/// 50 Health check result (after setup step 7 flags a condition).
class HealthResultScreen extends StatefulWidget {
  const HealthResultScreen({super.key});

  @override
  State<HealthResultScreen> createState() => _HealthResultScreenState();
}

class _HealthResultScreenState extends State<HealthResultScreen> {
  int _sel = 1;
  static const _options = [
    ('My doctor approved it', 'Continue with my full plan'),
    ('Start light', 'Walking and mobility only for 2 weeks'),
    ('Talk to a coach first', 'A coach reviews my plan before I start'),
  ];

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      gap: 12,
      header: const TitleBar('Before you start'),
      bottom: PrimaryButton(
        'Continue',
        onPressed: () {
          if (_sel == 2) {
            Navigator.pushNamed(context, Routes.coachingIntro);
          } else {
            Navigator.pushReplacementNamed(context, Routes.buildingPlan);
          }
        },
      ),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.primary),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const IconCircle(
                    'alert',
                    size: 44,
                    iconSize: 22,
                    bg: AppColors.primary,
                    fg: AppColors.onDark,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Talk to your doctor first'.tr(context),
                      style: AppText.h2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                'You listed a medical condition. Exercise and diet changes can affect it, so please check with your doctor before you start.'
                    .tr(context),
                style: AppText.body.copyWith(color: AppColors.textPrimary),
              ),
            ],
          ),
        ),
        Text(
          'How do you want to continue?'.tr(context),
          style: AppText.label.copyWith(fontSize: 15),
        ),
        for (var i = 0; i < _options.length; i++)
          AppCard(
            onTap: () => setState(() => _sel = i),
            borderColor: i == _sel ? AppColors.primary : AppColors.border,
            borderWidth: i == _sel ? 2 : 1,
            child: Row(
              children: [
                RadioDot(selected: i == _sel, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _options[i].$1.tr(context),
                        style: AppText.bodyLarge,
                      ),
                      Text(_options[i].$2.tr(context), style: AppText.caption),
                    ],
                  ),
                ),
              ],
            ),
          ),
        Text(
          'FitMasry plans are guidance, not medical advice.'.tr(context),
          style: AppText.caption,
        ),
      ],
    );
  }
}
