import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../routes.dart';

/// 09 Profile & settings, including the EN/AR language switch.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
        children: [
          Row(
            children: [
              const LetterAvatar(
                'A',
                size: 64,
                bg: AppColors.navy,
                fg: AppColors.onDark,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ahmed Samir'.tr(context), style: AppText.h1),
                    Text(
                      'Pro coaching · renews Nov 12'.tr(context),
                      style: AppText.caption,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(
                child: _BigStat(value: '18', label: 'Workouts'),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _BigStat(value: '6', label: 'Day streak'),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _BigStat(value: '-2.4', label: 'kg lost'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const IconCircle('globe', size: 36, iconSize: 18),
                    const SizedBox(width: 12),
                    Text('App language'.tr(context), style: AppText.bodyLarge),
                  ],
                ),
                const SizedBox(height: 14),
                LanguageSegment(
                  isArabic: app.isArabic,
                  onChanged: app.setLanguage,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SettingRow(
            icon: 'dumbbell',
            label: 'Goal',
            value: app.goal == 'build' ? 'Build muscle' : 'Lose fat',
            onTap: () => Navigator.pushNamed(context, Routes.goal),
          ),
          SettingRow(
            icon: 'star',
            label: 'Subscription',
            value: 'Pro',
            onTap: () => Navigator.pushNamed(context, Routes.coachingPlans),
          ),
          const SettingRow(icon: 'ruler', label: 'Units', value: 'kg / cm'),
          SettingRow(
            icon: 'bell',
            label: 'Notifications',
            value: app.notifications ? 'On' : 'Off',
            onTap: () => Navigator.pushNamed(context, Routes.reminders),
          ),
          SettingRow(
            icon: 'moon',
            label: 'Ramadan mode',
            value: app.ramadanMode ? 'On' : 'Off',
            onTap: () => Navigator.pushNamed(
              context,
              app.ramadanMode ? Routes.ramadanPlan : Routes.ramadanStarts,
            ),
          ),
          SettingRow(
            icon: 'user',
            label: 'Become a coach',
            value: 'Apply',
            onTap: () => Navigator.pushNamed(context, Routes.applyCoach),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.welcome,
              (_) => false,
            ),
            child: Text(
              'Log out'.tr(context),
              style: AppText.label.copyWith(color: AppColors.danger),
            ),
          ),
        ],
      ),
    );
  }
}

class _BigStat extends StatelessWidget {
  const _BigStat({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      child: Column(
        children: [
          Text(value, style: AppText.h1),
          Text(label.tr(context), style: AppText.caption),
        ],
      ),
    );
  }
}

/// English / العربية segmented switch.
class LanguageSegment extends StatelessWidget {
  const LanguageSegment({
    super.key,
    required this.isArabic,
    required this.onChanged,
  });
  final bool isArabic;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget seg(String label, String code, bool on) => Expanded(
      child: GestureDetector(
        onTap: () => onChanged(code),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: on ? AppColors.navy : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            label,
            style: AppText.label.copyWith(
              color: on ? AppColors.onDark : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.navySoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: [
          seg('English', 'en', !isArabic),
          seg('العربية', 'ar', isArabic),
        ],
      ),
    );
  }
}

/// Settings list row: icon badge, label, value, chevron.
class SettingRow extends StatelessWidget {
  const SettingRow({
    super.key,
    required this.icon,
    required this.label,
    this.value,
    this.onTap,
    this.trailing,
  });
  final String icon;
  final String label;
  final String? value;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AppCard(
        onTap: onTap,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            IconCircle(icon, size: 36, iconSize: 18),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label.tr(context),
                style: AppText.body.copyWith(color: AppColors.textPrimary),
              ),
            ),
            if (value != null) Text(value!.tr(context), style: AppText.caption),
            const SizedBox(width: 8),
            trailing ??
                const AppIcon(
                  'chevR',
                  size: 20,
                  color: AppColors.textSecondary,
                ),
          ],
        ),
      ),
    );
  }
}
