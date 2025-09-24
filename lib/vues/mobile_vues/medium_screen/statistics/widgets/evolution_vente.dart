import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:winnastock/engine/entite/Physical/statistics_models.dart';
import 'package:winnastock/utils/my_style.dart';

class EvolutionVentesLineChart extends StatelessWidget {
  final List<EvolutionVenteParJour> evolutionDesVentesParJour;

  const EvolutionVentesLineChart({
    super.key,
    required this.evolutionDesVentesParJour,
  });

  @override
  Widget build(BuildContext context) {
    if (evolutionDesVentesParJour.isEmpty) {
      return Center(
        child: Text(
          "Aucune donnée disponible pour l'évolution des ventes.",
          style: TextStyle(
            fontSize: MediaQuery.of(context).size.width * 0.04,
            color: MyStyle.night,
          ),
        ),
      );
    }

    // Trouver le montant maximum pour ajuster l'échelle du graphique
    final maxMontant = evolutionDesVentesParJour
        .map((evj) => evj.totalVentes)
        .reduce((a, b) => a > b ? a : b);

    // Calculer le montant maximum du graphique (montant le plus élevé + 10%)
    final maxY = maxMontant + (maxMontant * 0.2);

    // Trouver le dernier jour présent dans la liste
    final dernierJour = evolutionDesVentesParJour
        .map((evj) => evj.numeroDuJour)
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
              'Évolution des Ventes du mois (En GNF)',
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.width * 0.04,
                fontWeight: FontWeight.bold,
                color: MyStyle.night,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.3,
              child: LineChart(
                LineChartData(
                  maxY: maxY, // Montant maximum ajusté
                  minY: 0, // Montant minimum
                  lineBarsData: [
                    LineChartBarData(
                      spots: List.generate(dernierJour, (index) {
                        final jour = index + 1; // Les jours commencent à 1
                        final venteDuJour = evolutionDesVentesParJour
                            .firstWhere(
                              (evj) => evj.numeroDuJour == jour,
                              orElse: () => EvolutionVenteParJour(
                                totalVentes:
                                    0, // Valeur par défaut pour les jours manquants
                                numeroDuJour: jour,
                                nbJoursMois: dernierJour,
                                jour: '',
                              ),
                            )
                            .totalVentes;

                        return FlSpot(
                          jour.toDouble(), // Position X (jour)
                          venteDuJour.toDouble(), // Position Y (montant)
                        );
                      }).toList(),
                      isCurved: true, // Courber les lignes
                      color: MyStyle.night, // Couleur de la ligne
                      barWidth: 3, // Épaisseur de la ligne
                      belowBarData: BarAreaData(
                        show: true,
                        color: MyStyle.night.withAlpha(
                            (0.2 * 255).toInt()), // Remplissage sous la courbe
                      ),
                      dotData:
                          const FlDotData(show: true), // Afficher les points
                    ),
                  ],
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
                          final jour = value.toInt();
                          if (jour >= 1 && jour <= dernierJour) {
                            return Text(
                              '$jour', // Afficher le numéro du jour
                              style: TextStyle(
                                fontSize: 12,
                                color: MyStyle.night
                                    .withAlpha((0.8 * 255).toInt()),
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
                    drawHorizontalLine:
                        true, // Afficher les lignes horizontales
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
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
