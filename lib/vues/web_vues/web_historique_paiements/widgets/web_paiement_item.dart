import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:winnastock/utils/my_style.dart';

import '../../../../../../engine/entite/Physical/paiement_model.dart';

class WebPaiementItem extends StatelessWidget {
  final PaiementModel paiement;
  const WebPaiementItem({super.key, required this.paiement});

  IconData icon() {
    switch (paiement.type) {
      case "Espèce":
        return FontAwesomeIcons.moneyBills;
      case "OM":
        return FontAwesomeIcons.rightLeft;
      case "Chèque":
        return FontAwesomeIcons.moneyCheckDollar;
      case "Virement":
        return FontAwesomeIcons.buildingColumns;

      default:
        return FontAwesomeIcons.moneyBills;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.7,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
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
        padding: const EdgeInsets.only(
          left: 5,
        ),
        child: ListTile(
          leading: Icon(
            icon(),
            color: MyStyle.night,
            size: MediaQuery.of(context).size.height * 0.04,
          ),
          title: Text(
            paiement.montantPayer.toString(),
            style: TextStyle(
                fontSize: MediaQuery.of(context).size.height * 0.035,
                color: MyStyle.night,
                fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            paiement.type,
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.height * 0.03,
              color: MyStyle.night,
            ),
          ),
          trailing: Text(
            paiement.date,
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.height * 0.03,
              color: MyStyle.night,
            ),
          ),
        ),
      ),
    );
  }
}
