class QunatiteLivreeModel {
  final int quantiteUnite, quantiteCarton;
  final String typeStockage;

  bool isNotEmpty = true;

  QunatiteLivreeModel({
    required this.quantiteCarton,
    required this.quantiteUnite,
    required this.typeStockage,
    this.isNotEmpty = true,
  });

  factory QunatiteLivreeModel.fromMap(Map<String, dynamic> element) {
    int quantiteUnite =
        int.tryParse(element["quantite_livree_unite"] ?? "0") ?? 0;
    int quantiteCarton =
        int.tryParse(element["quantite_livree_carton"] ?? "0") ?? 0;

    String typeStockage = element["type_stockage"] ?? "";

    return QunatiteLivreeModel(
      quantiteCarton: quantiteCarton,
      quantiteUnite: quantiteUnite,
      typeStockage: typeStockage,
    );
  }
}
