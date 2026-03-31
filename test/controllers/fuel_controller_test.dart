import 'package:flutter_test/flutter_test.dart';
import 'package:fuel_calc/controllers/fuel_controller.dart';
import 'package:fuel_calc/models/calculation_result.dart';

void main() {
  late FuelController controller;

  setUp(() {
    controller = FuelController();
  });

  group('FuelController Custo Beneficio', () {
    test('calculate deveria retornar recomendacao como Etanol quando ele eh mais barato', () {
      final result = controller.calculate(
        ethanolPriceStr: '3.00',
        ethanolConsumptionStr: '10.0',
        gasolinePriceStr: '5.00',
        gasolineConsumptionStr: '12.0',
      );

      expect(result, isNotNull);
      expect(result!.ethanol.costPerKm, 0.30);
      expect(result.recommendation, FuelRecommendation.ethanol);
    });

    test('calculate deveria retornar recomendacao como Gasolina quando ela eh mais barata', () {
      final result = controller.calculate(
        ethanolPriceStr: '4.00',
        ethanolConsumptionStr: '10.0',
        gasolinePriceStr: '4.50',
        gasolineConsumptionStr: '12.0',
      );

      expect(result, isNotNull);
      expect(result!.gasoline.costPerKm, 0.375);
      expect(result.recommendation, FuelRecommendation.gasoline);
    });

    test('calculate deveria retornar empate quando os custos de km forem identicos', () {
      final result = controller.calculate(
        ethanolPriceStr: '3.00',
        ethanolConsumptionStr: '10.0',
        gasolinePriceStr: '3.60',
        gasolineConsumptionStr: '12.0',
      );

      expect(result, isNotNull);
      expect(result!.ethanol.costPerKm, 0.30);
      expect(result.gasoline.costPerKm, 0.30);
      expect(result.recommendation, FuelRecommendation.tie);
    });

    test('calculate deveria formatar virgulas do padrao brasileiro para ponto com sucesso', () {
      final result = controller.calculate(
        ethanolPriceStr: '3,15',
        ethanolConsumptionStr: '10,5',
        gasolinePriceStr: '5,00',
        gasolineConsumptionStr: '12,0',
      );

      expect(result, isNotNull);
      expect(result!.ethanol.price, 3.15);
      expect(result.ethanol.consumption, 10.5);
      expect(result.gasoline.price, 5.0);
      expect(result.gasoline.consumption, 12.0);
    });
  });

  group('FuelController Validacoes', () {
    test('calculate deveria retornar nulo se qualquer parametro vier vazio', () {
      final result = controller.calculate(
        ethanolPriceStr: '',
        ethanolConsumptionStr: '10.0',
        gasolinePriceStr: '5.00',
        gasolineConsumptionStr: '12.0',
      );

      expect(result, isNull);
    });

    test('calculate deveria retornar nulo se for inserido consumo igual a ZERO evitando quebra de divisao', () {
      final result = controller.calculate(
        ethanolPriceStr: '3.00',
        ethanolConsumptionStr: '0',
        gasolinePriceStr: '5.00',
        gasolineConsumptionStr: '12.0',
      );

      expect(result, isNull);
    });
    
    test('calculate deveria retornar nulo se o preco inserido for menor ou igual a ZERO', () {
      final result = controller.calculate(
        ethanolPriceStr: '-3.00',
        ethanolConsumptionStr: '10',
        gasolinePriceStr: '5.00',
        gasolineConsumptionStr: '12.0',
      );

      expect(result, isNull);
    });
  });
}
