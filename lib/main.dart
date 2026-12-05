import 'package:flutter_test/flutter_test.dart';
import 'package:powerlifting_app/bench_entry.dart';

void main() {
  test('Epley : 100 kg x 5 donne environ 116,67 kg', () {
    final entry = BenchEntry(date: DateTime(2026), weightKg: 100, reps: 5);
    expect(entry.estimated1RM, closeTo(116.67, 0.01));
  });

  test('Une seule répétition donne la charge elle-même', () {
    final entry = BenchEntry(date: DateTime(2026), weightKg: 120, reps: 1);
    expect(entry.estimated1RM, 120);
  });
}