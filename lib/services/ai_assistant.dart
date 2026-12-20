/// Diet assistant used by the chatbot screen.
///
/// [LocalDietAssistant] answers on-device with simple rules, so the chat works
/// with no server. To use a real AI model later, implement [DietAssistant]
/// with a call to your own backend (never put an AI API key inside the app),
/// and pass it to the chat screen.
abstract class DietAssistant {
  Future<AssistantReply> reply(String message, {required bool arabic});
}

class AssistantReply {
  const AssistantReply(this.text, {this.update, this.safetyLimit = false});
  final String text;

  /// Optional "plan updated" card: (title, detail).
  final (String, String)? update;

  /// True when the request was below the safe calorie floor (screen 49).
  final bool safetyLimit;
}

/// Minimum calories the app will plan for this user (from their BMR).
const int safeMinimumKcal = 1780;
const int currentPlanKcal = 2100;

class LocalDietAssistant implements DietAssistant {
  @override
  Future<AssistantReply> reply(String message, {required bool arabic}) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    final m = message.toLowerCase();

    // Safety: refuse plans below the safe floor.
    final kcal = RegExp(
      r'(\d[\d,]{2,})',
    ).firstMatch(m)?.group(1)?.replaceAll(',', '');
    final asked = kcal == null ? null : int.tryParse(kcal);
    if (asked != null &&
        asked < safeMinimumKcal &&
        (m.contains('kcal') || m.contains('calor') || m.contains('سعر'))) {
      return AssistantReply(
        arabic
            ? 'لا أستطيع النزول عن $safeMinimumKcal سعرة يوميًا لأن هذا أقل من معدل الحرق الأساسي لجسمك وقد يضر عضلاتك وصحتك.'
            : "I can't go below $safeMinimumKcal kcal a day. That's under your body's basic needs (BMR) and could cost you muscle and energy.",
        safetyLimit: true,
      );
    }
    if (m.contains('chicken') || m.contains('فراخ')) {
      return AssistantReply(
        arabic
            ? 'تمام! بدّلت الفراخ المشوية بكفتة مشوية بنفس البروتين تقريبًا.'
            : 'Sure! I swapped grilled chicken for grilled kofta with about the same protein.',
        update: arabic
            ? ('تم تحديث الغداء', 'كفتة مشوية، أرز، سلطة · 610 سعرة')
            : ('Lunch updated', 'Grilled kofta, rice, salad · 610 kcal'),
      );
    }
    if (m.contains('cheap') ||
        m.contains('budget') ||
        m.contains('رخيص') ||
        m.contains('ميزانية')) {
      return AssistantReply(
        arabic
            ? 'جرّب فول وطعمية وعدس وبيض: بروتين عالٍ وسعر قليل. أقدر أعدّل خطتك كلها للميزانية الاقتصادية.'
            : 'Try ful, ta’meya, lentils and eggs: high protein, low cost. I can switch your whole plan to the economy budget.',
      );
    }
    if (m.contains('protein') || m.contains('بروتين')) {
      return AssistantReply(
        arabic
            ? 'هدفك 165 جم بروتين يوميًا. أسهل إضافات: بيض، زبادي يوناني، جبنة قريش، تونة.'
            : 'Your target is 165 g protein a day. Easy adds: eggs, Greek yogurt, cottage cheese (areesh) and tuna.',
      );
    }
    if (m.contains('ramadan') || m.contains('رمضان')) {
      return AssistantReply(
        arabic
            ? 'في رمضان أوزّع سعراتك على الإفطار وبعد التراويح والسحور. فعّل وضع رمضان من خطتك الغذائية.'
            : 'In Ramadan I split your calories across iftar, after taraweeh and suhoor. Turn on Ramadan mode from your diet plan.',
      );
    }
    return AssistantReply(
      arabic
          ? 'خطتك اليوم $currentPlanKcal سعرة. أقدر أبدّل وجبة، أقترح أكلة أرخص، أو أزوّد البروتين. تحب أعمل إيه؟'
          : 'Your plan today is $currentPlanKcal kcal. I can swap a meal, suggest cheaper food or add more protein. What would you like?',
    );
  }
}
