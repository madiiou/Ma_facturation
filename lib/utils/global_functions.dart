import 'package:flutter/material.dart';
import 'package:winnastock/utils/my_style.dart';
import 'package:winnastock/vues/mobile_vues/medium_screen/home/home.dart';

import '../engine/entite/Physical/facture.dart';
import '../engine/entite/Physical/historisation.dart';

import '../engine/interface/Observateur.dart';
import '../model/Model.dart';
import '../vues/mobile_vues/medium_screen/update_paiement/update_paiement.dart';
import 'app_message.dart';

String formatDate(String inputDate) {
  DateTime date = DateTime.parse(inputDate);

  List<String> monthsInFrench = [
    "JAN",
    "FEV",
    "MARS",
    "AVR",
    "MAI",
    "JUIN",
    "JUIL",
    "AOÛT",
    "SEP",
    "OCT",
    "NOV",
    "DEC"
  ];

  String formattedDate =
      "${date.day} ${monthsInFrench[date.month - 1]} ${date.year}  ${date.hour}:${date.minute}";

  return formattedDate;
}

String formatDateLessHourAndMinute(String inputDate) {
  DateTime date = DateTime.parse(inputDate);

  List<String> monthsInFrench = [
    "JAN",
    "FEV",
    "MARS",
    "AVR",
    "MAI",
    "JUIN",
    "JUIL",
    "AOÛT",
    "SEP",
    "OCT",
    "NOV",
    "DEC"
  ];

  String formattedDate =
      "${date.day} ${monthsInFrench[date.month - 1]} ${date.year}";

  return formattedDate;
}

//la fonction qui me permet d'extraire le numéro du jours ,
int extraireNumeroDuJour(String date) {
  // Vérification que la date n'est pas vide ou nulle
  if (date.isEmpty) {
    throw ArgumentError("La date ne peut pas être vide ou nulle.");
  }

  // Extraction du jour à partir de la chaîne de date
  try {
    DateTime dateTime = DateTime.parse(date);
    return dateTime.day; // Retourne le numéro du jour (1, 2, 3, etc.)
  } catch (e) {
    throw const FormatException("La date doit être au format 'YYYY-MM-DD'.");
  }
}

// Function to show the bottom sheet
void showOptionsBottomSheet({
  required BuildContext context,
  required Historisation historisation,
  required Facture facture,
  bool isPaiementEditable = false,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(25),
      ),
    ),
    backgroundColor: Colors.white,
    builder: (BuildContext context) {
      return FractionallySizedBox(
        heightFactor: 0.6,
        widthFactor: 1,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                infoRow(
                  context: context,
                  title: "Réalisé par",
                  value: "${historisation.prenom} ${historisation.nom}",
                ),
                infoRow(
                  context: context,
                  title: "Action",
                  value: historisation.commentaire,
                ),
                if (historisation.montant > 0) ...{
                  infoRow(
                    context: context,
                    title: "Mode de paiement",
                    value: "${historisation.type}",
                  ),
                },
                if (historisation.montant > 0) ...{
                  infoRow(
                    context: context,
                    title: "Montant",
                    value: "${historisation.montant}",
                  ),
                },
                if (historisation.details!.isNotEmpty) ...{
                  infoRow(
                    context: context,
                    title: historisation.details!.keys.elementAt(0),
                    value: historisation.details!.values.elementAt(0),
                  ),
                  infoRow(
                    context: context,
                    title: historisation.details!.keys.elementAt(1),
                    value: historisation.details!.values.elementAt(1),
                  ),
                },
                infoRow(
                  context: context,
                  title: "Date",
                  value: historisation.date,
                ),
                const SizedBox(
                  height: 10,
                ),

                ///******************* debut de l'ajout */

                if (historisation.nouveauType!.isNotEmpty) ...{
                  const SizedBox(
                    height: 10,
                  ),
                  Divider(
                    color: MyStyle.night,
                    height: 3,
                  ),
                  // ignore: equal_elements_in_set
                  const SizedBox(
                    height: 10,
                  ),
                  infoRow(
                    context: context,
                    title: "Action",
                    value: "Modification du paiement",
                  ),
                  infoRow(
                    context: context,
                    title: "Nouveau Mode de paiement",
                    value: "${historisation.nouveauType}",
                  ),
                  infoRow(
                    context: context,
                    title: "Nouveau Montant",
                    value: "${historisation.nouveauMontant}",
                  ),
                  if (historisation.nouveauDetails!.isNotEmpty) ...{
                    infoRow(
                      context: context,
                      title: historisation.nouveauDetails!.keys.elementAt(0),
                      value: historisation.nouveauDetails!.values.elementAt(0),
                    ),
                    infoRow(
                      context: context,
                      title: historisation.nouveauDetails!.keys.elementAt(1),
                      value: historisation.nouveauDetails!.values.elementAt(1),
                    ),
                  },
                  infoRow(
                    context: context,
                    title: "Date de modification",
                    value: "${historisation.updatedAt}",
                  ),
                  // ignore: equal_elements_in_set
                  const SizedBox(
                    height: 10,
                  ),
                },

                ///******************* fin de l'ajout */
                if (isPaiementEditable) ...{
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: ElevatedButton(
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
                      child: Text(
                        "Modifier le paiement",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: MediaQuery.of(context).size.width * 0.03,
                        ),
                      ),
                    ),
                  ),
                },
              ],
            ),
          ),
        ),
      );
    },
  );
}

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
        title: const Text("Détails de l'historique"),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Fermer"),
          ),
          if (isPaiementEditable)
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: MyStyle.cambridgeBlue,
              ),
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushNamed(
                  context,
                  UpdatePaiement.routeName,
                  arguments: {
                    'facture': facture,
                    'historisation': historisation,
                  },
                );
              },
              child: const Text("Modifier le paiement",
                  style: TextStyle(color: Colors.white)),
            ),
        ],
      );
    },
  );
}

