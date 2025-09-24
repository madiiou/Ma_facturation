import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:winnastock/engine/entite/Physical/evenement.dart';

import '../../../../../utils/my_style.dart';

class MesEvementsItem extends StatelessWidget {
  final Evenement evenement;
  final String basePah;
  final Function() deleteOneItem;
  const MesEvementsItem({
    super.key,
    required this.evenement,
    required this.basePah,
    required this.deleteOneItem,
  });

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
        padding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 10,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              flex: 1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox.shrink(),
                  InkWell(
                    onTap: deleteOneItem,
                    child: Icon(
                      evenement.isHide
                          ? FontAwesomeIcons.eyeSlash
                          : FontAwesomeIcons.eye,
                      size: 24,
                      color: MyStyle.night,
                    ),
                  ),
                ],
              ),
            ),
            Flexible(
              flex: 3,
              child: Container(
                width: MediaQuery.of(context).size.height >= 1000 ? 120 : 70,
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
                    color: MyStyle.night,
                    fontSize:
                        MediaQuery.of(context).size.height >= 1000 ? 22 : 16,
                    fontWeight: FontWeight.bold),
              ),
            ),
            Flexible(
              flex: 1,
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
                width: MediaQuery.of(context).size.height >= 1000 ? 240 : 150,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: MyStyle.cambridgeBlue),
                child: Center(
                  child: Text(
                    evenement.date,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize:
                          MediaQuery.of(context).size.height >= 1000 ? 22 : 12,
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
