class OneRMCalculator {
  static double epley(double weight, int reps) {
    if (reps == 1) return weight;
    return weight * (1 + reps / 30);
  }

  static double brzycki(double weight, int reps) {
    if (reps == 1) return weight;
    return weight * (36 / (37 - reps));
  }

  static double landsberg(double weight, int reps) {
    if (reps == 1) return weight;
    return weight * (100 / (101.3 - 2.67123 * reps));
  }

  static double estimateMax(double weight, int reps) {
    if (reps <= 0 || weight <= 0) return 0;
    return epley(weight, reps);
  }
}
