import 'package:flutter/material.dart';
import 'package:winnastock/engine/entite/Physical/paiement_model.dart';

import '../../../../../engine/entite/Physical/facture.dart';
import '../../../../../engine/entite/Physical/historisation.dart';
import '../../../../../engine/entite/Physical/user.dart';

import '../../../../../utils/my_style.dart';
import '../../../../utils/web_global_functions.dart';
import '../../../mobile_vues/medium_screen/details_facture/widgets/historisation_item.dart';

import '../../../mobile_vues/medium_screen/historisations_facture/historisations_facture.dart';
import '../../web_historique_paiements/web_historique_paiements.dart';
import '../../web_historique_paiements/widgets/web_paiement_item.dart';

// ignore: must_be_immutable
class WebHistoriqueAndPaiementWidget extends StatelessWidget {
  final String? fromEntreprise;
  final List<PaiementModel> paiements;
  final User user;
  final Facture facture;
  final Historisation historisation;
  bool isPaiementEditable = false;

  WebHistoriqueAndPaiementWidget({
    super.key,
    required this.fromEntreprise,
    required this.paiements,
    required this.user,
    required this.facture,
    required this.historisation,
    this.isPaiementEditable = false,
  });

  @override
  Widget build(BuildContext context) {
    onClick({required Historisation hist, bool isPaiementEditable = false}) {
      showHistoriqueDetailsForWeb(
          context: context,
          historisation: hist,
          isPaiementEditable: isPaiementEditable,
          facture: facture);
    }

    return Column(
      children: [
        if (fromEntreprise == null &&
            paiements.isNotEmpty &&
            !facture.isDeleted) ...{
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(
                width: 30,
              ),
              Text(
                "Dernier paiements",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: MyStyle.night,
                    fontSize: 16),
              ),
              IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, WebHistoriquePaiements.routeName,
                      arguments: {
                        "historiquesPaiements": paiements,
                      });
                },
                icon: const Icon(
                  Icons.keyboard_arrow_right,
                  size: 36,
                ),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: WebPaiementItem(
              paiement: paiements[0],
            ),
          ),
        },
        fromEntreprise != null && user.type_user_id != 1 && !facture.isDeleted
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(
                    width: 30,
                  ),
                  Text(
                    "Historique",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: MyStyle.night,
                      fontSize: 16,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.pushNamed(
                          context, HistorisationFacture.routeName,
                          arguments: {
                            "facture": facture,
                          });
                    },
                    icon: const Icon(
                      Icons.keyboard_arrow_right,
                      size: 36,
                    ),
                  )
                ],
              )
            : const SizedBox.shrink(),
        const SizedBox(
          height: 5,
        ),
        fromEntreprise != null && user.type_user_id != 1 && !facture.isDeleted
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: HistorisationItem(
                    historisation: historisation,
                    isPaiementEditable: isPaiementEditable,
                    facture: facture,
                    onClick: () {
                      onClick(
                        hist: historisation,
                        isPaiementEditable: isPaiementEditable,
                      );
                    }),
              )
            : const SizedBox.shrink(),
        const SizedBox(height: 20),
      ],
    );
  }
}
