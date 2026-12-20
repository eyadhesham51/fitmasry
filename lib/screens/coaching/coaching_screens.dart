import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../routes.dart';
import 'human_coaching_screen.dart' show RadioDot;

class Coach {
  const Coach(this.letter, this.name, this.specialty, this.rating, this.price);
  final String letter, name, specialty, rating, price;
}

const coaches = [
  Coach(
    'K',
    'Coach Karim Hassan',
    'Muscle building · 8 yrs',
    '4.9 (212)',
    '399',
  ),
  Coach(
    'S',
    'Coach Sara Adel',
    'Fat loss & nutrition · 6 yrs',
    '4.8 (164)',
    '449',
  ),
  Coach(
    'O',
    'Coach Omar Nabil',
    'Strength training · 10 yrs',
    '4.9 (301)',
    '549',
  ),
];

Widget _checkLine(BuildContext context, String text, {double size = 32}) =>
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          IconCircle(
            'check',
            size: size,
            iconSize: size / 2,
            bg: AppColors.successSoft,
            fg: AppColors.success,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text.tr(context),
              style: AppText.body.copyWith(color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );

/// 33 Coaching intro.
class CoachingIntroScreen extends StatelessWidget {
  const CoachingIntroScreen({super.key});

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
            'Find my coach',
            onPressed: () => Navigator.pushNamed(context, Routes.coachList),
          ),
          const SizedBox(height: 10),
          SecondaryButton(
            'Maybe later',
            onPressed: () => Navigator.maybePop(context),
          ),
        ],
      ),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.navy,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 52,
                width: 132,
                child: Stack(
                  children: [
                    for (var i = 0; i < 3; i++)
                      PositionedDirectional(
                        start: i * 40.0,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.navy, width: 3),
                          ),
                          child: LetterAvatar(
                            ['K', 'S', 'O'][i],
                            size: 46,
                            bg: [
                              AppColors.primary,
                              AppColors.gold,
                              AppColors.protein,
                            ][i],
                            fg: AppColors.onDark,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Want a real coach?'.tr(context),
                style: AppText.h1.copyWith(color: AppColors.onDark),
              ),
              const SizedBox(height: 6),
              Text(
                'Your AI plan is a great start. A coach takes it further, with feedback made for you.'
                    .tr(context),
                style: AppText.body.copyWith(color: AppColors.navySoft),
              ),
            ],
          ),
        ),
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _checkLine(
                context,
                'Personal feedback on your workouts and meals',
              ),
              _checkLine(context, 'Weekly video check-in'),
              _checkLine(
                context,
                'Plans adjusted by a human, not just the app',
              ),
              _checkLine(context, 'Chat with your coach any time'),
            ],
          ),
        ),
        Row(
          children: [
            const AppIcon('calendar', size: 20, color: AppColors.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'From 399 EGP / month · cancel anytime'.tr(context),
                style: AppText.caption,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// 34 Coach list with search and filters.
class CoachListScreen extends StatefulWidget {
  const CoachListScreen({super.key});

  @override
  State<CoachListScreen> createState() => _CoachListScreenState();
}

class _CoachListScreenState extends State<CoachListScreen> {
  String _filter = 'All';
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final list = coaches.where((c) {
      final matchesQuery =
          _query.isEmpty ||
          c.name.toLowerCase().contains(_query.toLowerCase()) ||
          c.name.tr(context).contains(_query);
      final matchesFilter = switch (_filter) {
        'Muscle building' => c.specialty.startsWith('Muscle'),
        'Fat loss' => c.specialty.startsWith('Fat'),
        'Strength' => c.specialty.startsWith('Strength'),
        _ => true,
      };
      return matchesQuery && matchesFilter;
    }).toList();
    return ScreenScaffold(
      gap: 14,
      header: const TitleBar('Find your coach'),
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
                  onChanged: (v) => setState(() => _query = v),
                  style: AppText.body.copyWith(color: AppColors.textPrimary),
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    hintText: 'Search coaches'.tr(context),
                    hintStyle: AppText.body,
                  ),
                ),
              ),
            ],
          ),
        ),
        ChipGroup(
          expand: false,
          options: const [
            'All',
            'Muscle building',
            'Fat loss',
            'Strength',
            'Women only',
          ],
          selected: _filter,
          onChanged: (v) => setState(() => _filter = v),
        ),
        for (final c in list)
          AppCard(
            onTap: () =>
                Navigator.pushNamed(context, Routes.coachProfile, arguments: c),
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                LetterAvatar(
                  c.letter,
                  size: 56,
                  bg: AppColors.primarySoft,
                  fg: AppColors.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.name.tr(context), style: AppText.bodyLarge),
                      Text(c.specialty.tr(context), style: AppText.caption),
                      Row(
                        children: [
                          const AppIcon(
                            'star',
                            size: 14,
                            color: AppColors.gold,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              c.rating,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.caption.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('from'.tr(context), style: AppText.caption),
                    Text(c.price, style: AppText.h2),
                    Text('EGP / mo'.tr(context), style: AppText.caption),
                  ],
                ),
              ],
            ),
          ),
        if (list.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 40),
            child: Text(
              'No coaches match yet.'.tr(context),
              style: AppText.body,
              textAlign: TextAlign.center,
            ),
          ),
      ],
    );
  }
}

