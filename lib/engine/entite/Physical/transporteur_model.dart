import '../../../utils/global_functions.dart';

class TransporteurModel {
  final int id, factureId;
  final String nom, prenom, adresse, contact, dateCreation;

  TransporteurModel({
    required this.id,
    required this.factureId,
    required this.nom,
    required this.adresse,
    required this.contact,
    required this.prenom,
    required this.dateCreation,
  });

  factory TransporteurModel.fromMap(Map<String, dynamic> element) {
    String dateCreation = formatDate(element["date_creation"] ?? "");

    return TransporteurModel(
      nom: element["nom"] ?? "",
      prenom: element["prenom"] ?? "",
      contact: element["contact"] ?? "",
      factureId: int.tryParse(element["facture_id"] ?? "0") ?? 0,
      id: int.tryParse(element["id"] ?? "0") ?? 0,
      adresse: element["adresse"] ?? "",
      dateCreation: dateCreation,
    );
  }

  // Constructeur nommé qui initialise tous les champs avec des valeurs par défaut
  TransporteurModel.init()
      : id = 0,
        factureId = 0,
        nom = "",
        prenom = "",
        adresse = "",
        contact = "",
        dateCreation = "";
}
