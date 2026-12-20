import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../routes.dart';

/// Small colored delta badge (e.g. "-3.4 kg").
class DeltaBadge extends StatelessWidget {
  const DeltaBadge(this.text, {super.key, this.good = true});
  final String text;
  final bool good;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: good ? AppColors.successSoft : AppColors.primarySoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text.tr(context),
        textDirection: TextDirection.ltr,
        style: AppText.caption.copyWith(
          color: good ? AppColors.success : AppColors.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// 41 Progress: weight chart and body stats.
class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  String _range = '1 month';

  static const _points = {
    '1 month': [82.0, 81.4, 81.1, 80.2, 79.8, 79.5, 78.9, 78.6],
    '3 months': [84.5, 83.8, 83.0, 82.0, 81.1, 80.0, 79.2, 78.6],
    '6 months': [88.0, 86.9, 85.4, 84.5, 82.6, 81.0, 79.6, 78.6],
  };

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      gap: 14,
      header: Row(
        children: [
          const BackChevron(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your progress'.tr(context), style: AppText.h1),
                Text(
                  'Last check-in: 2 days ago'.tr(context),
                  style: AppText.caption,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pushNamed(context, Routes.photosInBody),
            icon: const AppIcon(
              'camera',
              size: 22,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
      bottom: PrimaryButton(
        'Log weekly check-in',
        onPressed: () => Navigator.pushNamed(context, Routes.weeklyCheckIn),
      ),
      children: [
        ChipGroup(
          expand: false,
          options: const ['1 month', '3 months', '6 months'],
          selected: _range,
          onChanged: (v) => setState(() => _range = v),
        ),
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Current weight'.tr(context),
                          style: AppText.caption,
                        ),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: AlignmentDirectional.centerStart,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text('78.6', style: AppText.display),
                              const SizedBox(width: 4),
                              Text('kg'.tr(context), style: AppText.body),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  DeltaBadge(
                    '${(_points[_range]!.last - _points[_range]!.first).toStringAsFixed(1)} ${'kg'.tr(context)}',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 120,
                width: double.infinity,
                child: CustomPaint(
                  painter: _LineChart(_points[_range]!, goal: 75),
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  for (final d in const [
                    'Oct 1',
                    'Oct 8',
                    'Oct 15',
                    'Oct 22',
                    'Nov 1',
                  ])
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          d.tr(context),
                          style: AppText.caption.copyWith(fontSize: 11),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        Row(
          children: [
            for (final s in const [
              ('Body fat', '18.2%', '-1.8%'),
              ('Muscle', '35.1 kg', '+0.6'),
              ('Streak', '6 days', 'Best!'),
            ]) ...[
              if (s.$1 != 'Body fat') const SizedBox(width: 10),
              Expanded(
                child: AppCard(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.$1.tr(context), style: AppText.caption),
                      Text(s.$2.tr(context), style: AppText.h2),
                      const SizedBox(height: 4),
                      DeltaBadge(s.$3),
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
          child: Row(
            children: [
              const IconCircle(
                'trend',
                size: 40,
                iconSize: 20,
                bg: AppColors.primary,
                fg: AppColors.onDark,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'You’re 68% to your goal'.tr(context),
                      style: AppText.bodyLarge,
                    ),
                    Text(
                      'Goal: 75 kg · about 4 weeks to go'.tr(context),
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

class _LineChart extends CustomPainter {
  _LineChart(this.values, {required this.goal});
  final List<double> values;
  final double goal;

  @override
  void paint(Canvas canvas, Size size) {
    final minV = [...values, goal].reduce((a, b) => a < b ? a : b) - 1;
    final maxV = values.reduce((a, b) => a > b ? a : b) + 1;
    double y(double v) =>
        size.height - (v - minV) / (maxV - minV) * size.height;
    double x(int i) => i / (values.length - 1) * size.width;

    // Goal line (dashed).
    final dash = Paint()
      ..color = AppColors.success
      ..strokeWidth = 1.5;
    for (double dx = 0; dx < size.width; dx += 8) {
      canvas.drawLine(Offset(dx, y(goal)), Offset(dx + 4, y(goal)), dash);
    }

    final path = Path()..moveTo(x(0), y(values[0]));
    for (var i = 1; i < values.length; i++) {
      final cx = (x(i - 1) + x(i)) / 2;
      path.cubicTo(cx, y(values[i - 1]), cx, y(values[i]), x(i), y(values[i]));
    }
    final fill = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      fill,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primary.withValues(alpha: 0.25),
            AppColors.primary.withValues(alpha: 0),
          ],
        ).createShader(Offset.zero & size),
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
    final last = Offset(x(values.length - 1), y(values.last));
    canvas.drawCircle(last, 6, Paint()..color = AppColors.card);
    canvas.drawCircle(last, 4, Paint()..color = AppColors.primary);
  }

  @override
  bool shouldRepaint(_LineChart old) => old.values != values;
}

/// 42 Weekly check-in.
class WeeklyCheckInScreen extends StatefulWidget {
  const WeeklyCheckInScreen({super.key});

  @override
  State<WeeklyCheckInScreen> createState() => _WeeklyCheckInScreenState();
}

class _WeeklyCheckInScreenState extends State<WeeklyCheckInScreen> {
  String _mood = 'Great';

  Widget _field(
    BuildContext context,
    String label,
    String value,
    String unit,
  ) => Expanded(
    child: AppCard(
      radius: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.tr(context), style: AppText.caption),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  initialValue: value,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  style: AppText.h1,
                  decoration: const InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                  ),
                ),
              ),
              Text(unit.tr(context), style: AppText.body),
            ],
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      gap: 14,
      header: Row(
        children: [
          const BackChevron(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Weekly check-in'.tr(context), style: AppText.h1),
                Text('Sun, Nov 1'.tr(context), style: AppText.caption),
              ],
            ),
          ),
        ],
      ),
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrimaryButton(
            'Save check-in',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Check-in saved'.tr(context))),
              );
              Navigator.maybePop(context);
            },
          ),
          const SizedBox(height: 8),
          Text(
            'Your plan updates automatically after each check-in.'.tr(context),
            style: AppText.caption,
          ),
        ],
      ),
      children: [
        Row(
          children: [
            _field(context, 'Weight', '78.6', 'kg'),
            const SizedBox(width: 10),
            _field(context, 'Waist', '84', 'cm'),
          ],
        ),
        Row(
          children: [
            _field(context, 'Chest', '101', 'cm'),
            const SizedBox(width: 10),
            _field(context, 'Arms', '36', 'cm'),
          ],
        ),
        Text(
          'How do you feel this week?'.tr(context),
          style: AppText.label.copyWith(fontSize: 15),
        ),
        ChipGroup(
          options: const ['Great', 'Okay', 'Tired'],
          selected: _mood,
          onChanged: (v) => setState(() => _mood = v),
        ),
        Text(
          'Progress photos (optional)'.tr(context),
          style: AppText.label.copyWith(fontSize: 15),
        ),
        Row(
          children: [
            for (final s in const ['Front', 'Side', 'Back']) ...[
              if (s != 'Front') const SizedBox(width: 10),
              Expanded(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: AppCard(
                    onTap: () {},
                    padding: EdgeInsets.zero,
                    color: AppColors.navySoft,
                    borderColor: null,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const AppIcon(
                          'camera',
                          size: 26,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(height: 6),
                        Text(s.tr(context), style: AppText.caption),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

/// 43 Photos & InBody history.
class PhotosInBodyScreen extends StatelessWidget {
  const PhotosInBodyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Widget photo(String caption) => Expanded(
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.navySoft,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Center(
                child: AppIcon(
                  'user',
                  size: 56,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(caption.tr(context), style: AppText.caption),
        ],
      ),
    );
    return ScreenScaffold(
      gap: 14,
      header: const TitleBar('Photos & InBody'),
      bottom: SecondaryButton(
        'Upload new InBody',
        icon: 'upload',
        onPressed: () {},
      ),
      children: [
        Text('Before & after'.tr(context), style: AppText.h2),
        Row(
          children: [
            photo('Sep 20 · 82.0 kg'),
            const SizedBox(width: 10),
            photo('Today · 78.6 kg'),
          ],
        ),
        Text('InBody history'.tr(context), style: AppText.h2),
        for (final s in const [
          ('Nov 1', '78.6 kg · 18.2% fat · 35.1 kg muscle'),
          ('Oct 1', '82.0 kg · 20.0% fat · 34.5 kg muscle'),
        ])
          AppCard(
            onTap: () {},
            child: Row(
              children: [
                const IconCircle(
                  'upload',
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
                      Text(s.$1.tr(context), style: AppText.bodyLarge),
                      Text(s.$2.tr(context), style: AppText.caption),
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
