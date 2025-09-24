import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/facture.dart';
import '../../../../../engine/entite/Physical/historisation.dart';
import '../../../../../utils/my_style.dart';

// ignore: must_be_immutable
class HistorisationItem extends StatelessWidget {
  final Historisation historisation;
  final Facture facture;
  Function() onClick;

  bool isPaiementEditable = false;

  HistorisationItem({
    super.key,
    required this.historisation,
    required this.onClick,
    this.isPaiementEditable = false,
    required this.facture,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: MyStyle.antiflashWhite,
          borderRadius: BorderRadius.circular(10),
          border: Border(
            left: BorderSide(
              color: MyStyle.night,
              width: 10,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${historisation.prenom} ${historisation.nom} ",
                    style: TextStyle(
                        color: MyStyle.night,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 3,
                        horizontal: 10,
                      ),
                      child: Text(
                        historisation.commentaire,
                        style: TextStyle(
                          color: MyStyle.onyx,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Text(
                    "${historisation.date} ",
                    style: TextStyle(
                      color: MyStyle.onyx,
                      fontSize: 14,
                      decoration: historisation.nouveauType == null ||
                              historisation.nouveauType!.isEmpty
                          ? null
                          : TextDecoration.lineThrough,
                    ),
                  ),
                  const Spacer(),
                  if (historisation.montant > 0) ...{
                    Text(
                      "${historisation.montant} ",
                      style: TextStyle(
                        color: MyStyle.night,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        decoration: historisation.nouveauType == null ||
                                historisation.nouveauType!.isEmpty
                            ? null
                            : TextDecoration.lineThrough,
                      ),
                    )
                  },
                ],
              ),
              if (historisation.nouveauType != null &&
                  historisation.nouveauType!.isNotEmpty) ...{
                const SizedBox(
                  height: 5,
                ),
                Divider(
                  color: MyStyle.night,
                  height: 4,
                ),
                // ignore: equal_elements_in_set
                const SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    Text(
                      "${historisation.updatedAt} ",
                      style: TextStyle(color: MyStyle.onyx, fontSize: 14),
                    ),
                    const Spacer(),
                    Text(
                      "${historisation.nouveauMontant} ",
                      style: TextStyle(
                        color: MyStyle.night,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
              },
            ],
          ),
        ),
      ),
    );
  }
}
