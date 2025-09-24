class ConcepteurModel {
  late final String nom, telephone, adresse,identifiant;
  late final int id;
  String? email, siteWeb, description; // Ces champs peuvent être null

  // Constructeur principal
  ConcepteurModel({
    required this.id,
    required this.nom,
    required this.telephone,
    required this.adresse,
    required this.identifiant,
    this.email,
    this.siteWeb,
    this.description,

  });

  factory ConcepteurModel.fromMap(Map<String, dynamic> element) {
    return ConcepteurModel(
      id: int.tryParse(element["id"].toString()) ?? 0,
      nom: element["nom"] ?? "",
      telephone: element["telephone"] ?? "",
      adresse: element["adresse"] ?? "",
      email: element["email"],
      siteWeb: element["site_web"],
      description: element["description"],
      identifiant: element["identifiant"],
    );
  }
}
