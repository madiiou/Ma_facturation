class EntrepriseHeaderFooterModel {
  final int entrepriseId, id;
  String header, footer;

  int isActivate = 0;

  EntrepriseHeaderFooterModel({
    required this.entrepriseId,
    required this.header,
    required this.footer,
    required this.id,
    this.isActivate = 0,
  });

  factory EntrepriseHeaderFooterModel.fromMap(Map<String, dynamic> element) {
    int entrepriseID = int.tryParse(element["entreprise_id"] ?? "0") ?? 0;
    int id = int.tryParse(element["id"] ?? "0") ?? 0;
    int isActivate = int.tryParse(element["is_activate"] ?? "0") ?? 0;

    String header = element["header"] ?? "";
    String footer = element["footer"] ?? "";

    return EntrepriseHeaderFooterModel(
      id: id,
      entrepriseId: entrepriseID,
      header: header,
      footer: footer,
      isActivate: isActivate,
    );
  }
}