// Méthode pour parser le champ `details`
Map<String, String>? parseDetails(String rawDetails) {
  // Si `details` est vide ou contient uniquement des accolades vides
  if (rawDetails == "{}") {
    return null;
  }

  // Supprimer les accolades et les espaces inutiles
  rawDetails = rawDetails.replaceAll(RegExp(r'[\{\}]'), '').trim();

  // Supprimer les guillemets autour de la première clé et de la dernière valeur
  rawDetails = rawDetails.replaceFirst(
      RegExp(r'^"'), ''); // Supprimer guillemet au début
  rawDetails = rawDetails.replaceFirst(
      RegExp(r'^"'), ''); // Supprimer guillemet a la fin

  // Diviser par les virgules pour obtenir chaque paire clé-valeur
  List<String> pairs = rawDetails.split(',');

  // Construire un Map à partir des paires
  Map<String, String> parsedDetails = {};
  for (String pair in pairs) {
    // Diviser chaque paire clé:valeur
    List<String> keyValue = pair.split(':').map((e) => e.trim()).toList();

    if (keyValue.length == 2) {
      // Supprimer les guillemets autour des clés et des valeurs
      String key = keyValue[0].replaceAll(
          RegExp(r'^"|"$'), ''); // Supprimer les guillemets de la clé
      String value = keyValue[1].replaceAll(
          RegExp(r'^"|"$'), ''); // Supprimer les guillemets de la valeur
      parsedDetails[key] = value;
    }
  }

  return parsedDetails;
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
            fontSize: MediaQuery.of(context).size.width * 0.036,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: MyStyle.cambridgeBlue,
            fontWeight: FontWeight.bold,
            fontSize: MediaQuery.of(context).size.width * 0.036,
          ),
        ),
      ],
    ),
  );
}

