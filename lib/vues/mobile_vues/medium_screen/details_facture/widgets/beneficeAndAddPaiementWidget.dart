import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/facture.dart';
import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../utils/my_style.dart';
import '../../nouveau_paiement/nouveau_paiement.dart';
import 'benefices.dart';

class Beneficeandaddpaiementwidget extends StatelessWidget {
  final String? fromEntreprise;
  final User user;
  final Facture facture;

  const Beneficeandaddpaiementwidget({
    super.key,
    required this.user,
    required this.facture,
    required this.fromEntreprise,

  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        fromEntreprise != null &&
                user.type_user_id == 3 &&
                !facture.isCanceled &&
                !facture.isDeleted
            ? ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: MyStyle.cambridgeBlue,
                ),
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    Benefices.routeName,
                    arguments: {
                      'clientId': facture.client_id,
                      'commandeID': facture.commande_id,
                      'factureNumero': facture.numero,
                      'factureTotale': facture.total,
                      'factureEtat': facture.etat,
                      'factureReste': facture.reste_payer,
                      'factureId': facture.id,
                      'fromEntreprise': "fromEntreprise",
                      'entrepriseNom': facture.nom_entreprise,
                      'entreprise_logo': facture.entreprise_logo,
                    },
                  );
                },
                child: const Text(
                  "Bénéfices",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              )
            : const SizedBox.shrink(),
        facture.etat == 0 &&
                fromEntreprise != null &&
                user.type_user_id != 1 &&
                !facture.isCanceled &&
                !facture.isDeleted
            ? ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: MyStyle.night,
                ),
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    NouveauPaiement.routeName,
                    arguments: {
                      'factureNumero': facture.numero,
                      'factureReste': facture.reste_payer,
                      'factureId': facture.id,
                    },
                  );
                },
                child: const Text(
                  "Nouveau Paiement",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              )
            : const SizedBox.shrink()
      ],
    );
  }
}
