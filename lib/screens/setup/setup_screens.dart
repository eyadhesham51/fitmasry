import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../routes.dart';
import '../core/goal_screen.dart';
import '../workout/workout_generator_screen.dart';
import 'auth_screens.dart';

const _setupSteps = 7;

/// Shared layout for the 7 setup steps.
class SetupScaffold extends StatelessWidget {
  const SetupScaffold({
    super.key,
    required this.step,
    required this.title,
    required this.subtitle,
    required this.children,
    required this.next,
    this.buttonLabel = 'Continue',
    this.canContinue = true,
  });
  final int step;
  final String title;
  final String subtitle;
  final List<Widget> children;
  final String next;
  final String buttonLabel;
  final bool canContinue;

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      gap: 18,
      header: StepHeader(step: step, total: _setupSteps),
      bottom: PrimaryButton(
        buttonLabel,
        onPressed: canContinue
            ? () => Navigator.pushNamed(context, next)
            : null,
      ),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title.tr(context), style: AppText.h1),
            const SizedBox(height: 6),
            Text(subtitle.tr(context), style: AppText.body),
          ],
        ),
        ...children,
      ],
    );
  }
}

/// Labeled block: H2-ish label, optional trailing note, content.
class Field extends StatelessWidget {
  const Field({super.key, required this.label, required this.child, this.note});
  final String label;
  final String? note;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label.tr(context),
                style: AppText.label.copyWith(fontSize: 15),
              ),
            ),
            if (note != null) Text(note!.tr(context), style: AppText.caption),
          ],
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
}

/// 13 Setup 1: About you.
class SetupAboutScreen extends StatefulWidget {
  const SetupAboutScreen({super.key});

  @override
  State<SetupAboutScreen> createState() => _SetupAboutScreenState();
}

