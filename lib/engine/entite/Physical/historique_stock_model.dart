import 'package:winnastock/utils/global_functions.dart';

class HistoriqueStockModel {
  final String typeOperation, dateOperation, realisateurPrenom, realisateurNom;
  final int id,
      numeroAction,
      produitId,
      stockId,
      stockMigrationId,
      quantiteAncienne,
      quantiteNouvelle,
      prix,
      realisateurId;

  HistoriqueStockModel({
    required this.typeOperation,
    required this.dateOperation,
    required this.id,
    required this.numeroAction,
    required this.produitId,
    required this.stockId,
    required this.stockMigrationId,
    required this.realisateurId,
    required this.quantiteAncienne,
    required this.quantiteNouvelle,
    required this.prix,
    required this.realisateurNom,
    required this.realisateurPrenom,
  });

  factory HistoriqueStockModel.fromMap(Map<String, dynamic> element) {
    int id = int.tryParse(element["id"]?.toString() ?? "0") ?? 0;
    int numeroAction =
        int.tryParse(element["numero_action"]?.toString() ?? "0") ?? 0;
    int produitId = int.tryParse(element["produit_id"]?.toString() ?? "0") ?? 0;
    int stockId = int.tryParse(element["stock"]?.toString() ?? "0") ?? 0;
    int stockMigrationId =
        int.tryParse(element["stock_migration"]?.toString() ?? "0") ?? 0;
    int quantiteAncienne =
        int.tryParse(element["quantite_ancienne"]?.toString() ?? "0") ?? 0;
    int quantiteNouvelle =
        int.tryParse(element["quantite_nouvelle"]?.toString() ?? "0") ?? 0;
    int prix = int.tryParse(element["prix"]?.toString() ?? "0") ?? 0;
    int realisateurId =
        int.tryParse(element["realisateur_id"]?.toString() ?? "0") ?? 0;

    String typeOperation = element["type_operation"] ?? "";
    String dateOperation = element["date_operation"] ?? "";
    dateOperation = formatDate(dateOperation);
    String realisateurPrenom =
        element["prenom"] ?? ""; // Récupéré depuis la jointure avec `users`
    String realisateurNom =
        element["nom"] ?? ""; // Récupéré depuis la jointure avec `users`

    return HistoriqueStockModel(
      id: id,
      numeroAction: numeroAction,
      produitId: produitId,
      stockId: stockId,
      stockMigrationId: stockMigrationId,
      realisateurId: realisateurId,
      quantiteAncienne: quantiteAncienne,
      quantiteNouvelle: quantiteNouvelle,
      prix: prix,
      typeOperation: typeOperation,
      dateOperation: dateOperation,
      realisateurPrenom: realisateurPrenom,
      realisateurNom: realisateurNom,
    );
  }
}
