import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/calculation_result.dart';

class ResultCard extends StatelessWidget {
  final CalculationResult result;

  const ResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    
    String title;
    Color color;
    IconData icon;

    switch (result.recommendation) {
      case FuelRecommendation.ethanol:
        title = 'Abasteça com Etanol!';
        color = Colors.greenAccent.shade400;
        icon = Icons.eco_rounded;
        break;
      case FuelRecommendation.gasoline:
        title = 'Abasteça com Gasolina!';
        color = Colors.orangeAccent.shade400;
        icon = Icons.local_gas_station_rounded;
        break;
      case FuelRecommendation.tie:
        title = 'Empate! \nEscolha qualquer um.';
        color = Colors.blueAccent.shade400;
        icon = Icons.thumbs_up_down_rounded;
        break;
    }

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              color.withOpacity(0.2),
              color.withOpacity(0.05),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, size: 60, color: color),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
            ),
            const SizedBox(height: 24),
            _buildCostRow(
              'Custo do Etanol :',
              '${currencyFormat.format(result.ethanol.costPerKm)} / km',
              context,
            ),
            const Divider(height: 16),
            _buildCostRow(
              'Custo da Gasolina :',
              '${currencyFormat.format(result.gasoline.costPerKm)} / km',
              context,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCostRow(String label, String value, BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }
}
