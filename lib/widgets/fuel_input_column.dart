import 'package:flutter/material.dart';
import 'package:fuel_calc/widgets/custom_text_field.dart';

class FuelInputColumn extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final TextEditingController priceController;
  final TextEditingController consumptionController;

  const FuelInputColumn({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.priceController,
    required this.consumptionController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        CustomTextField(
          label: 'Preço',
          icon: Icons.attach_money_rounded,
          prefixText: 'R\$ ',
          controller: priceController,
        ),
        CustomTextField(
          label: 'Méd. Consumo',
          icon: Icons.speed_rounded,
          suffixText: ' km/l',
          controller: consumptionController,
        ),
      ],
    );
  }
}
