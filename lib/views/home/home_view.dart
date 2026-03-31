import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../controllers/fuel_controller.dart';
import '../../controllers/theme_controller.dart';
import '../../models/calculation_result.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/result_card.dart';

class HomeView extends StatefulWidget {
  final ThemeController themeController;
  
  const HomeView({super.key, required this.themeController});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _controller = FuelController();
  
  final _ethPriceController = TextEditingController();
  final _ethConsumptionController = TextEditingController();
  final _gasPriceController = TextEditingController();
  final _gasConsumptionController = TextEditingController();

  CalculationResult? _result;

  void _calculate() {
    FocusScope.of(context).unfocus();

    final result = _controller.calculate(
      ethanolPriceStr: _ethPriceController.text,
      ethanolConsumptionStr: _ethConsumptionController.text,
      gasolinePriceStr: _gasPriceController.text,
      gasolineConsumptionStr: _gasConsumptionController.text,
    );

    setState(() {
      _result = result;
    });
    
    if (result == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha os campos com valores válidos (maiores que zero).'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  void dispose() {
    _ethPriceController.dispose();
    _ethConsumptionController.dispose();
    _gasPriceController.dispose();
    _gasConsumptionController.dispose();
    super.dispose();
  }

  // Define se o modo atual eh dark para exibir lua ou sol
  bool get isDarkMode => widget.themeController.themeModeNotifier.value == ThemeMode.dark;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(
          'FuelCalc',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w800,
            letterSpacing: -1.0,
            color: colorScheme.onSurface,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: ValueListenableBuilder<ThemeMode>(
              valueListenable: widget.themeController.themeModeNotifier,
              builder: (context, mode, child) {
                final isDark = mode == ThemeMode.dark;
                return IconButton(
                  icon: Icon(
                    isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                    color: colorScheme.onSurface,
                  ),
                  tooltip: isDark ? 'Modo Claro' : 'Modo Escuro',
                  onPressed: widget.themeController.toggleTheme,
                );
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Comparativo de Combustível',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Saiba quando vale mais a pena usar etanol ou gasolina com base no seu consumo e no preço da bomba.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 32),
                
                if (screenWidth > 600) 
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _buildEthanolColumn(colorScheme)),
                      const SizedBox(width: 24),
                      Expanded(child: _buildGasolineColumn(colorScheme)),
                    ],
                  )
                else
                  Column(
                    children: [
                      _buildEthanolColumn(colorScheme),
                      const SizedBox(height: 24),
                      _buildGasolineColumn(colorScheme),
                    ],
                  ),

                const SizedBox(height: 32),
                
                ElevatedButton.icon(
                  onPressed: _calculate,
                  icon: const Icon(Icons.calculate_rounded),
                  label: const Text('CALCULAR CUSTO POR KM'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    backgroundColor: colorScheme.primary,
                    foregroundColor: colorScheme.onPrimary,
                    textStyle: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                
                if (_result != null) ...[
                  const SizedBox(height: 48),
                  ResultCard(result: _result!),
                ]
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEthanolColumn(ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.eco_rounded, color: Colors.greenAccent.shade400),
            const SizedBox(width: 8),
            Text(
              'Etanol',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.greenAccent.shade400,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        CustomTextField(
          label: 'Preço',
          icon: Icons.attach_money_rounded,
          prefixText: 'R\$ ',
          controller: _ethPriceController,
        ),
        CustomTextField(
          label: 'Méd. Consumo',
          icon: Icons.speed_rounded,
          suffixText: ' km/l',
          controller: _ethConsumptionController,
        ),
      ],
    );
  }

  Widget _buildGasolineColumn(ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.local_gas_station_rounded, color: Colors.orangeAccent.shade400),
            const SizedBox(width: 8),
            Text(
              'Gasolina',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.orangeAccent.shade400,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        CustomTextField(
          label: 'Preço',
          icon: Icons.attach_money_rounded,
          prefixText: 'R\$ ',
          controller: _gasPriceController,
        ),
        CustomTextField(
          label: 'Méd. Consumo',
          icon: Icons.speed_rounded,
          suffixText: ' km/l',
          controller: _gasConsumptionController,
        ),
      ],
    );
  }
}
