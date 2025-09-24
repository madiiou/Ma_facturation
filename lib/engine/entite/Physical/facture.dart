import '../../../utils/global_functions.dart';

class Facture {
  final int id,
      client_id,
      commande_id,
      etat,
      onEvent,
      entrepriseId,
      jourDepuisLivraison;
  final String date_creation,
      dernier_paiement,
      numero,
      nom_entreprise,
      client_telephone,
      prenom_nom,
      entreprise_logo,
      entreprise_contact,
      entreprise_addresse,
      deletedAt;
  final double total, reste_payer;
  final DateTime original_date;
  final String? commentaire; // Champ commentaire nullable
  bool isCanceled;
  bool isDelivred;
  bool isDeleted;

  Facture({
    required this.id,
    required this.client_id,
    required this.commande_id,
    required this.date_creation,
    required this.dernier_paiement,
    required this.total,
    required this.etat,
    required this.numero,
    required this.reste_payer,
    required this.nom_entreprise,
    required this.client_telephone,
    required this.prenom_nom,
    required this.entreprise_logo,
    required this.original_date,
    required this.entreprise_addresse,
    required this.entreprise_contact,
    this.onEvent = 0,
    required this.isCanceled,
    required this.isDelivred,
    required this.isDeleted,
    this.commentaire,
    required this.entrepriseId,
    required this.jourDepuisLivraison,
    required this.deletedAt,
  });

  // Factory pour créer une instance de Facture à partir d'un Map (JSON)
  factory Facture.fromJson(Map<String, dynamic> json) {
    int id = int.tryParse(json["id"] ?? "0") ?? 0;
    int jourDepuisLivraison =
        int.tryParse(json["jours_depuis_livraison"] ?? "0") ?? 0;
    int clientId = int.tryParse(json["client_id"] ?? "0") ?? 0;
    int commandeId = int.tryParse(json["commande_id"] ?? "0") ?? 0;
    int etat = int.tryParse(json["etat"] ?? "0") ?? 0;
    int isCanceled = int.tryParse(json["is_canceled"] ?? "0") ?? 0;
    int isDelivred = int.tryParse(json["is_delivred"] ?? "0") ?? 0;
    int isDeleted = int.tryParse(json["is_deleted"] ?? "0") ?? 0;
    int entrepriseId = int.tryParse(json["entreprise_id"] ?? "0") ?? 0;

    String dateCreation = json["date_creation"] ?? "";
    String deletedAt = json["deleted_at"] ?? "";
    String dernierPaiement = json["dernier_paiement"] ?? "";
    DateTime originaldate = DateTime.parse(dateCreation);
    String? commentaire =
        (json["commentaire"]?.isEmpty ?? true) ? null : json["commentaire"];

    return Facture(
      id: id,
      client_id: clientId,
      commande_id: commandeId,
      date_creation: formatDate(dateCreation),
      deletedAt: deletedAt == "" ? "" : formatDate(deletedAt),
      dernier_paiement: formatDateLessHourAndMinute(dernierPaiement),
      total: double.tryParse(json["total"] ?? "0.0") ?? 0.0,
      etat: etat,
      numero: json["numero"] ?? "",
      reste_payer: double.tryParse(json["reste_payer"] ?? "0.0") ?? 0.0,
      nom_entreprise: json["entreprise_nom"] ?? "",
      client_telephone: json["client_telephone"] ?? "",
      prenom_nom: "${json["client_prenom"] ?? ""} ${json["client_nom"] ?? ""}",
      entreprise_logo: json["entreprise_logo"] ?? "",
      original_date: originaldate,
      entreprise_addresse: json["entreprise_addresse"] ?? "",
      entreprise_contact: json["entreprise_contact"] ?? "",
      isCanceled: isCanceled == 1,
      isDelivred: isDelivred == 1,
      isDeleted: isDeleted == 1,
      commentaire: commentaire,
      entrepriseId: entrepriseId,
      jourDepuisLivraison: jourDepuisLivraison,
    );
  }
}
