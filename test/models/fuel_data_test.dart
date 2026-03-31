import 'package:flutter_test/flutter_test.dart';
import 'package:fuel_calc/models/fuel_data.dart';

void main() {
  group('FuelData', () {
    test('costPerKm should calculate price divided by consumption correctly', () {
      final fuel = FuelData(price: 4.50, consumption: 10.0);
      expect(fuel.costPerKm, 0.45);
    });
  });
}