/// 35 Coach profile.
class CoachProfileScreen extends StatelessWidget {
  const CoachProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c =
        (ModalRoute.of(context)?.settings.arguments as Coach?) ?? coaches.first;
    return ScreenScaffold(
      gap: 14,
      header: const TitleBar('Coach profile'),
      bottom: PrimaryButton(
        'See plans',
        onPressed: () =>
            Navigator.pushNamed(context, Routes.coachingPlans, arguments: c),
      ),
      children: [
        Row(
          children: [
            LetterAvatar(
              c.letter,
              size: 72,
              bg: AppColors.primary,
              fg: AppColors.onDark,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    c.name.tr(context),
                    style: AppText.h1.copyWith(fontSize: 22),
                  ),
                  Text(c.specialty.tr(context), style: AppText.caption),
                ],
              ),
            ),
          ],
        ),
        Row(
          children: [
            for (final s in [
              (c.rating.split(' ').first, 'Rating'),
              ('240', 'Clients'),
              ('8 yrs', 'Experience'),
            ]) ...[
              if (s.$2 != 'Rating') const SizedBox(width: 10),
              Expanded(
                child: AppCard(
                  padding: const EdgeInsets.symmetric(vertical: 14),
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
        Text('About'.tr(context), style: AppText.h2),
        Text(
          'Certified strength coach. I build simple plans around Egyptian food and help you stay consistent.'
              .tr(context),
          style: AppText.body,
        ),
        const Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            AppChip('Muscle gain'),
            AppChip('Fat loss'),
            AppChip('Beginners'),
          ],
        ),
        Text('Reviews'.tr(context), style: AppText.h2),
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  for (var i = 0; i < 5; i++)
                    const AppIcon('star', size: 14, color: AppColors.gold),
                  const SizedBox(width: 8),
                  Text('Mohamed S.'.tr(context), style: AppText.label),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Lost 9 kg in 3 months. Karim adjusted my plan every week and always replied fast.'
                    .tr(context),
                style: AppText.body.copyWith(color: AppColors.textPrimary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PlanDef {
  const _PlanDef(this.name, this.price, this.features, {this.popular = false});
  final String name, price;
  final List<String> features;
  final bool popular;
}

const _plans = [
  _PlanDef('Basic', '399', ['Chat with your coach', 'Monthly plan review']),
  _PlanDef('Pro', '699', [
    'Everything in Basic',
    'Weekly video check-in',
    'Workout and meal edits',
  ], popular: true),
  _PlanDef('Elite', '1,199', [
    'Everything in Pro',
    'Daily follow-up',
    'Priority replies',
  ]),
];

/// 36 Coaching plans.
class CoachingPlansScreen extends StatefulWidget {
  const CoachingPlansScreen({super.key});

  @override
  State<CoachingPlansScreen> createState() => _CoachingPlansScreenState();
}

class _CoachingPlansScreenState extends State<CoachingPlansScreen> {
  int _sel = 1;

  @override
  Widget build(BuildContext context) {
    final ar = AppScope.of(context).isArabic;
    final p = _plans[_sel];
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
                Text('Choose your plan'.tr(context), style: AppText.h1),
                Text(
                  'with Coach Karim Hassan'.tr(context),
                  style: AppText.caption,
                ),
              ],
            ),
          ),
        ],
      ),
      bottom: PrimaryButton(
        ar ? 'اشترك في ${p.name.tr(context)}' : 'Subscribe to ${p.name}',
        onPressed: () =>
            Navigator.pushNamed(context, Routes.checkout, arguments: _sel),
      ),
      children: [
        for (var i = 0; i < _plans.length; i++)
          AppCard(
            onTap: () => setState(() => _sel = i),
            padding: const EdgeInsets.all(16),
            color: i == _sel ? AppColors.primarySoft : AppColors.card,
            borderColor: i == _sel ? AppColors.primary : AppColors.border,
            borderWidth: i == _sel ? 2 : 1,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RadioDot(selected: i == _sel),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(_plans[i].name.tr(context), style: AppText.h2),
                          if (_plans[i].popular)
                            const Pill(
                              'Most popular',
                              bg: AppColors.goldSoft,
                              fg: AppColors.textPrimary,
                            ),
                        ],
                      ),
                      for (final f in _plans[i].features)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Row(
                            children: [
                              const AppIcon(
                                'check',
                                size: 14,
                                color: AppColors.success,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  f.tr(context),
                                  style: AppText.caption,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(_plans[i].price, style: AppText.h2),
                    Text('EGP / month'.tr(context), style: AppText.caption),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// 37 Checkout with Egyptian payment methods.
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _method = 0;
  static const _methods = [
    ('card', 'Credit / debit card', 'Visa · Mastercard · Meeza'),
    ('swap', 'InstaPay', 'Pay from your bank app'),
    ('phone', 'Vodafone Cash', 'Mobile wallet'),
    ('store', 'Fawry', 'Pay at any outlet'),
  ];

  @override
  Widget build(BuildContext context) {
    final ar = AppScope.of(context).isArabic;
    final planIdx = (ModalRoute.of(context)?.settings.arguments as int?) ?? 1;
    final plan = _plans[planIdx.clamp(0, 2)];
    return ScreenScaffold(
      gap: 12,
      header: const TitleBar('Payment'),
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrimaryButton(
            ar ? 'ادفع ${plan.price} ج.م' : 'Pay ${plan.price} EGP',
            onPressed: () => Navigator.pushReplacementNamed(
              context,
              Routes.subscriptionSuccess,
              arguments: planIdx,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppIcon('lock', size: 14, color: AppColors.textSecondary),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  'Secure payment · cancel anytime'.tr(context),
                  style: AppText.caption,
                ),
              ),
            ],
          ),
        ],
      ),
      children: [
        AppCard(
          child: Row(
            children: [
              const LetterAvatar(
                'K',
                size: 48,
                bg: AppColors.primary,
                fg: AppColors.onDark,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ar
                          ? 'باقة ${plan.name.tr(context)} · شهر واحد'
                          : '${plan.name} plan · 1 month',
                      style: AppText.bodyLarge,
                    ),
                    Text(
                      'with Coach Karim Hassan'.tr(context),
                      style: AppText.caption,
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  Text(plan.price, style: AppText.h2),
                  Text('EGP'.tr(context), style: AppText.caption),
                ],
              ),
            ],
          ),
        ),
        Text('Payment method'.tr(context), style: AppText.h2),
        for (var i = 0; i < _methods.length; i++)
          AppCard(
            onTap: () => setState(() => _method = i),
            borderColor: i == _method ? AppColors.primary : AppColors.border,
            borderWidth: i == _method ? 2 : 1,
            child: Row(
              children: [
                IconCircle(
                  _methods[i].$1,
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
                        _methods[i].$2.tr(context),
                        style: AppText.bodyLarge,
                      ),
                      Text(_methods[i].$3.tr(context), style: AppText.caption),
                    ],
                  ),
                ),
                RadioDot(selected: i == _method),
              ],
            ),
          ),
        AppCard(
          onTap: () {},
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              const AppIcon('tag', size: 18, color: AppColors.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Add promo code'.tr(context),
                  style: AppText.label.copyWith(color: AppColors.primary),
                ),
              ),
              const AppIcon('chevR', size: 20, color: AppColors.textSecondary),
            ],
          ),
        ),
        Row(
          children: [
            Expanded(child: Text('Total'.tr(context), style: AppText.h2)),
            Text(
              ar ? '${plan.price} ج.م' : '${plan.price} EGP',
              style: AppText.h1.copyWith(fontSize: 22),
            ),
          ],
        ),
      ],
    );
  }
}

