import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/statistics_models.dart';
import '../../../../../utils/my_style.dart';

class TopTroisProduits extends StatelessWidget {
  final List<TopTroisProduitVendu> top3ProduitVendus;
  const TopTroisProduits({super.key, required this.top3ProduitVendus});

  @override
  Widget build(BuildContext context) {
    if (top3ProduitVendus.isEmpty) {
      return Center(
        child: Text(
          "Aucune donnée disponible pour les produits les plus vendus.",
          style: TextStyle(
            fontSize: MediaQuery.of(context).size.width * 0.04,
            color: MyStyle.night,
          ),
        ),
      );
    }

    // Trouver la valeur maximale des ventes
    final maxVentes = top3ProduitVendus
        .map((produit) => produit.totalVentes)
        .reduce((a, b) => a > b ? a : b);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // Bords arrondis
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Top 3 des Produits les Plus Vendus',
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.width * 0.04,
                fontWeight: FontWeight.bold,
                color: MyStyle.night,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.3,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: maxVentes + 10, // Maximum + 10 pour l'espace
                  barGroups: top3ProduitVendus.asMap().entries.map((entry) {
                    final index = entry.key;
                    final produit = entry.value;
                    final color =
                        Colors.primaries[index % Colors.primaries.length];
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: produit.totalVentes.toDouble(),
                          color: color.withAlpha(
                              (0.8 * 255).toInt()), // Couleur avec transparence
                          width: 20,
                          borderRadius:
                              BorderRadius.circular(4), // Bords arrondis
                          gradient: LinearGradient(
                            colors: [
                              color.withAlpha((0.8 * 255).toInt()),
                              color.withAlpha((0.4 * 255).toInt()),
                            ],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            color: Colors.grey.withAlpha(
                                (0.2 * 255).toInt()), // Fond des barres
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          // Afficher uniquement des valeurs entières
                          if (value == value.toInt()) {
                            return Text(
                              value.toInt().toString(),
                              style: TextStyle(
                                fontSize: 12,
                                color: MyStyle.night
                                    .withAlpha((0.6 * 255).toInt()),
                              ),
                            );
                          }
                          return const Text('');
                        },
                        reservedSize: 30, // Espace réservé pour les titres
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index >= 0 && index < top3ProduitVendus.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                top3ProduitVendus[index].produitNom,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyStyle.night
                                      .withAlpha((0.8 * 255).toInt()),
                                ),
                              ),
                            );
                          }
                          return const Text('');
                        },
                        reservedSize: 40, // Espace réservé pour les titres
                      ),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false, // Masquer les lignes verticales
                    getDrawingHorizontalLine: (value) {
                      return FlLine(
                        color: Colors.grey.withAlpha((0.2 * 255).toInt()),
                        strokeWidth: 1,
                      );
                    },
                  ),
                  borderData: FlBorderData(
                    show: false, // Masquer la bordure du graphique
                  ),
                  barTouchData: BarTouchData(
                    enabled: true, // Activer les interactions tactiles
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          '${rod.toY.toInt()} Pièces vendues',
                          const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
