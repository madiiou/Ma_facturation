import '../../../utils/global_functions.dart';

class Recu {
  final int id;
  final int client_id;
  final int entrepriseId;
  final String date_creation;
  final String numero;
  final String nom_entreprise;
  final String client_telephone;
  final String prenom_nom;
  final String entreprise_logo;
  final String entreprise_contact;
  final String entreprise_addresse;
  final double montant;
  final String type;
  final String description;
  final String periode;
  final String adresse;
  final String service;
  final bool isDeleted;
  final String deletedAt;

  Recu({
    required this.id,
    required this.client_id,
    required this.entrepriseId,
    required this.date_creation,
    required this.numero,
    required this.nom_entreprise,
    required this.client_telephone,
    required this.prenom_nom,
    required this.entreprise_logo,
    required this.entreprise_contact,
    required this.entreprise_addresse,
    required this.montant,
    required this.type,
    required this.description,
    this.periode = "",
    this.adresse = "",
    this.service = "",
    required this.isDeleted,
    required this.deletedAt,
  });

  factory Recu.fromJson(Map<String, dynamic> json) {
    return Recu(
      id: int.tryParse(json["id"] ?? "0") ?? 0,
      client_id: int.tryParse(json["client_id"] ?? "0") ?? 0,
      entrepriseId: int.tryParse(json["entreprise_id"] ?? "0") ?? 0,
      date_creation: formatDate(json["date_creation"] ?? ""),
      numero: json["numero"] ?? "",
      nom_entreprise: json["entreprise_nom"] ?? "",
      client_telephone: json["client_telephone"] ?? "",
      prenom_nom: "${json["client_prenom"] ?? ""} ${json["client_nom"] ?? ""}",
      entreprise_logo: json["entreprise_logo"] ?? "",
      entreprise_contact: json["entreprise_contact"] ?? "",
      entreprise_addresse: json["entreprise_addresse"] ?? "",
      montant: double.tryParse(json["montant"] ?? "0.0") ?? 0.0,
      type: json["type"] ?? "",
      description: json["description"] ?? "",
      periode: json["periode"] ?? "",
      adresse: json["adresse"] ?? "",
      service: json["service"] ?? "",
      isDeleted: int.tryParse(json["is_deleted"] ?? "0") == 1,
      deletedAt: json["deleted_at"] ?? "",
    );
  }
}
