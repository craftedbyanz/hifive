import 'gen/app_localizations.dart';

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

/// A word list level's name: CEFR levels as they are, krdict's
/// (`beginner`…) by name ("Sơ cấp").
String dictLevel(AppLocalizations t, String level) => switch (level) {
  'beginner' => t.dictLevelBeginner,
  'intermediate' => t.dictLevelIntermediate,
  'advanced' => t.dictLevelAdvanced,
  _ => level,
};
