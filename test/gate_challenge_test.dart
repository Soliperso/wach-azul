import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:wach_azul_quiz/features/parent/logic/gate_challenge.dart';

void main() {
  test('answer is the product and the question shows both factors', () {
    const challenge = GateChallenge(7, 8);
    expect(challenge.answer, 56);
    expect(challenge.question, '7 × 8 = ?');
  });

  test('random challenges keep factors in 6–9 (out of kid range)', () {
    final rng = Random(42);
    for (var i = 0; i < 500; i++) {
      final challenge = GateChallenge.random(rng);
      expect(challenge.a, inInclusiveRange(6, 9));
      expect(challenge.b, inInclusiveRange(6, 9));
      expect(challenge.answer, inInclusiveRange(36, 81));
    }
  });
}
