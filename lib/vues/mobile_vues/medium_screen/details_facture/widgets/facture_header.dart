import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/facture.dart';
import '../../../../../utils/my_style.dart';

class FactureHeader extends StatelessWidget {
  final Facture facture;
  final String basePah;
  const FactureHeader({
    super.key,
    required this.facture,
    required this.basePah,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const SizedBox(
              height: 10,
            ),
            Text(
              "Facture N°",
              style: TextStyle(
                color: MyStyle.night,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              facture.numero.toString(),
              style: TextStyle(
                color: MyStyle.cambridgeBlue,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: MyStyle.antiflashWhite,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(1),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image(
                    image: facture.entreprise_logo == "Image"
                        ? const AssetImage(
                                "assets/images/produits/ordinateur.jpg")
                            as ImageProvider
                        : NetworkImage("$basePah/${facture.entreprise_logo}"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              facture.nom_entreprise,
              style: TextStyle(
                color: MyStyle.night,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
