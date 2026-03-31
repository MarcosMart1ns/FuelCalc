import '../models/calculation_result.dart';
import '../models/fuel_data.dart';

class FuelController {
  
  double _parseInput(String value) {
    if (value.isEmpty) return 0.0;
    // Padrão brasileiro aceita vírgula. Substituir vírgula por ponto para parsear Double
    String normalized = value.replaceAll(',', '.');
    return double.tryParse(normalized) ?? 0.0;
  }

  CalculationResult? calculate({
    required String ethanolPriceStr,
    required String ethanolConsumptionStr,
    required String gasolinePriceStr,
    required String gasolineConsumptionStr,
  }) {
    final ethanolPrice = _parseInput(ethanolPriceStr);
    final ethanolConsumption = _parseInput(ethanolConsumptionStr);
    final gasolinePrice = _parseInput(gasolinePriceStr);
    final gasolineConsumption = _parseInput(gasolineConsumptionStr);

    if (ethanolConsumption <= 0 || gasolineConsumption <= 0 || ethanolPrice <= 0 || gasolinePrice <= 0) {
      return null; // Dados inválidos
    }

    final ethanol = FuelData(price: ethanolPrice, consumption: ethanolConsumption);
    final gasoline = FuelData(price: gasolinePrice, consumption: gasolineConsumption);

    FuelRecommendation recommendation;
    
    // O combustível mais vantajoso é o que apresenta o menor custo por km
    if (ethanol.costPerKm < gasoline.costPerKm) {
      recommendation = FuelRecommendation.ethanol;
    } else if (gasoline.costPerKm < ethanol.costPerKm) {
      recommendation = FuelRecommendation.gasoline;
    } else {
      recommendation = FuelRecommendation.tie;
    }

    return CalculationResult(
      ethanol: ethanol,
      gasoline: gasoline,
      recommendation: recommendation,
    );
  }
}
