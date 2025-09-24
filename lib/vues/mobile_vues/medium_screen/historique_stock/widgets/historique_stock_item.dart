import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../../engine/entite/Physical/historique_stock_model.dart';
import '../../../../../utils/my_style.dart';

class HistoriqueStockItem extends StatelessWidget {
  final HistoriqueStockModel historique;
  const HistoriqueStockItem({
    super.key,
    required this.historique,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: MyStyle.night,
            spreadRadius: 0,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.6,
                  child: Text(
                    "${historique.realisateurPrenom} ${historique.realisateurNom}",
                    maxLines: 4,
                    style: TextStyle(
                      color: MyStyle.night,
                      fontWeight: FontWeight.w800,
                      fontSize: MediaQuery.of(context).size.width * 0.036,
                    ),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width * 0.29,
                  decoration: BoxDecoration(
                    color: MyStyle.night,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: MyStyle.cambridgeBlue,
                        spreadRadius: 0,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 12),
                      child: Text(
                        historique.typeOperation,
                        maxLines: 3,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: MediaQuery.of(context).size.width * 0.034,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              children: [
                Icon(
                  FontAwesomeIcons.calendar,
                  color: MyStyle.cambridgeBlue,
                ),
                const SizedBox(
                  width: 5,
                ),
                Text(
                  historique.dateOperation,
                  maxLines: 4,
                  style: TextStyle(
                    color: MyStyle.night,
                    fontWeight: FontWeight.w800,
                    fontSize: MediaQuery.of(context).size.width * 0.034,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
