import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuel_calc/views/home/home_view.dart';
import 'package:fuel_calc/widgets/result_card.dart';
import 'package:fuel_calc/controllers/theme_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late ThemeController mockThemeController;

  setUp(() async {
    // Emula e prepara a dependencia nativa pra memoria antes de subir a tela
    SharedPreferences.setMockInitialValues({'isDarkMode': true});
    final prefs = await SharedPreferences.getInstance();
    mockThemeController = ThemeController(prefs);
  });

  Widget createWidgetUnderTest() {
    return MaterialApp(
      home: HomeView(themeController: mockThemeController),
    );
  }

  group('HomeView Widget Tests', () {
    testWidgets('HomeView deve renderizar os 4 campos, botao calcular e icone de tema', (tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text('Comparativo de Combustível'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(4));
      expect(find.text('CALCULAR CUSTO POR KM'), findsOneWidget);
      
      // Verifica presença do Icone do tema (lua escuro = light mode icone disponivel para trocar)
      // pois mock inicializou o isDarkMode como TRUE, logo o tooltip e 'Modo Claro' (proxima acao)
      expect(find.byType(IconButton), findsOneWidget);
      expect(find.byTooltip('Modo Claro'), findsOneWidget);
    });

    testWidgets('Deve exibir SnackBar de erro ao clicar em Calcular sem preencher campos', (tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      await tester.tap(find.text('CALCULAR CUSTO POR KM'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));

      expect(find.text('Preencha os campos com valores válidos (maiores que zero).'), findsOneWidget);
    });

    testWidgets('Deve calcular sucesso e exibir ResultCard indicando o Etanol', (tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      final inputs = find.byType(TextFormField);
      
      await tester.enterText(inputs.at(0), '3.00'); // eco-p
      await tester.enterText(inputs.at(1), '10.0'); // eco-c
      await tester.enterText(inputs.at(2), '5.00'); // gas-p
      await tester.enterText(inputs.at(3), '12.0'); // gas-c

      await tester.tap(find.text('CALCULAR CUSTO POR KM'));
      await tester.pumpAndSettle();

      expect(find.byType(ResultCard), findsOneWidget);
      expect(find.text('Abasteça com Etanol!'), findsOneWidget);
    });
  });
}
