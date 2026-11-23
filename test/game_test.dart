import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_toplama_cikarma/oyun_toplama_cikarma.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(toplamaCikarmaConfig.title.length, 33);
    expect(toplamaCikarmaConfig.tagline.length, 33);
    for (final s in toplamaCikarmaConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(toplamaCikarmaConfig.gameId, toplamaCikarmaId);
    expect(toplamaCikarmaRules.gameId, toplamaCikarmaId);
    expect(toplamaCikarmaConfig.kidsMode, isTrue);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(toplamaCikarmaRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: toplamaCikarmaId, optionalMechanics: toplamaCikarmaRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(toplamaCikarmaRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
