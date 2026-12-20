import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../routes.dart';
import '../diet/diet_screens.dart' show TipRow;
import 'workout_generator_screen.dart' show DayDot;

/// Green check bullet used in "why" lists.
class _Reason extends StatelessWidget {
  const _Reason(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const IconCircle(
            'check',
            size: 24,
            iconSize: 14,
            bg: AppColors.successSoft,
            fg: AppColors.success,
          ),
          const SizedBox(width: 10),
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

/// 27 Workout split.
class WorkoutSplitScreen extends StatelessWidget {
  const WorkoutSplitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ar = AppScope.of(context).isArabic;
    const on = {0, 2, 4, 5};
    const days = ['S', 'S', 'M', 'T', 'W', 'T', 'F'];
    const daysAr = ['س', 'ح', 'ن', 'ث', 'ر', 'خ', 'ج'];
    return ScreenScaffold(
      header: const TitleBar('Your workout split'),
      bottom: PrimaryButton(
        'Use this split',
        onPressed: () => Navigator.pushNamed(context, Routes.weeklySchedule),
      ),
      children: [
        AppCard(
          padding: const EdgeInsets.all(18),
          borderColor: AppColors.primary,
          borderWidth: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Pill('Recommended for you', icon: 'sparkles'),
              const SizedBox(height: 10),
              Text('Upper / Lower'.tr(context), style: AppText.h1),
              Text(
                '4 days a week · 2 upper, 2 lower'.tr(context),
                style: AppText.caption,
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  for (var i = 0; i < 7; i++)
                    Flexible(
                      child: FittedBox(
                        child: DayDot(
                          label: ar ? daysAr[i] : days[i],
                          selected: on.contains(i),
                          size: 38,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Why this split'.tr(context), style: AppText.h2),
              const SizedBox(height: 6),
              const _Reason('Trains every muscle twice a week'),
              const _Reason('Fits your 4 training days'),
              const _Reason('Uses the full gym you have'),
            ],
          ),
        ),
        Text('Other options'.tr(context), style: AppText.h2),
        for (final o in const [
          ('Push / Pull / Legs', '6 days a week'),
          ('Full body', '3 days a week'),
        ])
          AppCard(
            onTap: () => Navigator.pushNamed(context, Routes.weeklySchedule),
            child: Row(
              children: [
                const IconCircle(
                  'dumbbell',
                  size: 36,
                  iconSize: 18,
                  bg: AppColors.navySoft,
                  fg: AppColors.textPrimary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(o.$1.tr(context), style: AppText.bodyLarge),
                      Text(o.$2.tr(context), style: AppText.caption),
                    ],
                  ),
                ),
                const AppIcon(
                  'chevR',
                  size: 20,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// 28 Weekly schedule with Regular / Ramadan toggle.
class WeeklyScheduleScreen extends StatefulWidget {
  const WeeklyScheduleScreen({super.key});

  @override
  State<WeeklyScheduleScreen> createState() => _WeeklyScheduleScreenState();
}

class _WeeklyScheduleScreenState extends State<WeeklyScheduleScreen> {
  bool _ramadan = false;

  static const _regular = [
    ('Sat', 'Upper A', 'Chest · back · arms · 55 min', false),
    ('Sun', 'Rest day', 'Light walk or stretching', true),
    ('Mon', 'Lower A', 'Quads · glutes · core · 50 min', false),
    ('Tue', 'Rest day', 'Recovery', true),
    ('Wed', 'Upper B', 'Shoulders · back · arms · 50 min', false),
    ('Thu', 'Lower B', 'Hamstrings · calves · core · 45 min', false),
    ('Fri', 'Rest day', 'Family day', true),
  ];
  static const _ramadanDays = [
    ('Sat', 'Upper A', 'After iftar · 35 min', false),
    ('Sun', 'Rest day', 'Light walk after taraweeh', true),
    ('Mon', 'Lower A', 'After iftar · 35 min', false),
    ('Tue', 'Rest day', 'Recovery', true),
    ('Wed', 'Upper B', 'After iftar · 30 min', false),
    ('Thu', 'Lower B', 'After iftar · 30 min', false),
    ('Fri', 'Rest day', 'Family day', true),
  ];

  @override
  Widget build(BuildContext context) {
    final days = _ramadan ? _ramadanDays : _regular;
    return ScreenScaffold(
      gap: 12,
      header: const TitleBar('Weekly schedule'),
      bottom: PrimaryButton(
        'Start today’s workout',
        onPressed: () => Navigator.pushNamed(context, Routes.workoutDay),
      ),
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.navySoft,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            children: [
              for (final o in const ['Regular', 'Ramadan'])
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _ramadan = o == 'Ramadan'),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      height: 37,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: (o == 'Ramadan') == _ramadan
                            ? AppColors.navy
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        o.tr(context),
                        style: AppText.label.copyWith(
                          color: (o == 'Ramadan') == _ramadan
                              ? AppColors.onDark
                              : AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        for (final d in days)
          AppCard(
            onTap: d.$4
                ? null
                : () => Navigator.pushNamed(context, Routes.workoutDay),
            padding: const EdgeInsets.all(11),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: d.$4 ? AppColors.navySoft : AppColors.primarySoft,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    d.$1.tr(context),
                    style: AppText.label.copyWith(
                      fontSize: 12,
                      color: d.$4 ? AppColors.textPrimary : AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        d.$2.tr(context),
                        style: AppText.bodyLarge.copyWith(
                          color: d.$4
                              ? AppColors.textSecondary
                              : AppColors.textPrimary,
                        ),
                      ),
                      Text(d.$3.tr(context), style: AppText.caption),
                    ],
                  ),
                ),
                AppIcon(
                  d.$4 ? 'bed' : 'chevR',
                  size: 20,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class Exercise {
  const Exercise(this.name, this.scheme);
  final String name;
  final String scheme;
}

const upperA = [
  Exercise('Barbell bench press', '4 × 8 · rest 90 s'),
  Exercise('Incline dumbbell press', '3 × 10 · rest 90 s'),
  Exercise('Seated cable row', '4 × 10 · rest 90 s'),
  Exercise('Lat pulldown', '3 × 12 · rest 90 s'),
  Exercise('Lateral raise', '3 × 15 · rest 90 s'),
  Exercise('Triceps pushdown', '3 × 12 · rest 90 s'),
];

/// 29 Workout day.
class WorkoutDayScreen extends StatelessWidget {
  const WorkoutDayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Widget meta(String icon, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIcon(icon, size: 16, color: AppColors.primary),
        const SizedBox(width: 4),
        Text(
          text.tr(context),
          style: AppText.caption.copyWith(color: AppColors.textPrimary),
        ),
      ],
    );
    return ScreenScaffold(
      gap: 12,
      header: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BackChevron(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Upper A'.tr(context), style: AppText.h1),
                Text(
                  'Saturday · Chest, back, arms'.tr(context),
                  style: AppText.caption,
                ),
              ],
            ),
          ),
        ],
      ),
      bottom: PrimaryButton(
        'Start workout',
        onPressed: () => Navigator.pushNamed(context, Routes.activeWorkout),
      ),
      children: [
        Wrap(
          spacing: 16,
          children: [
            meta('clock', '55 min'),
            meta('dumbbell', '6 exercises'),
            meta('flame', '~380 kcal'),
          ],
        ),
        AppCard(
          onTap: () => Navigator.pushNamed(context, Routes.injurySafe),
          color: AppColors.goldSoft,
          borderColor: null,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              const AppIcon('shield', size: 20, color: AppColors.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Knee injury saved: 3 exercises adjusted'.tr(context),
                  style: AppText.caption.copyWith(color: AppColors.textPrimary),
                ),
              ),
              const AppIcon('chevR', size: 18, color: AppColors.textSecondary),
            ],
          ),
        ),
        for (final e in upperA)
          AppCard(
            onTap: () => Navigator.pushNamed(
              context,
              Routes.exerciseDetail,
              arguments: e.name,
            ),
            child: Row(
              children: [
                const IconCircle('dumbbell', size: 40, iconSize: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(e.name.tr(context), style: AppText.bodyLarge),
                      Text(e.scheme.tr(context), style: AppText.caption),
                    ],
                  ),
                ),
                const AppIcon(
                  'chevR',
                  size: 20,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// 30 Exercise detail.
class ExerciseDetailScreen extends StatelessWidget {
  const ExerciseDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final name =
        (ModalRoute.of(context)?.settings.arguments as String?) ??
        'Barbell bench press';
    const steps = [
      'Lie flat, feet on the floor, grip a bit wider than your shoulders.',
      'Lower the bar to mid-chest with control.',
      'Press up and keep your shoulder blades tight.',
    ];
    return ScreenScaffold(
      gap: 14,
      header: TitleBar(name),
      bottom: PrimaryButton(
        'Add to today’s workout',
        onPressed: () => Navigator.maybePop(context),
      ),
      children: [
        Container(
          height: 180,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.navy,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const IconCircle(
            'play',
            size: 64,
            iconSize: 28,
            bg: AppColors.primary,
            fg: AppColors.onDark,
          ),
        ),
        const Wrap(
          spacing: 8,
          children: [
            AppChip('Chest'),
            AppChip('Triceps'),
            AppChip('Shoulders'),
          ],
        ),
        Text('How to'.tr(context), style: AppText.h2),
        for (var i = 0; i < steps.length; i++)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.primarySoft,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '${i + 1}',
                  style: AppText.label.copyWith(color: AppColors.primary),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  steps[i].tr(context),
                  style: AppText.body.copyWith(color: AppColors.textPrimary),
                ),
              ),
            ],
          ),
        AppCard(
          child: Row(
            children: [
              const IconCircle('flame', size: 40, iconSize: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Last session'.tr(context), style: AppText.caption),
                    Text(
                      '80 kg × 8 reps · best 85 kg'.tr(context),
                      style: AppText.bodyLarge,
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

/// 31 Active workout: sets table and rest timer.
class ActiveWorkoutScreen extends StatefulWidget {
  const ActiveWorkoutScreen({super.key});

  @override
  State<ActiveWorkoutScreen> createState() => _ActiveWorkoutScreenState();
}

class _ActiveWorkoutScreenState extends State<ActiveWorkoutScreen> {
  final _done = [true, true, false];
  final _prev = ['30 × 10', '30 × 10', '30 × 8'];
  final _kg = [32, 32, 32];
  final _reps = [10, 9, 10];
  int _rest = 45;
  int _elapsed = 18 * 60 + 24;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _elapsed++;
        if (_rest > 0) _rest--;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _fmt(int s) => '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final ar = AppScope.of(context).isArabic;
    final setNo = _done.where((d) => d).length + 1;
    TextStyle head = AppText.caption.copyWith(fontWeight: FontWeight.w600);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                children: [
                  Row(
                    children: [
                      InkResponse(
                        onTap: () => Navigator.maybePop(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.border),
                          ),
                          child: const Center(child: AppIcon('x', size: 20)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Upper A'.tr(context), style: AppText.h2),
                            Text(
                              ar ? 'تمرين 2 من 6' : 'Exercise 2 of 6',
                              style: AppText.caption,
                            ),
                          ],
                        ),
                      ),
                      const AppIcon(
                        'clock',
                        size: 16,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(_fmt(_elapsed), style: AppText.label),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const PillProgress(2 / 6),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.navy,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Rest'.tr(context),
                                style: AppText.caption.copyWith(
                                  color: AppColors.navySoft,
                                ),
                              ),
                              Text(
                                _fmt(_rest),
                                style: AppText.display.copyWith(
                                  color: AppColors.onDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                        AppChip(
                          '+15 s',
                          onTap: () => setState(() => _rest += 15),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('Incline dumbbell press'.tr(context), style: AppText.h2),
                  Text(
                    ar
                        ? 'المجموعة ${setNo.clamp(1, 3)} من 3 · الهدف 10 عدات'
                        : 'Set ${setNo.clamp(1, 3)} of 3 · target 10 reps',
                    style: AppText.caption,
                  ),
                  const SizedBox(height: 12),
                  AppCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 36,
                              child: Text('Set'.tr(context), style: head),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text('Previous'.tr(context), style: head),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                'kg'.tr(context),
                                style: head,
                                textAlign: TextAlign.center,
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                'Reps'.tr(context),
                                style: head,
                                textAlign: TextAlign.center,
                              ),
                            ),
                            const SizedBox(width: 36),
                          ],
                        ),
                        for (var i = 0; i < 3; i++)
                          Container(
                            margin: const EdgeInsets.only(top: 6),
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            decoration: BoxDecoration(
                              color: _done[i]
                                  ? AppColors.successSoft
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 36,
                                  child: Text(
                                    '${i + 1}',
                                    style: AppText.label,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Text(_prev[i], style: AppText.caption),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: _Stepper(
                                    value: _kg[i],
                                    onChanged: (v) =>
                                        setState(() => _kg[i] = v),
                                    enabled: !_done[i],
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: _Stepper(
                                    value: _reps[i],
                                    onChanged: (v) =>
                                        setState(() => _reps[i] = v),
                                    enabled: !_done[i],
                                  ),
                                ),
                                SizedBox(
                                  width: 36,
                                  child: GestureDetector(
                                    onTap: () => setState(() {
                                      _done[i] = !_done[i];
                                      if (_done[i]) _rest = 90;
                                    }),
                                    child: Center(
                                      child: Container(
                                        width: 24,
                                        height: 24,
                                        decoration: BoxDecoration(
                                          color: _done[i]
                                              ? AppColors.success
                                              : AppColors.card,
                                          shape: BoxShape.circle,
                                          border: _done[i]
                                              ? null
                                              : Border.all(
                                                  color: AppColors.border,
                                                  width: 2,
                                                ),
                                        ),
                                        child: _done[i]
                                            ? const Center(
                                                child: AppIcon(
                                                  'check',
                                                  size: 14,
                                                  color: AppColors.onDark,
                                                ),
                                              )
                                            : null,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  AppCard(
                    onTap: () => Navigator.pushNamed(
                      context,
                      Routes.exerciseDetail,
                      arguments: 'Seated cable row',
                    ),
                    child: Row(
                      children: [
                        const IconCircle(
                          'dumbbell',
                          size: 36,
                          iconSize: 18,
                          bg: AppColors.navySoft,
                          fg: AppColors.textPrimary,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Next up'.tr(context),
                                style: AppText.caption,
                              ),
                              Text(
                                'Seated cable row'.tr(context),
                                style: AppText.bodyLarge,
                              ),
                            ],
                          ),
                        ),
                        const AppIcon(
                          'chevR',
                          size: 20,
                          color: AppColors.textSecondary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      'Skip',
                      onPressed: () => setState(() => _rest = 0),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: PrimaryButton(
                      'Finish',
                      onPressed: () => Navigator.pushReplacementNamed(
                        context,
                        Routes.workoutComplete,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({
    required this.value,
    required this.onChanged,
    required this.enabled,
  });
  final int value;
  final ValueChanged<int> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    if (!enabled) {
      return Text('$value', style: AppText.label, textAlign: TextAlign.center);
    }
    return Container(
      height: 36,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primary, width: 1.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          GestureDetector(
            onTap: () => onChanged((value - 1).clamp(0, 999)),
            child: const AppIcon('minus', size: 14),
          ),
          Flexible(
            child: FittedBox(child: Text('$value', style: AppText.label)),
          ),
          GestureDetector(
            onTap: () => onChanged(value + 1),
            child: const AppIcon('plus', size: 14, color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}

/// 32 Workout complete.
class WorkoutCompleteScreen extends StatelessWidget {
  const WorkoutCompleteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrimaryButton(
            'Back to home',
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.home,
              (_) => false,
            ),
          ),
          const SizedBox(height: 10),
          SecondaryButton(
            'Share with my coach',
            onPressed: () => Navigator.pushNamed(context, Routes.coachChat),
          ),
        ],
      ),
      children: [
        const SizedBox(height: 24),
        Center(
          child: Container(
            width: 112,
            height: 112,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.successSoft,
              shape: BoxShape.circle,
            ),
            child: const IconCircle(
              'check',
              size: 72,
              iconSize: 36,
              bg: AppColors.success,
              fg: AppColors.onDark,
            ),
          ),
        ),
        Text(
          'Workout complete!'.tr(context),
          style: AppText.h1,
          textAlign: TextAlign.center,
        ),
        Text(
          'Great job, Ahmed. Upper A is done.'.tr(context),
          style: AppText.body,
          textAlign: TextAlign.center,
        ),
        Row(
          children: [
            for (final s in const [
              ('54 min', 'Time'),
              ('8,420', 'Volume kg'),
              ('372', 'Kcal'),
            ]) ...[
              if (s.$2 != 'Time') const SizedBox(width: 10),
              Expanded(
                child: AppCard(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Column(
                    children: [
                      Text(s.$1.tr(context), style: AppText.h2),
                      Text(s.$2.tr(context), style: AppText.caption),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
        AppCard(
          color: AppColors.primarySoft,
          borderColor: null,
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              const IconCircle(
                'flame',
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
                    Text('7-day streak'.tr(context), style: AppText.bodyLarge),
                    Text(
                      'Keep it going on Monday'.tr(context),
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

/// 47 Injury-safe plan.
class InjurySafePlanScreen extends StatefulWidget {
  const InjurySafePlanScreen({super.key});

  @override
  State<InjurySafePlanScreen> createState() => _InjurySafePlanScreenState();
}

class _InjurySafePlanScreenState extends State<InjurySafePlanScreen> {
  final _keep = [false, false, false];
  static const _swaps = [
    (
      'Seated cable row',
      'Instead of Barbell row',
      'Back supported, less low-back load',
    ),
    (
      'Glute bridge',
      'Instead of Deadlift',
      'Lighter hip movement, no spine load',
    ),
    (
      'Leg press',
      'Instead of Barbell back squat',
      'Machine-guided, no load on your spine',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      gap: 12,
      header: const TitleBar('Safe plan'),
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrimaryButton(
            'Save safe plan',
            onPressed: () => Navigator.maybePop(context),
          ),
          const SizedBox(height: 10),
          SecondaryButton(
            'Update my injury',
            onPressed: () => Navigator.pushNamed(context, Routes.setupHealth),
          ),
        ],
      ),
      children: [
        AppCard(
          color: AppColors.successSoft,
          borderColor: null,
          child: Row(
            children: [
              const IconCircle(
                'shield',
                size: 40,
                iconSize: 20,
                bg: AppColors.success,
                fg: AppColors.onDark,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'We adjusted 3 exercises for your lower back'.tr(context),
                      style: AppText.label,
                    ),
                    Text(
                      'Injury saved in your profile'.tr(context),
                      style: AppText.caption,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        for (var i = 0; i < _swaps.length; i++)
          AppCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const IconCircle('swap', size: 40, iconSize: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        (_keep[i]
                                ? _swaps[i].$2.replaceFirst('Instead of ', '')
                                : _swaps[i].$1)
                            .tr(context),
                        style: AppText.bodyLarge,
                      ),
                      if (!_keep[i])
                        Text(_swaps[i].$2.tr(context), style: AppText.caption),
                      Text(
                        _swaps[i].$3.tr(context),
                        style: AppText.caption.copyWith(
                          color: AppColors.success,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => setState(() => _keep[i] = !_keep[i]),
                  child: Text(
                    (_keep[i] ? 'Use safe swap' : 'Keep original').tr(context),
                    style: AppText.caption.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const TipRow(
          icon: 'bell',
          text: 'Stop and tell your coach if anything hurts during a workout.',
        ),
      ],
    );
  }
}
