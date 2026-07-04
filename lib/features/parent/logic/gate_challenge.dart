import 'dart:math';

/// Parental gate (PRD §3.1 / §7): a multiplication a 3–8-year-old can't
/// solve guards every exit from the kid area. Standard Kids Category
/// pattern — friction for kids, trivial for adults.
class GateChallenge {
  const GateChallenge(this.a, this.b);

  final int a;
  final int b;

  int get answer => a * b;

  String get question => '$a × $b = ?';

  /// Factors 6–9 keep the product out of finger-counting range.
  static GateChallenge random([Random? random]) {
    final rng = random ?? Random();
    return GateChallenge(6 + rng.nextInt(4), 6 + rng.nextInt(4));
  }
}
