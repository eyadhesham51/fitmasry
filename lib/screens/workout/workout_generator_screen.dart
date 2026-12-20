import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../routes.dart';

/// 04 Workout generator (Workouts tab root).
class WorkoutGeneratorScreen extends StatefulWidget {
  const WorkoutGeneratorScreen({super.key});

  @override
  State<WorkoutGeneratorScreen> createState() => _WorkoutGeneratorScreenState();
}

class _WorkoutGeneratorScreenState extends State<WorkoutGeneratorScreen> {
  // Week starts Saturday in Egypt: S S M T W T F.
  static const _days = ['S', 'S', 'M', 'T', 'W', 'T', 'F'];
  static const _daysAr = ['س', 'ح', 'ن', 'ث', 'ر', 'خ', 'ج'];
  final Set<int> _selectedDays = {0, 2, 4, 5};
  String _level = 'Intermediate';
  String _equipment = 'Full gym';
  String _length = '45 min';

  @override
  Widget build(BuildContext context) {
    final ar = AppScope.of(context).isArabic;
    final count = _selectedDays.length;
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              children: [
                Text('Workout generator'.tr(context), style: AppText.h1),
                const SizedBox(height: 18),
                Text(
                  'Tell us how you train and we’ll build your week.'.tr(
                    context,
                  ),
                  style: AppText.body,
                ),
                const SizedBox(height: 18),
                SectionTitle(
                  'Training days',
                  trailing: Text(
                    ar ? '$count أيام / أسبوع' : '$count days / week',
                    style: AppText.caption,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (var i = 0; i < 7; i++)
                      DayDot(
                        label: ar ? _daysAr[i] : _days[i],
                        selected: _selectedDays.contains(i),
                        onTap: () => setState(() {
                          _selectedDays.contains(i)
                              ? _selectedDays.remove(i)
                              : _selectedDays.add(i);
                        }),
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                const SectionTitle('Experience level'),
                const SizedBox(height: 10),
                ChipGroup(
                  expand: false,
                  options: const ['Beginner', 'Intermediate', 'Advanced'],
                  selected: _level,
                  onChanged: (v) => setState(() => _level = v),
                ),
                const SizedBox(height: 18),
                const SectionTitle('Equipment'),
                const SizedBox(height: 10),
                ChipGroup(
                  expand: false,
                  options: const ['Full gym', 'Dumbbells', 'Bodyweight'],
                  selected: _equipment,
                  onChanged: (v) => setState(() => _equipment = v),
                ),
                const SizedBox(height: 18),
                const SectionTitle('Session length'),
                const SizedBox(height: 10),
                ChipGroup(
                  expand: false,
                  options: const ['30 min', '45 min', '60 min'],
                  selected: _length,
                  onChanged: (v) => setState(() => _length = v),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              children: [
                PrimaryButton(
                  'Generate my plan',
                  onPressed: count == 0
                      ? null
                      : () => Navigator.pushNamed(context, Routes.weeklyPlan),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const AppIcon(
                      'sparkles',
                      size: 18,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Smart plan adapts to your progress'.tr(context),
                      style: AppText.caption,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Round 40px day toggle.
class DayDot extends StatelessWidget {
  const DayDot({
    super.key,
    required this.label,
    required this.selected,
    this.onTap,
    this.size = 40,
  });
  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.card,
          shape: BoxShape.circle,
          border: selected ? null : Border.all(color: AppColors.border),
        ),
        child: Text(
          label,
          style: AppText.label.copyWith(
            color: selected ? AppColors.onDark : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
