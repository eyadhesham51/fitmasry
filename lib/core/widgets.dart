import 'package:flutter/material.dart';

import 'app_icons.dart';
import 'app_state.dart';
import 'theme.dart';

/// Button/Primary: orange, 56 tall, radius 16.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton(
    this.label, {
    super.key,
    this.onPressed,
    this.icon,
    this.color = AppColors.primary,
  });
  final String label;
  final VoidCallback? onPressed;
  final String? icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: Material(
        color: onPressed == null ? color.withValues(alpha: 0.45) : color,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                AppIcon(icon!, size: 20, color: AppColors.onDark),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  label.tr(context),
                  style: AppText.button,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Button/Secondary: white with 1.5 border, navy label.
class SecondaryButton extends StatelessWidget {
  const SecondaryButton(this.label, {super.key, this.onPressed, this.icon});
  final String label;
  final VoidCallback? onPressed;
  final String? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: Material(
        color: AppColors.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.border, width: 1.5),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                AppIcon(icon!, size: 20, color: AppColors.textPrimary),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  label.tr(context),
                  style: AppText.button.copyWith(color: AppColors.textPrimary),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Chip/Default and Chip/Selected.
class AppChip extends StatelessWidget {
  const AppChip(
    this.label, {
    super.key,
    this.selected = false,
    this.onTap,
    this.icon,
    this.expand = false,
  });
  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final String? icon;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? AppColors.onDark : AppColors.textPrimary;
    final chip = AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: selected ? AppColors.navy : AppColors.card,
        borderRadius: BorderRadius.circular(999),
        border: selected
            ? null
            : Border.all(color: AppColors.border, width: 1.5),
      ),
      child: Row(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            AppIcon(icon!, size: 16, color: fg),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label.tr(context),
              style: AppText.label.copyWith(color: fg),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: chip,
    );
  }
}

/// A row of chips where exactly one is selected.
class ChipGroup extends StatelessWidget {
  const ChipGroup({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.expand = true,
  });
  final List<String> options;
  final String selected;
  final ValueChanged<String> onChanged;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    if (!expand) {
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final o in options)
            AppChip(o, selected: o == selected, onTap: () => onChanged(o)),
        ],
      );
    }
    return Row(
      children: [
        for (var i = 0; i < options.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: AppChip(
              options[i],
              expand: true,
              selected: options[i] == selected,
              onTap: () => onChanged(options[i]),
            ),
          ),
        ],
      ],
    );
  }
}

/// Multi-select chips that wrap.
class MultiChipGroup extends StatelessWidget {
  const MultiChipGroup({
    super.key,
    required this.options,
    required this.selected,
    required this.onToggle,
  });
  final List<String> options;
  final Set<String> selected;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final o in options)
          AppChip(o, selected: selected.contains(o), onTap: () => onToggle(o)),
      ],
    );
  }
}

/// White card with border (surface/card + surface/border).
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.radius = 20,
    this.onTap,
    this.color = AppColors.card,
    this.borderColor = AppColors.border,
    this.borderWidth = 1,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final VoidCallback? onTap;
  final Color color;
  final Color? borderColor;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: borderColor == null
          ? BorderSide.none
          : BorderSide(color: borderColor!, width: borderWidth),
    );
    return Material(
      color: color,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Round icon badge.
class IconCircle extends StatelessWidget {
  const IconCircle(
    this.icon, {
    super.key,
    this.size = 52,
    this.iconSize,
    this.bg = AppColors.primarySoft,
    this.fg = AppColors.primary,
  });
  final String icon;
  final double size;
  final double? iconSize;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: AppIcon(icon, size: iconSize ?? size / 2, color: fg),
    );
  }
}

/// Round letter avatar.
class LetterAvatar extends StatelessWidget {
  const LetterAvatar(
    this.letter, {
    super.key,
    this.size = 44,
    this.bg = AppColors.navySoft,
    this.fg = AppColors.textPrimary,
  });
  final String letter;
  final double size;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: Text(
        letter.tr(context),
        style: AppText.h2.copyWith(color: fg, fontSize: size * 0.41),
      ),
    );
  }
}

/// Pill progress bar (value 0..1).
class PillProgress extends StatelessWidget {
  const PillProgress(
    this.value, {
    super.key,
    this.height = 8,
    this.color = AppColors.primary,
    this.track = AppColors.border,
  });
  final double value;
  final double height;
  final Color color;
  final Color track;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: SizedBox(
        height: height,
        child: Stack(
          children: [
            Positioned.fill(child: ColoredBox(color: track)),
            FractionallySizedBox(
              widthFactor: value.clamp(0, 1),
              alignment: AlignmentDirectional.centerStart,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const SizedBox.expand(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Card row: icon badge, title, subtitle and chevron.
class RowCard extends StatelessWidget {
  const RowCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.iconBg = AppColors.primarySoft,
    this.iconFg = AppColors.primary,
    this.onTap,
    this.trailing,
  });
  final String icon;
  final String title;
  final String subtitle;
  final Color iconBg;
  final Color iconFg;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          IconCircle(icon, bg: iconBg, fg: iconFg),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title.tr(context), style: AppText.bodyLarge),
                Text(subtitle.tr(context), style: AppText.caption),
              ],
            ),
          ),
          trailing ??
              const AppIcon('chevR', size: 20, color: AppColors.textSecondary),
        ],
      ),
    );
  }
}

