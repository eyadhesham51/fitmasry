import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../routes.dart';

/// 10 Sign up.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool _agree = false;
  bool _hide = true;

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      header: const Align(
        alignment: AlignmentDirectional.centerStart,
        child: BackChevron(),
      ),
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrimaryButton(
            'Create account',
            onPressed: _agree
                ? () => Navigator.pushNamed(context, Routes.verifyPhone)
                : null,
          ),
          const SizedBox(height: 12),
          _SwitchLine(
            question: 'Already have an account?',
            action: 'Log in',
            onTap: () => Navigator.pushReplacementNamed(context, Routes.logIn),
          ),
        ],
      ),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Create your account'.tr(context), style: AppText.h1),
            const SizedBox(height: 8),
            Text(
              'Join to get a plan built for you. We’ll reach you by phone or email.'
                  .tr(context),
              style: AppText.body,
            ),
          ],
        ),
        const AppTextField(
          label: 'Full name',
          icon: 'user',
          hint: 'Ahmed Samir',
        ),
        AppTextField(
          label: 'Mobile number',
          hint: '100 123 4567',
          keyboardType: TextInputType.phone,
          prefix: Padding(
            padding: const EdgeInsetsDirectional.only(end: 10),
            child: Text(
              '+20',
              textDirection: TextDirection.ltr,
              style: AppText.label,
            ),
          ),
        ),
        const AppTextField(
          label: 'Email',
          icon: 'mail',
          hint: 'ahmed@email.com',
          keyboardType: TextInputType.emailAddress,
        ),
        AppTextField(
          label: 'Password',
          icon: 'lock',
          obscure: _hide,
          suffix: InkResponse(
            onTap: () => setState(() => _hide = !_hide),
            child: const AppIcon(
              'eye',
              size: 20,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        CheckRow(
          label: 'I agree to the Terms and Privacy Policy',
          value: _agree,
          onChanged: (v) => setState(() => _agree = v),
        ),
      ],
    );
  }
}

/// 11 Verify phone: 6-digit OTP.
class VerifyPhoneScreen extends StatefulWidget {
  const VerifyPhoneScreen({super.key});

  @override
  State<VerifyPhoneScreen> createState() => _VerifyPhoneScreenState();
}

class _VerifyPhoneScreenState extends State<VerifyPhoneScreen> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final code = _controller.text;
    return ScreenScaffold(
      header: const Align(
        alignment: AlignmentDirectional.centerStart,
        child: BackChevron(),
      ),
      bottom: PrimaryButton(
        'Verify',
        onPressed: code.length == 6
            ? () => Navigator.pushNamed(context, Routes.setupAbout)
            : null,
      ),
      children: [
        const Center(child: IconCircle('phone', size: 80, iconSize: 36)),
        Text(
          'Verify your phone'.tr(context),
          style: AppText.h1,
          textAlign: TextAlign.center,
        ),
        Text(
          'Enter the 6-digit code we sent to'.tr(context),
          style: AppText.body,
          textAlign: TextAlign.center,
        ),
        Text(
          '+20 100 123 4567',
          style: AppText.body,
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
        ),
        // Hidden field drives the six boxes; codes are always entered left to right.
        GestureDetector(
          onTap: () => _focus.requestFocus(),
          child: Stack(
            children: [
              Opacity(
                opacity: 0,
                child: TextField(
                  controller: _controller,
                  focusNode: _focus,
                  autofocus: true,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (_) => setState(() {}),
                ),
              ),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (var i = 0; i < 6; i++)
                      Flexible(
                        child: Container(
                          width: 50,
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          height: 56,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: i == code.length
                                  ? AppColors.primary
                                  : AppColors.border,
                              width: i == code.length ? 2 : 1.5,
                            ),
                          ),
                          child: Text(
                            i < code.length ? code[i] : '',
                            style: AppText.h1,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Text(
          'Resend code in 0:42'.tr(context),
          style: AppText.body,
          textAlign: TextAlign.center,
        ),
        Center(
          child: TextButton(
            onPressed: () => Navigator.maybePop(context),
            child: Text(
              'Wrong number?'.tr(context),
              style: AppText.label.copyWith(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }
}

/// 12 Log in.
class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  bool _hide = true;

  @override
  Widget build(BuildContext context) {
    void goHome() =>
        Navigator.pushNamedAndRemoveUntil(context, Routes.home, (_) => false);
    return ScreenScaffold(
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrimaryButton('Log in', onPressed: goHome),
          const SizedBox(height: 12),
          Row(
            children: [
              const Expanded(child: Divider(color: AppColors.border)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text('or'.tr(context), style: AppText.caption),
              ),
              const Expanded(child: Divider(color: AppColors.border)),
            ],
          ),
          const SizedBox(height: 12),
          SecondaryButton(
            'Continue with SMS code',
            onPressed: () => Navigator.pushNamed(context, Routes.verifyPhone),
          ),
          const SizedBox(height: 12),
          _SwitchLine(
            question: 'New here?',
            action: 'Create account',
            onTap: () => Navigator.pushReplacementNamed(context, Routes.signUp),
          ),
        ],
      ),
      children: [
        Row(
          children: [
            const IconCircle(
              'dumbbell',
              size: 40,
              iconSize: 22,
              bg: AppColors.primary,
              fg: AppColors.onDark,
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                'FitMasry'.tr(context),
                style: AppText.h2.copyWith(fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome back'.tr(context), style: AppText.h1),
            const SizedBox(height: 8),
            Text(
              'Log in to continue your plan.'.tr(context),
              style: AppText.body,
            ),
          ],
        ),
        const AppTextField(
          label: 'Phone or email',
          icon: 'user',
          hint: 'ahmed@email.com',
        ),
        AppTextField(
          label: 'Password',
          icon: 'lock',
          obscure: _hide,
          suffix: InkResponse(
            onTap: () => setState(() => _hide = !_hide),
            child: const AppIcon(
              'eye',
              size: 20,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: Text(
            'Forgot password?'.tr(context),
            style: AppText.caption.copyWith(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}

class _SwitchLine extends StatelessWidget {
  const _SwitchLine({
    required this.question,
    required this.action,
    required this.onTap,
  });
  final String question;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 6,
      children: [
        Text(question.tr(context), style: AppText.caption),
        GestureDetector(
          onTap: onTap,
          child: Text(
            action.tr(context),
            style: AppText.caption.copyWith(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}

/// Checkbox row with label.
class CheckRow extends StatelessWidget {
  const CheckRow({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChanged(!value),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: value ? AppColors.primary : AppColors.card,
              borderRadius: BorderRadius.circular(6),
              border: value
                  ? null
                  : Border.all(color: AppColors.border, width: 1.5),
            ),
            child: value
                ? const Center(
                    child: AppIcon('check', size: 14, color: AppColors.onDark),
                  )
                : null,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label.tr(context),
              style: AppText.caption.copyWith(color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
