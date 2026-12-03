import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/combining/combining.dart';
import 'package:hifive/domain/models/models.dart';

void main() {
  final sets = combineSets(Language.english);

  test('every set has 2–4 parts, model answers, a level and its own id', () {
    expect(sets.length, greaterThanOrEqualTo(20));
    expect({for (final s in sets) s.id}, hasLength(sets.length));
    for (final s in sets) {
      expect(s.parts.length, inInclusiveRange(2, 4), reason: s.id);
      expect(s.answers, isNotEmpty, reason: s.id);
      expect(['A1', 'A2', 'B1', 'B2'], contains(s.level), reason: s.id);
    }
    expect(combineSets(Language.korean), isEmpty);
  });

  test('a model answer matches without case, punctuation or spacing', () {
    final set = sets.firstWhere((s) => s.id == 'a2-because-1');
    expect(matchesModel(set, 'i stayed home because it was raining'), isTrue);
    expect(
      matchesModel(set, 'Because it was raining,  I stayed home!'),
      isTrue,
    );
    expect(matchesModel(set, 'I stayed home because it rained.'), isFalse);
    expect(matchesModel(set, '  '), isFalse);
  });

  test('a check reads its JSON and a result round-trips', () {
    final c = CombineCheck.fromJson({'score': 130, 'note': 'Tốt'});
    expect(c.score, 100);
    expect(c.correct, isTrue);
    final r = CombineResult.fromJson(
      CombineResult(80, DateTime.utc(2026, 12, 3)).toJson(),
    );
    expect(r.best, 80);
    expect(r.at, DateTime.utc(2026, 12, 3));
  });
}
