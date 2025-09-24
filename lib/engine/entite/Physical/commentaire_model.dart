class CommentaireModel {
  final int id, factureId, utilisateurId;
  final String typeAction, commentaire, prenom, nom, date;

  CommentaireModel({
    required this.id,
    required this.factureId,
    required this.utilisateurId,
    required this.typeAction,
    required this.commentaire,
    required this.prenom,
    required this.nom,
    required this.date,
  });

  factory CommentaireModel.fromMap(Map<String, dynamic> element) {
    int id = int.tryParse(element["id"]?.toString() ?? "0") ?? 0;
    int factureId = int.tryParse(element["facture_id"]?.toString() ?? "0") ?? 0;
    int utilisateurId =
        int.tryParse(element["utilisateur_id"]?.toString() ?? "0") ?? 0;

    String typeAction = element["type_action"] ?? "";
    String commentaire = element["commentaire"] ?? "";
    String prenom = element["prenom"] ?? "";
    String nom = element["nom"] ?? "";
    String date = element["date_action"] ?? "";

    return CommentaireModel(
      id: id,
      factureId: factureId,
      utilisateurId: utilisateurId,
      typeAction: typeAction,
      commentaire: commentaire,
      prenom: prenom,
      nom: nom,
      date: date,
    );
  }
}
