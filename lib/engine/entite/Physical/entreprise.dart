class Entreprise {
  final int id, manager, typeEntrepriseId;
  final String nom, logo, contact, adresse;

  Entreprise({
    required this.id,
    required this.manager,
    required this.typeEntrepriseId,
    required this.nom,
    required this.contact,
    required this.logo,
    required this.adresse,
  });

  factory Entreprise.fromMap(Map<String, dynamic> element) {
    int id = int.tryParse(element["id"] ?? "0") ?? 0;
    int manager = int.tryParse(element["manager"] ?? "0") ?? 0;
    int typeEntrepriseId =
        int.tryParse(element["type_entreprise_id"] ?? "0") ?? 0;
    String nom = element["nom"] ?? "";
    String contact = element["contact"] ?? "";
    String logo = element["logo"] ?? "";
    String adresse = element["addresse"] ?? "";

    return Entreprise(
      id: id,
      manager: manager,
      typeEntrepriseId: typeEntrepriseId,
      nom: nom,
      contact: contact,
      logo: logo,
      adresse: adresse,
    );
  }
}
