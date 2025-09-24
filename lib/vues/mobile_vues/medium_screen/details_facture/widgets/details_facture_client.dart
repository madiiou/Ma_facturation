import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/client.dart';
import '../../../../../utils/my_style.dart';

class DetailsFactureClient extends StatelessWidget {
  final Client client;

  const DetailsFactureClient({super.key, required this.client});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Prénom",
                  style: MyStyle.myDetailsFactureClientTitle,
                ),
                Text(
                  client.prenom,
                  style: MyStyle.myDetailsFactureClientValue,
                ),
              ],
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "Nom",
                  style: MyStyle.myDetailsFactureClientTitle,
                ),
                Text(
                  client.nom,
                  style: MyStyle.myDetailsFactureClientValue,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(
          height: 30,
        ),
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Téléphone",
                  style: MyStyle.myDetailsFactureClientTitle,
                ),
                Text(
                  client.telephone,
                  style: MyStyle.myDetailsFactureClientValue,
                ),
              ],
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "Adresse",
                  style: MyStyle.myDetailsFactureClientTitle,
                ),
                Text(
                  client.addresse,
                  style: MyStyle.myDetailsFactureClientValue,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(
          height: 30,
        ),
      ],
    );
  }
}
