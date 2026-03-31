class FuelData {
  final double price;
  final double consumption;

  FuelData({
    required this.price,
    required this.consumption,
  });

  double get costPerKm => price / consumption;
}