class _SetupAboutScreenState extends State<SetupAboutScreen> {
  String _gender = 'Male';
  int _day = 14, _month = 3, _year = 2001;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    var age = now.year - _year;
    if (now.month < _month || (now.month == _month && now.day < _day)) age--;
    final ar = AppScope.of(context).isArabic;
    return SetupScaffold(
      step: 1,
      title: 'Tell us about you',
      subtitle: 'This helps us calculate your calories accurately.',
      next: Routes.setupBody,
      children: [
        Field(
          label: 'Gender',
          child: Row(
            children: [
              for (final g in ['Male', 'Female']) ...[
                if (g == 'Female') const SizedBox(width: 12),
                Expanded(
                  child: AppCard(
                    onTap: () => setState(() => _gender = g),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    color: _gender == g
                        ? AppColors.primarySoft
                        : AppColors.card,
                    borderColor: _gender == g
                        ? AppColors.primary
                        : AppColors.border,
                    borderWidth: 2,
                    child: Column(
                      children: [
                        IconCircle(
                          'user',
                          size: 44,
                          iconSize: 22,
                          bg: _gender == g
                              ? AppColors.primary
                              : AppColors.navySoft,
                          fg: _gender == g
                              ? AppColors.onDark
                              : AppColors.textPrimary,
                        ),
                        const SizedBox(height: 8),
                        Text(g.tr(context), style: AppText.label),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        Field(
          label: 'Date of birth',
          note: ar ? 'العمر: $age' : 'Age: $age',
          child: Row(
            children: [
              Expanded(
                child: _NumberPicker(
                  label: 'Day',
                  value: _day,
                  min: 1,
                  max: 31,
                  onChanged: (v) => setState(() => _day = v),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _NumberPicker(
                  label: 'Month',
                  value: _month,
                  min: 1,
                  max: 12,
                  onChanged: (v) => setState(() => _month = v),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _NumberPicker(
                  label: 'Year',
                  value: _year,
                  min: now.year - 80,
                  max: now.year - 13,
                  onChanged: (v) => setState(() => _year = v),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _NumberPicker extends StatelessWidget {
  const _NumberPicker({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });
  final String label;
  final int value, min, max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: 14,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.tr(context), style: AppText.caption),
          DropdownButton<int>(
            value: value,
            isExpanded: true,
            isDense: true,
            underline: const SizedBox(),
            style: AppText.h2,
            menuMaxHeight: 320,
            items: [
              for (var i = min; i <= max; i++)
                DropdownMenuItem(value: i, child: Text('$i')),
            ],
            onChanged: (v) => v == null ? null : onChanged(v),
          ),
        ],
      ),
    );
  }
}

/// Labeled slider with min/max captions.
class ValueSlider extends StatelessWidget {
  const ValueSlider({
    super.key,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.unit,
    required this.onChanged,
    this.divisions,
  });
  final String label;
  final double value, min, max;
  final String unit;
  final int? divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final u = unit.tr(context);
    return AppCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(label.tr(context), style: AppText.label)),
              Text(
                '${value.round()} $u',
                style: AppText.h2.copyWith(color: AppColors.primary),
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: AppColors.border,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withValues(alpha: 0.12),
              trackHeight: 6,
            ),
            child: Slider(
              value: value,
              min: min,
              max: max,
              divisions: divisions,
              onChanged: onChanged,
            ),
          ),
          Row(
            children: [
              Text('${min.round()} $u', style: AppText.caption),
              const Spacer(),
              Text('${max.round()} $u', style: AppText.caption),
            ],
          ),
        ],
      ),
    );
  }
}

/// 14 Setup 2: Body.
class SetupBodyScreen extends StatefulWidget {
  const SetupBodyScreen({super.key});

  @override
  State<SetupBodyScreen> createState() => _SetupBodyScreenState();
}

class _SetupBodyScreenState extends State<SetupBodyScreen> {
  double _height = 175, _weight = 82, _target = 75;

  @override
  Widget build(BuildContext context) {
    final bmi = _weight / ((_height / 100) * (_height / 100));
    final (cat, color) = switch (bmi) {
      < 18.5 => ('Underweight', AppColors.protein),
      < 25 => ('Healthy', AppColors.success),
      < 30 => ('Overweight', AppColors.primary),
      _ => ('Obese', AppColors.danger),
    };
    return SetupScaffold(
      step: 2,
      title: 'Your body',
      subtitle: 'Move the sliders or tap to type.',
      next: Routes.setupInBody,
      children: [
        ValueSlider(
          label: 'Height',
          value: _height,
          min: 140,
          max: 210,
          unit: 'cm',
          onChanged: (v) => setState(() => _height = v),
        ),
        ValueSlider(
          label: 'Weight',
          value: _weight,
          min: 40,
          max: 150,
          unit: 'kg',
          onChanged: (v) => setState(() => _weight = v),
        ),
        ValueSlider(
          label: 'Target weight',
          value: _target,
          min: 40,
          max: 150,
          unit: 'kg',
          onChanged: (v) => setState(() => _target = v),
        ),
        AppCard(
          color: AppColors.primarySoft,
          borderColor: null,
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Text(
                bmi.toStringAsFixed(1),
                style: AppText.display.copyWith(color: color),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${'BMI'.tr(context)} · ${cat.tr(context)}',
                      style: AppText.label,
                    ),
                    Text(
                      (cat == 'Healthy'
                              ? 'You’re in a healthy range.'
                              : 'A healthy plan can bring this down safely.')
                          .tr(context),
                      style: AppText.caption,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 15 Setup 3: InBody.
class SetupInBodyScreen extends StatefulWidget {
  const SetupInBodyScreen({super.key});

  @override
  State<SetupInBodyScreen> createState() => _SetupInBodyScreenState();
}

class _SetupInBodyScreenState extends State<SetupInBodyScreen> {
  bool _has = true;

  @override
  Widget build(BuildContext context) {
    return SetupScaffold(
      step: 3,
      title: 'Your InBody',
      subtitle: 'The more we know, the better your plan.',
      next: Routes.setupLifestyle,
      children: [
        ChipGroup(
          options: const ['I have an InBody scan', 'I don’t have one'],
          selected: _has ? 'I have an InBody scan' : 'I don’t have one',
          onChanged: (v) => setState(() => _has = v == 'I have an InBody scan'),
        ),
        if (_has) ...[
          AppCard(
            onTap: () {},
            padding: const EdgeInsets.all(20),
            borderColor: AppColors.primary,
            borderWidth: 1.5,
            child: Column(
              children: [
                const IconCircle(
                  'camera',
                  size: 56,
                  iconSize: 26,
                  bg: AppColors.primary,
                  fg: AppColors.onDark,
                ),
                const SizedBox(height: 10),
                Text('Upload your InBody sheet'.tr(context), style: AppText.h2),
                const SizedBox(height: 4),
                Text(
                  'Take a photo or choose from gallery. We’ll read the numbers for you.'
                      .tr(context),
                  style: AppText.caption,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Row(
            children: [
              const Expanded(child: Divider(color: AppColors.border)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'or enter manually'.tr(context),
                  style: AppText.caption,
                ),
              ),
              const Expanded(child: Divider(color: AppColors.border)),
            ],
          ),
          const Row(
            children: [
              Expanded(
                child: StatTile(label: 'Body fat %', value: '24.0'),
              ),
              SizedBox(width: 12),
              Expanded(
                child: StatTile(label: 'Muscle mass', value: '34.1 kg'),
              ),
            ],
          ),
          const Row(
            children: [
              Expanded(
                child: StatTile(label: 'BMR', value: '1,780 kcal'),
              ),
              SizedBox(width: 12),
              Expanded(
                child: StatTile(label: 'Visceral fat', value: '8'),
              ),
            ],
          ),
        ] else
          AppCard(
            color: AppColors.goldSoft,
            borderColor: null,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const AppIcon('alert', size: 20, color: AppColors.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'No InBody? Choose “I don’t have one” and we’ll estimate from your measurements.'
                        .tr(context),
                    style: AppText.caption.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// 16 Setup 4: Lifestyle.
class SetupLifestyleScreen extends StatefulWidget {
  const SetupLifestyleScreen({super.key});

  @override
  State<SetupLifestyleScreen> createState() => _SetupLifestyleScreenState();
}

class _SetupLifestyleScreenState extends State<SetupLifestyleScreen> {
  String _routine = 'Desk job', _steps = '4k–8k', _stress = 'Medium';
  double _sleep = 7;

  @override
  Widget build(BuildContext context) {
    return SetupScaffold(
      step: 4,
      title: 'Your lifestyle',
      subtitle: 'So we can match calories to how active you are.',
      next: Routes.setupTraining,
      children: [
        Field(
          label: 'Daily routine',
          child: ChipGroup(
            expand: false,
            options: const ['Desk job', 'Active job', 'Student', 'Shift work'],
            selected: _routine,
            onChanged: (v) => setState(() => _routine = v),
          ),
        ),
        Field(
          label: 'Daily steps',
          child: ChipGroup(
            options: const ['Under 4k', '4k–8k', '8k+'],
            selected: _steps,
            onChanged: (v) => setState(() => _steps = v),
          ),
        ),
        ValueSlider(
          label: 'Sleep',
          value: _sleep,
          min: 4,
          max: 10,
          divisions: 12,
          unit: 'h',
          onChanged: (v) => setState(() => _sleep = v),
        ),
        Field(
          label: 'Stress level',
          child: ChipGroup(
            options: const ['Low', 'Medium', 'High'],
            selected: _stress,
            onChanged: (v) => setState(() => _stress = v),
          ),
        ),
      ],
    );
  }
}

/// 17 Setup 5: Training.
class SetupTrainingScreen extends StatefulWidget {
  const SetupTrainingScreen({super.key});

  @override
  State<SetupTrainingScreen> createState() => _SetupTrainingScreenState();
}

class _SetupTrainingScreenState extends State<SetupTrainingScreen> {
  static const _days = ['S', 'S', 'M', 'T', 'W', 'T', 'F'];
  static const _daysAr = ['س', 'ح', 'ن', 'ث', 'ر', 'خ', 'ج'];
  final Set<int> _sel = {0, 2, 4, 5};
  String _level = 'Intermediate', _equip = 'Full gym', _len = '60 min';

  @override
  Widget build(BuildContext context) {
    final ar = AppScope.of(context).isArabic;
    return SetupScaffold(
      step: 5,
      title: 'Your training',
      subtitle: 'Tell us how you train and we’ll build your week.',
      next: Routes.setupFood,
      canContinue: _sel.isNotEmpty,
      children: [
        Field(
          label: 'Training days',
          note: ar
              ? '${_sel.length} أيام / أسبوع'
              : '${_sel.length} days / week',
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var i = 0; i < 7; i++)
                DayDot(
                  label: ar ? _daysAr[i] : _days[i],
                  selected: _sel.contains(i),
                  onTap: () => setState(
                    () => _sel.contains(i) ? _sel.remove(i) : _sel.add(i),
                  ),
                ),
            ],
          ),
        ),
        Field(
          label: 'Experience level',
          child: ChipGroup(
            options: const ['Beginner', 'Intermediate', 'Advanced'],
            selected: _level,
            onChanged: (v) => setState(() => _level = v),
          ),
        ),
        Field(
          label: 'Equipment',
          child: ChipGroup(
            expand: false,
            options: const [
              'Full gym',
              'Home dumbbells',
              'Bodyweight only',
              'Resistance bands',
            ],
            selected: _equip,
            onChanged: (v) => setState(() => _equip = v),
          ),
        ),
        Field(
          label: 'Session length',
          child: ChipGroup(
            options: const ['30 min', '45 min', '60 min', '75+ min'],
            selected: _len,
            onChanged: (v) => setState(() => _len = v),
          ),
        ),
      ],
    );
  }
}

/// 18 Setup 6: Food.
class SetupFoodScreen extends StatefulWidget {
  const SetupFoodScreen({super.key});

  @override
  State<SetupFoodScreen> createState() => _SetupFoodScreenState();
}

class _SetupFoodScreenState extends State<SetupFoodScreen> {
  String _meals = '4 meals', _budget = 'Balanced';
  final Set<String> _allergies = {'None'};
  final Set<String> _loves = {
    'Ful medames',
    'Koshari',
    'Molokhia',
    'Grilled chicken',
  };

  @override
  Widget build(BuildContext context) {
    final ar = AppScope.of(context).isArabic;
    return SetupScaffold(
      step: 6,
      title: 'Your food',
      subtitle: 'We’ll build your meals from Egyptian food you enjoy.',
      next: Routes.setupHealth,
      children: [
        Field(
          label: 'Meals per day',
          child: ChipGroup(
            options: const ['3 meals', '4 meals', '5 meals'],
            selected: _meals,
            onChanged: (v) => setState(() => _meals = v),
          ),
        ),
        Field(
          label: 'Allergies',
          child: MultiChipGroup(
            options: const ['None', 'Gluten', 'Lactose', 'Nuts', 'Eggs'],
            selected: _allergies,
            onToggle: (v) => setState(() => _toggleWithNone(_allergies, v)),
          ),
        ),
        Field(
          label: 'Foods you love',
          note: ar ? '${_loves.length} مختارة' : '${_loves.length} picked',
          child: MultiChipGroup(
            options: const [
              'Ful medames',
              'Ta’meya',
              'Koshari',
              'Molokhia',
              'Fatta',
              'Grilled chicken',
              'Hawawshi',
              'Mahshi',
            ],
            selected: _loves,
            onToggle: (v) => setState(
              () => _loves.contains(v) ? _loves.remove(v) : _loves.add(v),
            ),
          ),
        ),
        Field(
          label: 'Budget',
          child: ChipGroup(
            options: const ['Economy', 'Balanced', 'Flexible'],
            selected: _budget,
            onChanged: (v) => setState(() => _budget = v),
          ),
        ),
      ],
    );
  }
}

/// Toggles [v] in a multi-select where "None" excludes everything else.
void _toggleWithNone(Set<String> set, String v) {
  if (v == 'None') {
    set
      ..clear()
      ..add('None');
    return;
  }
  set.remove('None');
  set.contains(v) ? set.remove(v) : set.add(v);
  if (set.isEmpty) set.add('None');
}

/// 19 Setup 7: Health check.
class SetupHealthScreen extends StatefulWidget {
  const SetupHealthScreen({super.key});

  @override
  State<SetupHealthScreen> createState() => _SetupHealthScreenState();
}

class _SetupHealthScreenState extends State<SetupHealthScreen> {
  final Set<String> _injuries = {'None'};
  final Set<String> _conditions = {'None'};
  bool _agree = false;

  @override
  Widget build(BuildContext context) {
    final flagged =
        !_injuries.contains('None') || !_conditions.contains('None');
    return SetupScaffold(
      step: 7,
      title: 'Health check',
      subtitle: 'So we can keep your plan safe.',
      next: flagged ? Routes.healthResult : Routes.buildingPlan,
      buttonLabel: 'Build my plan',
      canContinue: _agree,
      children: [
        Field(
          label: 'Any injuries?',
          child: MultiChipGroup(
            options: const [
              'None',
              'Knee',
              'Lower back',
              'Shoulder',
              'Wrist / elbow',
            ],
            selected: _injuries,
            onToggle: (v) => setState(() => _toggleWithNone(_injuries, v)),
          ),
        ),
        Field(
          label: 'Medical conditions',
          child: MultiChipGroup(
            options: const [
              'None',
              'Diabetes',
              'Blood pressure',
              'Heart',
              'Thyroid',
            ],
            selected: _conditions,
            onToggle: (v) => setState(() => _toggleWithNone(_conditions, v)),
          ),
        ),
        AppCard(
          color: AppColors.goldSoft,
          borderColor: null,
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppIcon('shield', size: 22, color: AppColors.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Our plans are guidance, not medical advice. If you have a health condition, check with your doctor before you start.'
                      .tr(context),
                  style: AppText.caption.copyWith(color: AppColors.textPrimary),
                ),
              ),
            ],
          ),
        ),
        CheckRow(
          label: 'I understand and agree',
          value: _agree,
          onChanged: (v) => setState(() => _agree = v),
        ),
      ],
    );
  }
}

/// 20 Building plan: animated checklist, then results.
class BuildingPlanScreen extends StatefulWidget {
  const BuildingPlanScreen({super.key});

  @override
  State<BuildingPlanScreen> createState() => _BuildingPlanScreenState();
}

class _BuildingPlanScreenState extends State<BuildingPlanScreen> {
  static const _steps = [
    'Reading your InBody',
    'Calculating calories and macros',
    'Picking Egyptian meals you love',
    'Choosing your workout split',
  ];
  int _done = 0;

  @override
  void initState() {
    super.initState();
    _tick();
  }

  Future<void> _tick() async {
    for (var i = 0; i < _steps.length; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 800));
      if (!mounted) return;
      setState(() => _done = i + 1);
    }
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (mounted) Navigator.pushReplacementNamed(context, Routes.results);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 120,
                height: 120,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox.expand(
                      child: CircularProgressIndicator(
                        value: _done / _steps.length,
                        strokeWidth: 8,
                        color: AppColors.primary,
                        backgroundColor: AppColors.border,
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    const AppIcon(
                      'sparkles',
                      size: 44,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              Text('Building your plan'.tr(context), style: AppText.h1),
              const SizedBox(height: 6),
              Text(
                'This takes a few seconds.'.tr(context),
                style: AppText.body,
              ),
              const SizedBox(height: 28),
              for (var i = 0; i < _steps.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: i < _done
                              ? AppColors.success
                              : AppColors.border,
                          shape: BoxShape.circle,
                        ),
                        child: i < _done
                            ? const Center(
                                child: AppIcon(
                                  'check',
                                  size: 16,
                                  color: AppColors.onDark,
                                ),
                              )
                            : null,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _steps[i].tr(context),
                        style: AppText.body.copyWith(
                          color: i < _done
                              ? AppColors.textPrimary
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 21 Your results.
class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    return ScreenScaffold(
      bottom: PrimaryButton(
        'See my diet plan',
        onPressed: () {
          app.update(() => app.goal = 'lose');
          Navigator.pushNamedAndRemoveUntil(context, Routes.home, (_) => false);
        },
      ),
      children: [
        Text('Your results'.tr(context), style: AppText.h1),
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Body fat'.tr(context), style: AppText.caption),
                    Text(
                      '24%',
                      style: AppText.display.copyWith(color: AppColors.primary),
                    ),
                    Text(
                      'Above ideal (10–20%)'.tr(context),
                      style: AppText.caption,
                    ),
                  ],
                ),
              ),
              const IconCircle('activity', size: 52, iconSize: 26),
            ],
          ),
        ),
        const Row(
          children: [
            Expanded(
              child: StatTile(label: 'Muscle', value: '34.1 kg'),
            ),
            SizedBox(width: 10),
            Expanded(
              child: StatTile(label: 'BMR kcal', value: '1,780'),
            ),
            SizedBox(width: 10),
            Expanded(
              child: StatTile(label: 'Visceral', value: '8'),
            ),
          ],
        ),
        AppCard(
          color: AppColors.navy,
          borderColor: null,
          radius: 24,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Pill(
                'Recommended for you',
                bg: AppColors.primary,
                fg: AppColors.onDark,
                icon: 'sparkles',
              ),
              const SizedBox(height: 12),
              Text(
                'Lose fat, keep your muscle'.tr(context),
                style: AppText.h2.copyWith(color: AppColors.onDark),
              ),
              const SizedBox(height: 6),
              Text(
                'Your body fat is above the healthy range and your muscle mass is solid. A moderate calorie deficit with high protein protects it.'
                    .tr(context),
                style: AppText.caption.copyWith(color: AppColors.navySoft),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _ResultFact(label: 'Timeline', value: '~12 weeks'),
                  _ResultFact(label: 'Target', value: '-6 kg'),
                  _ResultFact(label: 'Calories', value: '2,100 / day'),
                ],
              ),
            ],
          ),
        ),
        Center(
          child: TextButton(
            onPressed: () {
              app.update(() => app.goal = 'build');
              Navigator.pushNamedAndRemoveUntil(
                context,
                Routes.home,
                (_) => false,
              );
            },
            child: Text(
              'Prefer to build muscle instead?'.tr(context),
              style: AppText.label.copyWith(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }
}

class _ResultFact extends StatelessWidget {
  const _ResultFact({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.tr(context),
            style: AppText.caption.copyWith(color: AppColors.navySoft),
          ),
          Text(
            value.tr(context),
            style: AppText.label.copyWith(color: AppColors.onDark),
          ),
        ],
      ),
    );
  }
}
