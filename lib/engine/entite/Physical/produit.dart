class Produit {
  late int id,
      categorieID,
      stockID,
      qpt,
      qtCarton,
      totalUnite,
      totalDouzaine,
      totalCarton;
  late String designation, description, devise, prixAchat, image;
  late double prix, quantite;
  late List<String> methodesFournitures;
  late List<int> methodesProduitIds;
  late List<int> methodeCoefficient;
  late List<double> methodePrices;

  Produit.forShowingTotalforEvent({
    required this.id,
    required this.designation,
    required this.description,
    required this.image,
    required this.totalUnite,
    required this.totalDouzaine,
    required this.totalCarton,
  });

  Produit({
    required this.designation,
    required this.prix,
    required this.id,
    required this.categorieID,
    required this.stockID,
    required this.quantite,
    required this.description,
    required this.devise,
    required this.image,
  });

  Produit.forPrincipale({
    required this.designation,
    required this.prix,
    required this.id,
    required this.categorieID,
    required this.stockID,
    required this.quantite,
    required this.description,
    required this.devise,
    required this.image,
    required this.prixAchat,
    required this.qtCarton,
  });

  Produit.avecMethodes({
    required this.designation,
    required this.prix,
    required this.id,
    required this.categorieID,
    required this.stockID,
    required this.quantite,
    required this.description,
    required this.devise,
    required this.image,
    required this.methodeCoefficient,
    required this.methodesFournitures,
    required this.methodesProduitIds,
    required this.methodePrices,
  });

  Produit.forEvent({
    required this.designation,
    required this.description,
    required this.quantite,
    required this.devise,
    required this.prix,
  });

  //****************************Factories **********************/
  // Factory for Produit.forPrincipale
  factory Produit.fromPrincipaleMap(Map<String, dynamic> element) {
    return Produit.forPrincipale(
      designation: element["designation"] ?? "",
      prix: double.tryParse(element["prix"] ?? "0.0") ?? 0.0,
      id: int.tryParse(element["id"] ?? "0") ?? 0,
      categorieID: int.tryParse(element["categorie_id"] ?? "0") ?? 0,
      stockID: int.tryParse(element["stock_id"] ?? "0") ?? 0,
      quantite: double.tryParse(element["quantite"] ?? "0") ?? 0.0,
      description: element["description"] ?? "",
      devise: element["devise"] ?? "",
      image: element["image"] ?? "",
      prixAchat: element["prix_achat"] ?? "",
      qtCarton: int.tryParse(element["qte_carton"] ?? "0") ?? 0,
    );
  }

  // Factory for Produit.forShowingTotalforEvent
  factory Produit.fromShowingTotalforEventMap(Map<String, dynamic> element) {
    return Produit.forShowingTotalforEvent(
      id: int.tryParse(element["id"] ?? "0") ?? 0,
      designation: element["designation"] ?? "",
      description: element["description"] ?? "",
      image: element["image"] ?? "",
      totalUnite: int.tryParse(element["total_unite"] ?? "0") ?? 0,
      totalDouzaine: int.tryParse(element["total_douzaine"] ?? "0") ?? 0,
      totalCarton: int.tryParse(element["total_carton"] ?? "0") ?? 0,
    );
  }

// Factory for Produit constructor
  factory Produit.fromMap(Map<String, dynamic> element) {
    return Produit(
      designation: element["designation"] ?? "",
      prix: double.tryParse(element["prix"] ?? "0.0") ?? 0.0,
      id: int.tryParse(element["id"] ?? "0") ?? 0,
      categorieID: int.tryParse(element["categorie_id"] ?? "0") ?? 0,
      stockID: int.tryParse(element["stock_id"] ?? "0") ?? 0,
      quantite: double.tryParse(element["quantite"] ?? "0") ?? 0,
      description: element["description"] ?? "",
      devise: element["devise"] ?? "",
      image: element["image"] ?? "",
    );
  }

  factory Produit.fromForEventMap(Map<String, dynamic> element) {
    return Produit.forEvent(
      designation: element["designation"] ?? "",
      prix: double.tryParse(element["prix"] ?? "0.0") ?? 0.0,
      quantite: double.tryParse(element["quantite"] ?? "0") ?? 0,
      description: element["description"] ?? "",
      devise: element["devise"] ?? "",
    );
  }
}
