import 'package:flutter_test/flutter_test.dart';
import 'package:gym101/utils/one_rm_calculator.dart';

void main() {
  group('single rep is already a max', () {
    test('every formula returns the lifted weight at one rep', () {
      expect(OneRMCalculator.epley(100, 1), 100);
      expect(OneRMCalculator.brzycki(100, 1), 100);
      expect(OneRMCalculator.landsberg(100, 1), 100);
    });
  });

  group('epley', () {
    test('estimates above the working weight for multiple reps', () {
      expect(OneRMCalculator.epley(100, 10), closeTo(133.33, 0.01));
      expect(OneRMCalculator.epley(60, 5), closeTo(70.0, 0.01));
    });

    test('increases monotonically with reps', () {
      expect(
        OneRMCalculator.epley(100, 8),
        greaterThan(OneRMCalculator.epley(100, 5)),
      );
    });
  });

  group('brzycki', () {
    test('estimates above the working weight for multiple reps', () {
      expect(OneRMCalculator.brzycki(100, 10), closeTo(133.33, 0.01));
    });

    // Brzycki divides by (37 - reps), so it is undefined at 37 reps and goes
    // negative beyond that. estimateMax uses Epley, so nothing hits this today -
    // this test exists so a future switch to Brzycki cannot do it silently.
    test('is mathematically undefined at 37 reps', () {
      expect(OneRMCalculator.brzycki(100, 37), equals(double.infinity));
      expect(OneRMCalculator.brzycki(100, 40), isNegative);
    });
  });

  group('estimateMax', () {
    test('matches the epley formula', () {
      expect(OneRMCalculator.estimateMax(100, 5), OneRMCalculator.epley(100, 5));
    });

    test('returns zero for a set that was never performed', () {
      expect(OneRMCalculator.estimateMax(100, 0), 0);
      expect(OneRMCalculator.estimateMax(0, 5), 0);
      expect(OneRMCalculator.estimateMax(0, 0), 0);
    });

    test('returns zero rather than a negative estimate for bad input', () {
      expect(OneRMCalculator.estimateMax(100, -3), 0);
      expect(OneRMCalculator.estimateMax(-100, 5), 0);
    });

    test('returns the weight itself for a true single', () {
      expect(OneRMCalculator.estimateMax(140, 1), 140);
    });
  });
}
