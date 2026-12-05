class BenchEntry {
  const BenchEntry({
    required this.date,
    required this.weightKg,
    required this.reps,
  });

  final DateTime date;
  final double weightKg;
  final int reps;

  /// 1RM estimé (formule d'Epley). Une seule répétition = la charge elle-même.
  double get estimated1RM =>
      reps == 1 ? weightKg : weightKg * (1 + reps / 30);
}