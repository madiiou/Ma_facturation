import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:winnastock/engine/entite/Physical/souscription_model.dart';
import 'package:winnastock/utils/my_style.dart';

class PricingPageItem extends StatelessWidget {
  final SouscriptionModel souscription;
  final Function() onSubcribe;
  const PricingPageItem({
    super.key,
    required this.souscription,
    required this.onSubcribe,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
        color: MyStyle.night,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                child: Text(
                  souscription.nom,
                  style: TextStyle(
                    color: MyStyle.night,
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.width * 0.045,
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            for (var item in souscription.offres) ...{
              offreRow(context: context, value: item),
            },
            const Spacer(),
            Row(
              children: [
                Text(
                  souscription.montant.toString(),
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.width * 0.04,
                  ),
                ),
                Text(
                  " GNF/an",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.width * 0.035,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: MyStyle.vibrantPurple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: onSubcribe,
                child: const Text(
                  "Souscrire",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

Widget offreRow({required BuildContext context, required String value}) {
  return Column(
    children: [
      Row(
        children: [
          Icon(
            FontAwesomeIcons.checkDouble,
            color: Colors.white,
            size: MediaQuery.of(context).size.width * 0.035,
          ),
          const SizedBox(
            width: 5,
          ),
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: MediaQuery.of(context).size.width * 0.035,
            ),
          )
        ],
      ),
      const SizedBox(
        height: 7,
      ),
    ],
  );
}