/// 38 Subscription success.
class SubscriptionSuccessScreen extends StatelessWidget {
  const SubscriptionSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ar = AppScope.of(context).isArabic;
    final planIdx = (ModalRoute.of(context)?.settings.arguments as int?) ?? 1;
    final plan = _plans[planIdx.clamp(0, 2)];
    return ScreenScaffold(
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrimaryButton(
            'Message my coach',
            onPressed: () =>
                Navigator.pushReplacementNamed(context, Routes.coachChat),
          ),
          const SizedBox(height: 10),
          SecondaryButton(
            'Back to home',
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.home,
              (_) => false,
            ),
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
          'You’re all set!'.tr(context),
          style: AppText.h1,
          textAlign: TextAlign.center,
        ),
        Text(
          'Your coach will contact you within 24 hours.'.tr(context),
          style: AppText.body,
          textAlign: TextAlign.center,
        ),
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  const LetterAvatar(
                    'K',
                    size: 48,
                    bg: AppColors.primary,
                    fg: AppColors.onDark,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Coach Karim Hassan'.tr(context),
                          style: AppText.bodyLarge,
                        ),
                        Text(
                          ar
                              ? 'باقة ${plan.name.tr(context)} · ${plan.price} ج.م / شهر'
                              : '${plan.name} plan · ${plan.price} EGP / month',
                          style: AppText.caption,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: 24, color: AppColors.border),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Next payment'.tr(context),
                      style: AppText.caption,
                    ),
                  ),
                  Text('Dec 1, 2026'.tr(context), style: AppText.label),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 39 Coach chat.
