import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/dictionary/dictionary.dart';
import '../../l10n/l10n.dart';
import '../../widgets/common.dart';

/// The name of dictionary topic [id] (`dictTopics`) in the app's language.
String topicName(AppLocalizations t, String id) => switch (id) {
  'people' => t.topicPeople,
  'feelings' => t.topicFeelings,
  'work' => t.topicWork,
  'education' => t.topicEducation,
  'food' => t.topicFood,
  'travel' => t.topicTravel,
  'places' => t.topicPlaces,
  'home' => t.topicHome,
  'clothes' => t.topicClothes,
  'body' => t.topicBody,
  'health' => t.topicHealth,
  'sports' => t.topicSports,
  'entertainment' => t.topicEntertainment,
  'arts' => t.topicArts,
  'animals' => t.topicAnimals,
  'nature' => t.topicNature,
  'science' => t.topicScience,
  'technology' => t.topicTechnology,
  'money' => t.topicMoney,
  'politics' => t.topicPolitics,
  'law' => t.topicLaw,
  'military' => t.topicMilitary,
  'religion' => t.topicReligion,
  'language' => t.topicLanguage,
  'time' => t.topicTime,
  'numbers' => t.topicNumbers,
  _ => id,
};

/// The topic [text] names, typed or picked: its name in the app's language
/// or its id, any case. Null for any other topic, which AI picks words for.
String? topicNamed(AppLocalizations t, String text) {
  final q = text.trim().toLowerCase();
  if (q.isEmpty) return null;
  for (final id in dictTopics) {
    if (q == id || q == topicName(t, id).toLowerCase()) return id;
  }
  return null;
}

/// The dictionary's topics as a row of chips under the deck name; picking
/// one names the deck after it, and its words come from the dictionary.
class TopicChips extends StatelessWidget {
  final String? selected;
  final ValueChanged<String> onPick;
  const TopicChips({super.key, required this.selected, required this.onPick});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return SizedBox(
      height: 34,
      child: ListView.separated(
        key: const ValueKey('deck-topics'),
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 23),
        itemCount: dictTopics.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final id = dictTopics[i], on = id == selected;
          return PressFade(
            key: ValueKey('deck-topic-$id'),
            onTap: () => onPick(id),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: on ? D.ink : Palette.settingsPage,
                borderRadius: BorderRadius.circular(17),
              ),
              child: Text(
                topicName(t, id),
                style: D.text(
                  13,
                  weight: FontWeight.w600,
                  color: on ? Colors.white : D.secondary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
