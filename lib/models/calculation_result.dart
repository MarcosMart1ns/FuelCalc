import 'fuel_data.dart';

enum FuelRecommendation { ethanol, gasoline, tie }

class CalculationResult {
  final FuelData ethanol;
  final FuelData gasoline;
  final FuelRecommendation recommendation;

  CalculationResult({
    required this.ethanol,
    required this.gasoline,
    required this.recommendation,
  });
}
