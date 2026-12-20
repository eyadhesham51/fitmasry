import 'package:flutter/material.dart';

import '../../core/app_icons.dart';
import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../services/ai_assistant.dart';

class _Msg {
  _Msg.user(this.text) : fromUser = true, reply = null;
  _Msg.bot(AssistantReply this.reply) : fromUser = false, text = reply.text;
  final bool fromUser;
  final String text;
  final AssistantReply? reply;
}

/// 25 Diet chatbot, including the 49 AI safety reply.
class DietChatScreen extends StatefulWidget {
  const DietChatScreen({super.key, this.assistant});
  final DietAssistant? assistant;

  @override
  State<DietChatScreen> createState() => _DietChatScreenState();
}

class _DietChatScreenState extends State<DietChatScreen> {
  late final DietAssistant _ai = widget.assistant ?? LocalDietAssistant();
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final List<_Msg> _msgs = [];
  bool _typing = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_msgs.isEmpty) {
      final ar = AppScope.read(context).isArabic;
      _msgs.add(
        _Msg.bot(
          AssistantReply(
            ar
                ? 'أهلًا أحمد! خطتك اليوم 2,100 سعرة. اسألني أي حاجة عن أكلك.'
                : 'Hi Ahmed! Your plan is 2,100 kcal today. Ask me anything about your food.',
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _send(String text) async {
    final t = text.trim();
    if (t.isEmpty || _typing) return;
    final ar = AppScope.read(context).isArabic;
    setState(() {
      _msgs.add(_Msg.user(t));
      _typing = true;
      _input.clear();
    });
    _toBottom();
    final r = await _ai.reply(t, arabic: ar);
    if (!mounted) return;
    setState(() {
      _msgs.add(_Msg.bot(r));
      _typing = false;
    });
    _toBottom();
  }

  void _toBottom() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (_scroll.hasClients) {
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  });

  @override
  Widget build(BuildContext context) {
    const suggestions = [
      'I don’t eat chicken',
      'Cheaper meals',
      'More protein',
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 20, 8),
              child: Row(
                children: [
                  const BackChevron(),
                  const IconCircle('sparkles', size: 40, iconSize: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Diet assistant'.tr(context), style: AppText.h2),
                        Text(
                          (_typing ? 'Typing…' : 'Online').tr(context),
                          style: AppText.caption.copyWith(
                            color: AppColors.success,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: AppColors.border),
            Expanded(
              child: ListView.builder(
                controller: _scroll,
                padding: const EdgeInsets.all(20),
                itemCount: _msgs.length,
                itemBuilder: (context, i) => _Bubble(msg: _msgs[i]),
              ),
            ),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  for (final s in suggestions)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: AppChip(s, onTap: () => _send(s.tr(context))),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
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
                        textInputAction: TextInputAction.send,
                        onSubmitted: _send,
                        style: AppText.body.copyWith(
                          color: AppColors.textPrimary,
                        ),
                        decoration: InputDecoration(
                          isCollapsed: true,
                          border: InputBorder.none,
                          hintText: 'Type your message…'.tr(context),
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
                      onTap: () => _send(_input.text),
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

class _Bubble extends StatelessWidget {
  const _Bubble({required this.msg});
  final _Msg msg;

  @override
  Widget build(BuildContext context) {
    final user = msg.fromUser;
    final r = msg.reply;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: user
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 270),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: user ? AppColors.navy : AppColors.card,
                border: user ? null : Border.all(color: AppColors.border),
                borderRadius: BorderRadiusDirectional.only(
                  topStart: const Radius.circular(18),
                  topEnd: const Radius.circular(18),
                  bottomStart: Radius.circular(user ? 18 : 4),
                  bottomEnd: Radius.circular(user ? 4 : 18),
                ),
              ),
              child: Text(
                msg.text,
                style: AppText.body.copyWith(
                  color: user ? AppColors.onDark : AppColors.textPrimary,
                ),
              ),
            ),
          ),
          if (r?.update != null) ...[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.successSoft,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const AppIcon(
                        'check',
                        size: 16,
                        color: AppColors.success,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        r!.update!.$1,
                        style: AppText.label.copyWith(color: AppColors.success),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    r.update!.$2,
                    style: AppText.caption.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (r?.safetyLimit ?? false) ...[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.primary),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const AppIcon(
                        'alert',
                        size: 18,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Safe limit'.tr(context),
                        style: AppText.label.copyWith(color: AppColors.primary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Minimum: 1,780 kcal / day'.tr(context),
                    style: AppText.caption.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    'Your plan: 2,100 kcal / day'.tr(context),
                    style: AppText.caption.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 270),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  'A faster but safe option: 1,850 kcal with more steps. Want me to switch?'
                      .tr(context),
                  style: AppText.body.copyWith(color: AppColors.textPrimary),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