/// Top bar used on inner screens: back chevron, centered title, optional action.
class TopBar extends StatelessWidget {
  const TopBar({
    super.key,
    this.title,
    this.action,
    this.onBack,
    this.showBack = true,
  });
  final String? title;
  final Widget? action;
  final VoidCallback? onBack;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Row(
        children: [
          if (showBack)
            BackChevron(onTap: onBack)
          else
            const SizedBox(width: 44),
          Expanded(
            child: title == null
                ? const SizedBox()
                : Text(
                    title!.tr(context),
                    style: AppText.h2,
                    textAlign: TextAlign.center,
                  ),
          ),
          SizedBox(width: 44, child: action),
        ],
      ),
    );
  }
}

class BackChevron extends StatelessWidget {
  const BackChevron({super.key, this.onTap});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onTap ?? () => Navigator.maybePop(context),
      radius: 24,
      child: const SizedBox(
        width: 44,
        height: 44,
        child: Center(child: AppIcon('chevL', size: 24)),
      ),
    );
  }
}

/// Step header used in onboarding: back, progress pill and "n/total".
class StepHeader extends StatelessWidget {
  const StepHeader({
    super.key,
    required this.step,
    required this.total,
    this.onBack,
  });
  final int step;
  final int total;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkResponse(
          onTap: onBack ?? () => Navigator.maybePop(context),
          child: const AppIcon('chevL', size: 24),
        ),
        const SizedBox(width: 12),
        Expanded(child: PillProgress(step / total)),
        const SizedBox(width: 12),
        Text(
          '$step/$total',
          style: AppText.label.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

/// Small rounded tag / badge.
class Pill extends StatelessWidget {
  const Pill(
    this.label, {
    super.key,
    this.bg = AppColors.primarySoft,
    this.fg = AppColors.primary,
    this.icon,
  });
  final String label;
  final Color bg;
  final Color fg;
  final String? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            AppIcon(icon!, size: 14, color: fg),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label.tr(context),
              style: AppText.caption.copyWith(
                color: fg,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

/// Section title (Heading/H2).
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.trailing});
  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(text.tr(context), style: AppText.h2)),
        ?trailing,
      ],
    );
  }
}

/// Text field styled like the Figma inputs.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    this.hint,
    this.icon,
    this.obscure = false,
    this.keyboardType,
    this.prefix,
    this.suffix,
    this.controller,
  });
  final String label;
  final String? hint;
  final String? icon;
  final bool obscure;
  final TextInputType? keyboardType;
  final Widget? prefix;
  final Widget? suffix;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.tr(context), style: AppText.label),
        const SizedBox(height: 8),
        Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border, width: 1.5),
          ),
          child: Row(
            children: [
              if (icon != null) ...[
                AppIcon(icon!, size: 20, color: AppColors.textSecondary),
                const SizedBox(width: 10),
              ],
              ?prefix,
              Expanded(
                child: TextField(
                  controller: controller,
                  obscureText: obscure,
                  keyboardType: keyboardType,
                  style: AppText.bodyLarge.copyWith(fontSize: 15),
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    hintText: hint?.tr(context),
                    hintStyle: AppText.bodyLarge.copyWith(
                      fontSize: 15,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
              ?suffix,
            ],
          ),
        ),
      ],
    );
  }
}

/// Scrollable screen body with a pinned bottom area (e.g. primary button).
class ScreenScaffold extends StatelessWidget {
  const ScreenScaffold({
    super.key,
    required this.children,
    this.bottom,
    this.padding = const EdgeInsets.fromLTRB(20, 12, 20, 16),
    this.gap = 16,
    this.background = AppColors.bg,
    this.header,
  });
  final List<Widget> children;
  final Widget? bottom;
  final Widget? header;
  final EdgeInsets padding;
  final double gap;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        bottom: bottom == null,
        child: Column(
          children: [
            if (header != null)
              Padding(
                padding: EdgeInsets.fromLTRB(
                  padding.left,
                  padding.top,
                  padding.right,
                  0,
                ),
                child: header,
              ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  padding.left,
                  header == null ? padding.top : gap,
                  padding.right,
                  padding.bottom,
                ),
                children: [
                  for (var i = 0; i < children.length; i++) ...[
                    if (i > 0) SizedBox(height: gap),
                    children[i],
                  ],
                ],
              ),
            ),
            if (bottom != null)
              SafeArea(
                top: false,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    padding.left,
                    8,
                    padding.right,
                    16,
                  ),
                  child: bottom,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Back chevron + H2 title, start aligned (inner screen header).
class TitleBar extends StatelessWidget {
  const TitleBar(this.title, {super.key, this.action});
  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const BackChevron(),
        Expanded(child: Text(title.tr(context), style: AppText.h2)),
        ?action,
      ],
    );
  }
}