void showAlertIntoCreateProduct(
    {required BuildContext context, required String message}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: MediaQuery.of(context).size.width * 0.85,
              // height: MediaQuery.of(context).size.height * 0.3,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(
                    color: MyStyle.night,
                    width: 5,
                  ),
                  bottom: BorderSide(
                    color: MyStyle.night,
                    width: 5,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 10,
                  right: 10,
                  top: 26,
                  bottom: 10,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Information",
                      style: TextStyle(
                        color: MyStyle.night,
                        fontWeight: FontWeight.w700,
                        fontSize: MediaQuery.of(context).size.width * 0.035,
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(
                      message,
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        color: MyStyle.night,
                        fontWeight: FontWeight.w600,
                        fontSize: MediaQuery.of(context).size.width * 0.032,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: MediaQuery.of(context).size.width * 0.35,
                          height: MediaQuery.of(context).size.height * 0.05,
                          decoration: BoxDecoration(
                            color: MyStyle.night,
                            borderRadius: BorderRadius.circular(
                              MediaQuery.of(context).size.width * 0.08,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "J'ai compris",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.035,
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            Positioned(
              top: -MediaQuery.of(context).size.width * 0.05,
              left: 0,
              right: 0,
              child: Container(
                height: MediaQuery.of(context).size.width * 0.13,
                width: MediaQuery.of(context).size.width * 0.13,
                decoration:
                    BoxDecoration(color: MyStyle.night, shape: BoxShape.circle),
                child: Center(
                  child: Icon(
                    Icons.info,
                    color: Colors.white,
                    size: MediaQuery.of(context).size.width * 0.09,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

void showAlertInfoIntoSouscription(
    {required BuildContext context,
    required String message,
    String title = "Information",
    required Function() onYesClicked}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: MediaQuery.of(context).size.width * 0.85,
              // height: MediaQuery.of(context).size.height * 0.3,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(
                    color: MyStyle.night,
                    width: 5,
                  ),
                  bottom: BorderSide(
                    color: MyStyle.night,
                    width: 5,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 10,
                  right: 10,
                  top: 26,
                  bottom: 10,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: MyStyle.night,
                        fontWeight: FontWeight.w700,
                        fontSize: MediaQuery.of(context).size.width * 0.035,
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(
                      message,
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        color: MyStyle.night,
                        fontWeight: FontWeight.w600,
                        fontSize: MediaQuery.of(context).size.width * 0.032,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.35,
                            height: MediaQuery.of(context).size.height * 0.05,
                            decoration: BoxDecoration(
                              color: MyStyle.night,
                              borderRadius: BorderRadius.circular(
                                MediaQuery.of(context).size.width * 0.08,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "Non",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize:
                                      MediaQuery.of(context).size.width * 0.035,
                                ),
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            onYesClicked();
                            Navigator.pop(context);
                          },
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.35,
                            height: MediaQuery.of(context).size.height * 0.05,
                            decoration: BoxDecoration(
                              color: MyStyle.cambridgeBlue,
                              borderRadius: BorderRadius.circular(
                                MediaQuery.of(context).size.width * 0.08,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "Oui",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize:
                                      MediaQuery.of(context).size.width * 0.035,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: -MediaQuery.of(context).size.width * 0.05,
              left: 0,
              right: 0,
              child: Container(
                height: MediaQuery.of(context).size.width * 0.13,
                width: MediaQuery.of(context).size.width * 0.13,
                decoration:
                    BoxDecoration(color: MyStyle.night, shape: BoxShape.circle),
                child: Center(
                  child: Icon(
                    Icons.info,
                    color: Colors.white,
                    size: MediaQuery.of(context).size.width * 0.09,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

void showUnpaidInvoiceAlert(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: Colors.red, width: 2),
        ),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          height: MediaQuery.of(context).size.height * 0.2,
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Facture impayée",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              const Text(
                "Cette facture a été livrée depuis 15 jours et n'a pas encore été soldée.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text(
                    "OKAY",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

void showDialogToDeleteFacture({
  required BuildContext context,
  required Function() onClick,
  String message =
      "Voulez-vous vraiment supprimer cette facture ? Cette action est irréversible.",
  String title = "Suppression de facture",
}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: Colors.red, width: 2),
        ),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      "Non",
                      style: TextStyle(
                        color: MyStyle.night,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: onClick,
                    child: const Text(
                      "Oui",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

deleteOneFacture({
  required BuildContext context,
  required Model model,
  required Facture facture,
  required Observateur obs,
}) async {
  bool response = await model.deleteFacture(
    obs,
    facture.id.toString(),
    facture.commande_id.toString(),
  );

  if (response) {
    showScaffoldMessage(
      // ignore: use_build_context_synchronously
      context,
      "Facture Supprimé",
      const Icon(
        Icons.check,
        color: Colors.white,
      ),
      MyStyle.cambridgeBlue,
    );

    Navigator.push(
      // ignore: use_build_context_synchronously
      context,
      MaterialPageRoute(
        builder: (context) => const Home(initialIndex: 2),
      ),
    );
  } else {
    if (context.mounted) {
      showScaffoldMessage(
        // ignore: use_build_context_synchronously
        context,
        "Erreur lors de la suppression",
        const Icon(
          Icons.close,
          color: Colors.white,
        ),
        Colors.redAccent,
      );
      Navigator.pop(context);
    }
  }
}

putFactureOnCorbeille({
  required BuildContext context,
  required Model model,
  required Facture facture,
  required Observateur obs,
}) async {
  bool response = await model.mettreFactureEnCorbeille(
    obs,
    facture.id.toString(),
  );

  if (response) {
    showScaffoldMessage(
      // ignore: use_build_context_synchronously
      context,
      "Facture mise en corbeille",
      const Icon(
        Icons.check,
        color: Colors.white,
      ),
      MyStyle.cambridgeBlue,
    );

    Navigator.push(
      // ignore: use_build_context_synchronously
      context,
      MaterialPageRoute(
        builder: (context) => const Home(initialIndex: 2),
      ),
    );
  } else {
    if (context.mounted) {
      showScaffoldMessage(
        // ignore: use_build_context_synchronously
        context,
        "Erreur lors de la mise en corbeille",
        const Icon(
          Icons.close,
          color: Colors.white,
        ),
        Colors.redAccent,
      );
      Navigator.pop(context);
    }
  }
}
