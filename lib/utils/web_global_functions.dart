import 'package:custom_text_form_field_plus/custom_text_form_field_plus.dart';
import 'package:flutter/material.dart';

import '../engine/entite/Physical/facture.dart';
import '../engine/entite/Physical/historisation.dart';
import '../vues/mobile_vues/medium_screen/update_paiement/update_paiement.dart';
import 'custom_textfield_column.dart';
import 'my_style.dart';

void showHistoriqueDetailsForWeb({
  required BuildContext context,
  required Historisation historisation,
  required Facture facture,
  bool isPaiementEditable = false,
}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              infoRow(
                  context: context,
                  title: "Réalisé par",
                  value: "${historisation.prenom} ${historisation.nom}"),
              infoRow(
                  context: context,
                  title: "Action",
                  value: historisation.commentaire),
              if (historisation.montant > 0) ...[
                infoRow(
                    context: context,
                    title: "Mode de paiement",
                    value: "${historisation.type}"),
                infoRow(
                    context: context,
                    title: "Montant",
                    value: "${historisation.montant}"),
              ],
              if (historisation.details!.isNotEmpty) ...[
                infoRow(
                    context: context,
                    title: historisation.details!.keys.elementAt(0),
                    value: historisation.details!.values.elementAt(0)),
                infoRow(
                    context: context,
                    title: historisation.details!.keys.elementAt(1),
                    value: historisation.details!.values.elementAt(1)),
              ],
              infoRow(
                  context: context, title: "Date", value: historisation.date),
              if (historisation.nouveauType!.isNotEmpty) ...[
                const Divider(),
                const SizedBox(height: 10),
                infoRow(
                    context: context,
                    title: "Action",
                    value: "Modification du paiement"),
                infoRow(
                    context: context,
                    title: "Nouveau Mode de paiement",
                    value: "${historisation.nouveauType}"),
                infoRow(
                    context: context,
                    title: "Nouveau Montant",
                    value: "${historisation.nouveauMontant}"),
                if (historisation.nouveauDetails!.isNotEmpty) ...[
                  infoRow(
                      context: context,
                      title: historisation.nouveauDetails!.keys.elementAt(0),
                      value: historisation.nouveauDetails!.values.elementAt(0)),
                  infoRow(
                      context: context,
                      title: historisation.nouveauDetails!.keys.elementAt(1),
                      value: historisation.nouveauDetails!.values.elementAt(1)),
                ],
                infoRow(
                    context: context,
                    title: "Date de modification",
                    value: "${historisation.updatedAt}"),
              ],
              if (isPaiementEditable) ...{
                const SizedBox(
                  height: 5,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MyStyle.cambridgeBlue,
                  ),
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      UpdatePaiement.routeName,
                      arguments: {
                        'facture': facture,
                        'historisation': historisation,
                      },
                    );
                  },
                  child: const Text(
                    "Modifier le paiement",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              }
            ],
          ),
        ),
      );
    },
  );
}

void webcCustomAlertDialogCreateLivreur({
  required BuildContext context,
  required String title,
  required String message,
  required TextEditingController prenomController,
  required TextEditingController nomController,
  required TextEditingController contactController,
  required TextEditingController adresseController,
  required GlobalKey formKey,
  required Function() onConfirm,
}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.7, // Définir une largeur fixe
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: MyStyle.night,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: MyStyle.night,
                  ),
                ),
                const SizedBox(height: 10),
                Form(
                  key: formKey,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        CustomTextFieldColumn(
                          title: "Prénom",
                          customtextfield: CustomTextFormField(
                            controller: prenomController,
                            keyboardType: TextInputType.name,
                            hintText: 'Entrer le prénom du transporteur',
                            validator: (String? value) =>
                                Validations.emptyValidation(value),
                          ),
                        ),
                        CustomTextFieldColumn(
                          title: "Nom",
                          customtextfield: CustomTextFormField(
                            controller: nomController,
                            keyboardType: TextInputType.name,
                            hintText: 'Entrer le nom du transporteur',
                            validator: (String? value) =>
                                Validations.emptyValidation(value),
                          ),
                        ),
                        CustomTextFieldColumn(
                          title: "Contact",
                          customtextfield: CustomTextFormField(
                            controller: contactController,
                            keyboardType: TextInputType.number,
                            hintText: 'Entrer le contact du transporteur',
                            validator: (String? value) =>
                                Validations.emptyValidation(value),
                          ),
                        ),
                        CustomTextFieldColumn(
                          title: "Adresse (Facultatif)",
                          customtextfield: CustomTextFormField(
                            controller: adresseController,
                            keyboardType: TextInputType.name,
                            hintText: "Entrer l'adresse du transporteur",
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Retour",
                        style: TextStyle(color: MyStyle.night),
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: MyStyle.night,
                      ),
                      onPressed: onConfirm,
                      child: const Text(
                        "Générer le bon",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}



Widget infoRow(
    {required String title,
    required String value,
    required BuildContext context}) {
  return Container(
    margin: const EdgeInsets.only(
      bottom: 4,
    ),
    child: Row(
      children: [
        Text(
          "$title : ",
          style: TextStyle(
            color: MyStyle.night,
            fontWeight: FontWeight.bold,
            fontSize: MediaQuery.of(context).size.height * 0.04,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: MyStyle.cambridgeBlue,
            fontWeight: FontWeight.bold,
            fontSize: MediaQuery.of(context).size.height * 0.04,
          ),
        ),
      ],
    ),
  );
}
