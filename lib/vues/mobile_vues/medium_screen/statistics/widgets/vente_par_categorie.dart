import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:winnastock/engine/entite/Physical/statistics_models.dart';
import 'package:winnastock/utils/my_style.dart';

class VenteParCategorie extends StatelessWidget {
  final List<VenteParStock> ventesParCategorie;
  const VenteParCategorie({
    super.key,
    required this.ventesParCategorie,
  });

  @override
  Widget build(BuildContext context) {
    if (ventesParCategorie.isEmpty) {
      return Center(
        child: Text(
          "Aucune donnée disponible pour les ventes par catégorie.",
          style: TextStyle(
            fontSize: MediaQuery.of(context).size.width * 0.04,
            color: MyStyle.night,
          ),
        ),
      );
    }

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
              'Ventes par Stock ',
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.width * 0.04,
                fontWeight: FontWeight.bold,
                color: MyStyle.night,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.25,
              width: MediaQuery.of(context).size.width * 0.5,
              child: PieChart(
                PieChartData(
                  sections: ventesParCategorie.map((vc) {
                    final color = Colors.primaries[
                        ventesParCategorie.indexOf(vc) %
                            Colors.primaries.length];
                    return PieChartSectionData(
                      value: vc.nombreProduitsVendus.toDouble(),
                      color: color.withAlpha(
                          (0.8 * 255).toInt()), // Couleur avec transparence
                      radius: 50,
                      title: vc.nombreProduitsVendus.toString(),
                      titleStyle: TextStyle(
                        fontSize: MediaQuery.of(context).size.width * 0.033,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    );
                  }).toList(),
                  centerSpaceRadius: 40, // Espace au centre du camembert
                  sectionsSpace: 2, // Espace entre les sections
                ),
              ),
            ),
            const SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: ventesParCategorie.map((vc) {
                final color = Colors.primaries[
                    ventesParCategorie.indexOf(vc) % Colors.primaries.length];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width * 0.022,
                        height: MediaQuery.of(context).size.width * 0.022,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius:
                              BorderRadius.circular(4), // Bords arrondis
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          vc.stockNom,
                          maxLines: 3,
                          style: TextStyle(
                            fontSize: MediaQuery.of(context).size.width * 0.032,
                            color: MyStyle.night,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '${vc.nombreProduitsVendus}',
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width * 0.032,
                          color: MyStyle.night,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
