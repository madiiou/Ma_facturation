import 'package:flutter/material.dart';
import 'package:winnastock/engine/entite/Physical/evenement.dart';

import '../../../../../utils/my_style.dart';

class EvenementItem extends StatelessWidget {
  final Evenement evenement;
  final String basePah;
  const EvenementItem(
      {super.key, required this.evenement, required this.basePah});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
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
        padding: const EdgeInsets.only(top: 10, bottom: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              flex: 4,
              child: Container(
                width: MediaQuery.of(context).size.width / 4,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: MyStyle.cambridgeBlue),
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: evenement.logo_entreprise == "Image"
                        ? Image.asset(
                            "assets/images/produits/ordinateur.jpg",
                            fit: BoxFit.cover,
                          )
                        : Image.network(
                            "$basePah/${evenement.logo_entreprise}",
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
              ),
            ),
            Flexible(
              flex: 2,
              child: Text(
                evenement.nom,
                style: TextStyle(
                  fontSize:
                      MediaQuery.of(context).size.height >= 1000 ? 24 : 16,
                  color: MyStyle.night,
                  fontWeight: FontWeight.bold,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            Flexible(
              flex: 2,
              child: Text(
                evenement.title.toString(),
                style: TextStyle(
                  color: MyStyle.onyx,
                  fontSize:
                      MediaQuery.of(context).size.height >= 1000 ? 20 : 12,
                ),
              ),
            ),
            Flexible(
              flex: 2,
              child: Container(
                width: MediaQuery.of(context).size.height >= 1000
                    ? MediaQuery.of(context).size.width / 4
                    : 150,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: MyStyle.cambridgeBlue),
                child: Center(
                  child: Text(
                    evenement.date,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize:
                          MediaQuery.of(context).size.height >= 1000 ? 20 : 14,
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
