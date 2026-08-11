import 'package:flutter_riverpod/flutter_riverpod.dart';

enum WeightUnit { kg, lbs }

const double kgToLbs = 2.20462;

final weightUnitProvider =
    StateNotifierProvider<WeightUnitNotifier, WeightUnit>((ref) {
  return WeightUnitNotifier();
});

class WeightUnitNotifier extends StateNotifier<WeightUnit> {
  WeightUnitNotifier() : super(WeightUnit.kg);

  void toggle() {
    state = state == WeightUnit.kg ? WeightUnit.lbs : WeightUnit.kg;
  }

  void setUnit(WeightUnit unit) {
    state = unit;
  }

  double convertToDisplay(double kg) {
    if (state == WeightUnit.lbs) return kg * kgToLbs;
    return kg;
  }

  double convertToStorage(double displayValue) {
    if (state == WeightUnit.lbs) return displayValue / kgToLbs;
    return displayValue;
  }

  String formatWeight(double kg) {
    final display = convertToDisplay(kg);
    final unit = state == WeightUnit.kg ? 'kg' : 'lbs';
    if (display == display.roundToDouble()) {
      return '${display.toInt()} $unit';
    }
    return '${display.toStringAsFixed(1)} $unit';
  }

  String get unitLabel => state == WeightUnit.kg ? 'kg' : 'lbs';
}
