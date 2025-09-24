import '../../../utils/global_functions.dart';

class Historisation {
  late final String nom, prenom, image, commentaire, date;
  late final int userID, statut, paiementId;
  late final double montant;
  late final double nouveauMontant;
  String? type, nouveauType, updatedAt;

  Map<String, String>? details, nouveauDetails;

  Historisation({
    required this.nom,
    required this.prenom,
    required this.image,
    required this.commentaire,
    required this.statut,
    required this.userID,
    required this.date,
    required this.montant,
    required this.paiementId,
    this.type,
    this.details,
    this.nouveauType,
    this.nouveauDetails,
    this.updatedAt,
    required this.nouveauMontant,
  });

  Historisation.fromNothing()
      : nom = "",
        prenom = "",
        image = "",
        commentaire = "",
        statut = 0,
        userID = 0,
        date = "",
        montant = 0.0,
        type = null,
        paiementId = 0,
        nouveauDetails = null,
        nouveauType = null,
        updatedAt = null,
        //nouveauMontant = 0,
        details = null;

  factory Historisation.fromMap(Map<String, dynamic> element) {
    Map<String, String>? nouveauDetails;
    String updatedAtt = "";

    if (element["nouveau_details"] != null &&
        element["nouveau_details"].length == 4) {
      nouveauDetails = {};
    } else {
      nouveauDetails = parseDetails(element["nouveau_details"]);
    }
    if (element["updated_at"] == null) {
      updatedAtt = "";
    } else {
      updatedAtt = formatDate(element["updated_at"] ?? "");
    }

    Map<String, String>? details = parseDetails(element["paiement_details"]);

    String formattedDate = formatDate(element["date"] ?? "");

    return Historisation(
      nom: element["nom"] ?? "",
      prenom: element["prenom"] ?? "",
      image: element["image"] ?? "",
      commentaire: element["commentaire"] ?? "",
      statut: int.tryParse(element["statut"] ?? "0") ?? 0,
      userID: int.tryParse(element["user_id"] ?? "0") ?? 0,
      paiementId: int.tryParse(element["paiement_id"] ?? "0") ?? 0,
      date: formattedDate,
      updatedAt: updatedAtt,
      montant: double.tryParse(element["montant"] ?? "0.0") ?? 0.0,
      nouveauType: element["nouveau_type"] ?? "",
      type: element["paiement_type"],
      nouveauMontant:
          double.tryParse(element["nouveau_montant"] ?? "0.0") ?? 0.0,
      details: details,
      nouveauDetails: nouveauDetails!,
    );
  }
}
