import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuel_calc/views/home/home_view.dart';
import 'package:fuel_calc/widgets/result_card.dart';

void main() {
  Widget createWidgetUnderTest() {
    return const MaterialApp(
      home: HomeView(),
    );
  }

  group('HomeView Widget Tests', () {
    testWidgets('HomeView deve renderizar os 4 campos e o botao calcular corretamente', (tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      // Verifica presença do Titulo
      expect(find.text('Comparativo de Combustível'), findsOneWidget);

      // Verifica que exitem 4 TextField para input
      expect(find.byType(TextFormField), findsNWidgets(4));

      // Verifica botao Calcular
      expect(find.text('CALCULAR CUSTO POR KM'), findsOneWidget);
    });

    testWidgets('Deve exibir SnackBar de erro ao clicar em Calcular sem preencher campos', (tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      // Clica em calcular
      await tester.tap(find.text('CALCULAR CUSTO POR KM'));
      await tester.pump(); // Inicia animacao do snackbar
      await tester.pump(const Duration(seconds: 1)); // Aguarda finalizacao

      // Verifica mensagem exibida na snackbar de erro
      expect(find.text('Preencha os campos com valores válidos (maiores que zero).'), findsOneWidget);
    });

    testWidgets('Deve calcular sucesso e exibir ResultCard indicando o Etanol com resultados corretos', (tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      final inputs = find.byType(TextFormField);
      
      // Insere Etanol
      await tester.enterText(inputs.at(0), '3.00'); // preco
      await tester.enterText(inputs.at(1), '10.0'); // consumo
      
      // Insere Gasolina
      await tester.enterText(inputs.at(2), '5.00'); // preco
      await tester.enterText(inputs.at(3), '12.0'); // consumo

      // Computar cálculo
      await tester.tap(find.text('CALCULAR CUSTO POR KM'));
      await tester.pumpAndSettle(); // Aguarda animacoes terminarem e ui estabilizar

      // Valida card inserido na UI
      expect(find.byType(ResultCard), findsOneWidget);
      
      // Valida resultado vitorioso esperado
      expect(find.text('Abasteça com Etanol!'), findsOneWidget);
    });
  });
}