class CoachChatScreen extends StatefulWidget {
  const CoachChatScreen({super.key});

  @override
  State<CoachChatScreen> createState() => _CoachChatScreenState();
}

class _CoachChatScreenState extends State<CoachChatScreen> {
  final _input = TextEditingController();
  final List<(bool, String)> _sent = [];

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final msgs = <(bool, String)>[
      (
        false,
        'Hi Ahmed! I reviewed your week. Great consistency on your workouts.',
      ),
      (true, 'Thanks coach! My shoulder felt a bit tight on overhead press.'),
      (
        false,
        'No problem. Let’s switch to landmine press for 2 weeks. I updated your plan.',
      ),
      ..._sent,
    ];
    Widget bubble(bool me, String text) => Align(
      alignment: me
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 270),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: me ? AppColors.navy : AppColors.card,
          border: me ? null : Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          text.tr(context),
          style: AppText.body.copyWith(
            color: me ? AppColors.onDark : AppColors.textPrimary,
          ),
        ),
      ),
    );
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 20, 8),
              child: Row(
                children: [
                  const BackChevron(),
                  const LetterAvatar(
                    'K',
                    size: 40,
                    bg: AppColors.primary,
                    fg: AppColors.onDark,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Coach Karim Hassan'.tr(context),
                          style: AppText.label.copyWith(fontSize: 15),
                        ),
                        Text(
                          'Online · replies within 1 hour'.tr(context),
                          style: AppText.caption.copyWith(
                            color: AppColors.success,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const IconCircle('video', size: 40, iconSize: 20),
                ],
              ),
            ),
            const Divider(height: 1, color: AppColors.border),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  for (final m in msgs.take(3)) bubble(m.$1, m.$2),
                  AppCard(
                    onTap: () =>
                        Navigator.pushNamed(context, Routes.workoutDay),
                    child: Row(
                      children: [
                        const IconCircle(
                          'file',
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
                                'Updated plan · Upper A'.tr(context),
                                style: AppText.label,
                              ),
                              Text(
                                'Tap to view changes'.tr(context),
                                style: AppText.caption,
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
                  const SizedBox(height: 12),
                  for (final m in msgs.skip(3)) bubble(m.$1, m.$2),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 51,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      alignment: AlignmentDirectional.centerStart,
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: AppColors.border, width: 1.5),
                      ),
                      child: TextField(
                        controller: _input,
                        style: AppText.body.copyWith(
                          color: AppColors.textPrimary,
                        ),
                        decoration: InputDecoration(
                          isCollapsed: true,
                          border: InputBorder.none,
                          hintText: 'Message your coach…'.tr(context),
                          hintStyle: AppText.body,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Material(
                    color: AppColors.primary,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () {
                        if (_input.text.trim().isEmpty) return;
                        setState(() => _sent.add((true, _input.text.trim())));
                        _input.clear();
                      },
                      child: const SizedBox(
                        width: 48,
                        height: 48,
                        child: Center(
                          child: AppIcon(
                            'send',
                            size: 22,
                            color: AppColors.onDark,
                          ),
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
    );
  }
}

/// 40 Apply as coach.
class ApplyCoachScreen extends StatelessWidget {
  const ApplyCoachScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Widget perk(String icon, String title, String body) => AppCard(
      child: Row(
        children: [
          IconCircle(icon, size: 44, iconSize: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title.tr(context), style: AppText.bodyLarge),
                Text(body.tr(context), style: AppText.caption),
              ],
            ),
          ),
        ],
      ),
    );
    return ScreenScaffold(
      gap: 12,
      header: const TitleBar('Become a coach'),
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrimaryButton(
            'Apply now',
            icon: 'link',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'The application form will open in your browser.'.tr(
                      context,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 8),
          Text(
            'Opens the form in your browser'.tr(context),
            style: AppText.caption,
          ),
        ],
      ),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.navy,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const IconCircle(
                'dumbbell',
                size: 56,
                iconSize: 28,
                bg: AppColors.primary,
                fg: AppColors.onDark,
              ),
              const SizedBox(height: 14),
              Text(
                'Coach clients across Egypt'.tr(context),
                style: AppText.h1.copyWith(color: AppColors.onDark),
              ),
              const SizedBox(height: 6),
              Text(
                'Share your experience, build your client list and get paid monthly.'
                    .tr(context),
                style: AppText.body.copyWith(color: AppColors.navySoft),
              ),
            ],
          ),
        ),
        perk(
          'users',
          'Reach new clients',
          'We bring members who want a real coach.',
        ),
        perk(
          'trend',
          'Track every client',
          'See their progress, plans and check-ins in one place.',
        ),
        Row(
          children: [
            const AppIcon('link', size: 20, color: AppColors.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Fill in a short application. We review it within 3 days.'.tr(
                  context,
                ),
                style: AppText.caption,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
