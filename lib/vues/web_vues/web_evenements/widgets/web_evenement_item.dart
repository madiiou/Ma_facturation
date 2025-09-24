import 'package:flutter/material.dart';
import 'package:winnastock/engine/entite/Physical/evenement.dart';

import '../../../../../utils/my_style.dart';

class WebEvenementItem extends StatelessWidget {
  final Evenement evenement;
  final String basePah;
  const WebEvenementItem(
      {super.key, required this.evenement, required this.basePah});

  @override
  Widget build(BuildContext context) {
    return Container(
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
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: MediaQuery.of(context).size.height * 0.18,
              height: MediaQuery.of(context).size.height * 0.2,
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
            Text(
              evenement.nom,
              style: TextStyle(
              fontSize: MediaQuery.of(context).size.height * 0.027,
                color: MyStyle.night,
                fontWeight: FontWeight.bold,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text(
              evenement.title.toString(),
              style: TextStyle(
                color: MyStyle.onyx,
                fontSize: MediaQuery.of(context).size.height * 0.025,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: MyStyle.cambridgeBlue,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 5,
                  horizontal: 15,
                ),
                child: Text(
                  evenement.date,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: MediaQuery.of(context).size.height * 0.025,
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
