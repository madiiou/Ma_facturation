import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/facture.dart';
import '../../../../../utils/my_style.dart';

class TotalWidget extends StatelessWidget {
  final Facture facture;
  final String deviseValue;
  const TotalWidget({
    super.key,
    required this.facture,
    required this.deviseValue,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              "Total",
              style: MyStyle.myDetailsFactureBottomContent,
            ),
            const Spacer(),
            Text(
              "${facture.total} $deviseValue",
              style: MyStyle.myDetailsFactureBottomContent,
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            Text(
              "Reste à Payer",
              style: MyStyle.myDetailsFactureBottomContent,
            ),
            const Spacer(),
            Text(
              "${facture.reste_payer} $deviseValue",
              style: MyStyle.myDetailsFactureBottomContent,
            ),
          ],
        ),
      ],
    );
  }
}
