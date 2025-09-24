import 'package:flutter/material.dart';

import '../../../../../utils/my_style.dart';

class TotalFactureLivreeItem extends StatelessWidget {
  final String commentaire;
  final int total;
  const TotalFactureLivreeItem({
    super.key,
    required this.commentaire,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.25,
      width: MediaQuery.of(context).size.width * 0.4,
      margin: const EdgeInsets.only(bottom: 15),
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
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              total.toString(),
              style: TextStyle(
                  color: MyStyle.night,
                  fontSize: MediaQuery.of(context).size.width * 0.035,
                  fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            Text(
              "Total des factures",
              style: TextStyle(
                color: MyStyle.night,
                fontSize: MediaQuery.of(context).size.width * 0.035,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              commentaire,
              style: TextStyle(
                color: MyStyle.night,
                fontSize: MediaQuery.of(context).size.width * 0.035,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
