import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:winnastock/engine/entite/Physical/statistics_models.dart';
import 'package:winnastock/utils/my_style.dart';

class RepartitionPaiements extends StatelessWidget {
  final List<ModePaiementStatistic> modePaiementStatistics;
  const RepartitionPaiements({
    super.key,
    required this.modePaiementStatistics,
  });

  @override
  Widget build(BuildContext context) {
    if (modePaiementStatistics.isEmpty) {
      return Center(
        child: Text(
          "Aucune donnée disponible pour la répartition des paiements.",
          style: TextStyle(
            fontSize: MediaQuery.of(context).size.width * 0.04,
            color: MyStyle.night,
          ),
        ),
      );
    }

    // Trouver le montant le plus élevé
    final maxMontant = modePaiementStatistics
        .map((mdp) => mdp.totalPaiement)
        .reduce((a, b) => a > b ? a : b);

    // Calculer le montant maximum du graphique (montant le plus élevé + 10%)
    final maxY = maxMontant + (maxMontant * 0.1);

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
              'Répartition des Paiements (En GNF)',
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.width * 0.04,
                fontWeight: FontWeight.bold,
                color: MyStyle.night,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.3,
              child: BarChart(
                BarChartData(
                  maxY: maxY, // Montant maximum ajusté
                  alignment: BarChartAlignment.spaceAround,
                  barGroups:
                      modePaiementStatistics.asMap().entries.map((entry) {
                    final index = entry.key;
                    final mdp = entry.value;
                    final color =
                        Colors.primaries[index % Colors.primaries.length];
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: mdp.totalPaiement.toDouble(),
                          color: color.withAlpha(
                              (0.8 * 255).toInt()), // Couleur avec transparence
                          width: 20,
                          borderRadius:
                              BorderRadius.circular(4), // Bords arrondis
                        ),
                      ],
                    );
                  }).toList(),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            '${value.toInt()} ',
                            style: TextStyle(
                              fontSize: 12,
                              color:
                                  MyStyle.night.withAlpha((0.6 * 255).toInt()),
                            ),
                          );
                        },
                        reservedSize: 40, // Espace réservé pour les titres
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index >= 0 &&
                              index < modePaiementStatistics.length) {
                            return Text(
                              modePaiementStatistics[index].modePaiement,
                              style: TextStyle(
                                fontSize: 12,
                                color: MyStyle.night
                                    .withAlpha((0.8 * 255).toInt()),
                              ),
                            );
                          }
                          return const Text('');
                        },
                        reservedSize: 30, // Espace réservé pour les titres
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
                          '${rod.toY.toInt()} GNF',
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
