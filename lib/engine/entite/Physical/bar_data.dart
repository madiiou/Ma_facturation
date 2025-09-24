


import 'package:winnastock/engine/entite/Physical/individual_bar.dart';

class BarData {
  late final double lunAmount;
  late final double marmount;
  late final double merAmount;
  late final double jeuAmount;
  late final double venAmount;
  late final double samAmount;
  late final double dimAmount;

  BarData({
    required this.lunAmount,
    required this.marmount,
    required this.merAmount,
    required this.jeuAmount,
    required this.venAmount,
    required this.samAmount,
    required this.dimAmount,
  });

  List<IndividualBar> barData = [];

  void initializeBarData() {
    barData = [
      IndividualBar(x: 0, y: lunAmount),
      IndividualBar(x: 1, y: marmount),
      IndividualBar(x: 2, y: merAmount),
      IndividualBar(x: 3, y: jeuAmount),
      IndividualBar(x: 4, y: venAmount),
      IndividualBar(x: 5, y: samAmount),
      IndividualBar(x: 6, y: dimAmount),
    ];
  }
}
