import 'package:flutter/material.dart';

import '../../../../../utils/my_style.dart';

class FactureTitles extends StatelessWidget {
  const FactureTitles({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(

      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Contenu de la facture",
          style: TextStyle(
            color: MyStyle.onyx,
            fontSize: 16,
          ),
        ),
        Divider(
          color: MyStyle.night,
          height: 5,
        ),
        const SizedBox(
          height: 5,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              flex: 2,
              child: SizedBox(
                child: Text(
                  "Désignation",
                  style: MyStyle.myDetailsFactureContentTitle,
                ),
              ),
            ),
            Flexible(
              flex: 2,
              child: SizedBox(
                child: Text(
                  "U.D",
                  style: MyStyle.myDetailsFactureContentTitle,
                ),
              ),
            ),
            Flexible(
              flex: 1,
              child: SizedBox(
                child: Text(
                  "Prix Unitaire",
                  style: MyStyle.myDetailsFactureContentTitle,
                ),
              ),
            ),
            Flexible(
              flex: 1,
              child: SizedBox(
                child: Text(
                  "Qte",
                  style: MyStyle.myDetailsFactureContentTitle,
                ),
              ),
            ),
            Flexible(
              flex: 2,
              child: SizedBox(
                child: Text(
                  "Total",
                  style: MyStyle.myDetailsFactureContentTitle,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 5,
        ),
        Divider(
          color: MyStyle.night,
          height: 5,
        ),
        const SizedBox(
          height: 10,
        ),
      ],
    );
  }
}
