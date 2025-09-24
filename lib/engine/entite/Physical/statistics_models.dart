import '../../../utils/global_functions.dart';

class EmployeOuClientProlifques {
  final int id, nombreFactures;
  final String prenom, nom;
  bool isEmploye = true;

  int nombreFactureLivrees = 0;
  int nombreFactureSoldees = 0;

  EmployeOuClientProlifques({
    required this.id,
    required this.nombreFactures,
    required this.prenom,
    required this.nom,
    this.isEmploye = true,
    this.nombreFactureLivrees = 0,
    this.nombreFactureSoldees = 0,
  });

  factory EmployeOuClientProlifques.fromMap(
      Map<String, dynamic> element, bool isEmploye) {
    if (element.isEmpty) {
      throw ArgumentError("La map ne peut pas être vide ou nulle.");
    }

    int id = int.tryParse(element["id"]?.toString() ?? "0") ?? 0;
    int nombreFactureLivrees =
        int.tryParse(element["factures_livrees"]?.toString() ?? "0") ?? 0;

    int nombreFactureSoldees =
        int.tryParse(element["factures_soldees"]?.toString() ?? "0") ?? 0;
    int nombreFactures =
        int.tryParse(element["nombre_factures"]?.toString() ?? "0") ?? 0;
    String prenom = element["prenom"] ?? "";
    String nom = element["nom"] ?? "";

    return EmployeOuClientProlifques(
      id: id,
      nombreFactures: nombreFactures,
      prenom: prenom,
      nom: nom,
      isEmploye: isEmploye,
      nombreFactureLivrees: nombreFactureLivrees,
      nombreFactureSoldees: nombreFactureSoldees,
    );
  }
}

class VenteParStock {
  final int stockId, nombreProduitsVendus;
  final String stockNom;

  VenteParStock({
    required this.stockId,
    required this.nombreProduitsVendus,
    required this.stockNom,
  });

  factory VenteParStock.fromMap(Map<String, dynamic> element) {
    if (element.isEmpty) {
      throw ArgumentError("La map ne peut pas être vide ou nulle.");
    }

    int stockId =
        int.tryParse(element["stock_id"]?.toString() ?? "0") ?? 0;
    int nombreProduitsVendus =
        int.tryParse(element["nombre_produits_vendus"]?.toString() ?? "0") ?? 0;

    String stockNom = element["stock_nom"] ?? "";

    return VenteParStock(
      stockId: stockId,
      nombreProduitsVendus: nombreProduitsVendus,
      stockNom: stockNom,
    );
  }
}

class TopTroisProduitVendu {
  final int produitId, totalVentes;
  final String produitNom;

  TopTroisProduitVendu({
    required this.produitId,
    required this.totalVentes,
    required this.produitNom,
  });

  factory TopTroisProduitVendu.fromMap(Map<String, dynamic> element) {
    if (element.isEmpty) {
      throw ArgumentError("La map ne peut pas être vide ou nulle.");
    }

    int produitId = int.tryParse(element["produit_id"]?.toString() ?? "0") ?? 0;
    int totalVentes =
        int.tryParse(element["total_ventes_ponderees"]?.toString() ?? "0") ?? 0;

    String produitNom = element["produit_nom"] ?? "";

    return TopTroisProduitVendu(
      produitId: produitId,
      totalVentes: totalVentes,
      produitNom: produitNom,
    );
  }
}

class ModePaiementStatistic {
  final int totalPaiement;
  final String modePaiement;

  ModePaiementStatistic({
    required this.totalPaiement,
    required this.modePaiement,
  });

  factory ModePaiementStatistic.fromMap(Map<String, dynamic> element) {
    if (element.isEmpty) {
      throw ArgumentError("La map ne peut pas être vide ou nulle.");
    }
    int totalPaiement =
        int.tryParse(element["total_paiements"]?.toString() ?? "0") ?? 0;

    String modePaiement = element["mode_paiement"] ?? "";

    return ModePaiementStatistic(
      totalPaiement: totalPaiement,
      modePaiement: modePaiement,
    );
  }
}

class EvolutionVenteParJour {
  final int totalVentes, numeroDuJour, nbJoursMois;
  final String jour;

  EvolutionVenteParJour({
    required this.totalVentes,
    required this.numeroDuJour,
    required this.nbJoursMois,
    required this.jour,
  });

  factory EvolutionVenteParJour.fromMap(Map<String, dynamic> element) {
    if (element.isEmpty) {
      throw ArgumentError("La map ne peut pas être vide ou nulle.");
    }
    int totalVentes =
        int.tryParse(element["total_ventes"]?.toString() ?? "0") ?? 0;
    int nbJoursMois =
        int.tryParse(element["nombre_jours_dans_mois"]?.toString() ?? "0") ?? 0;
    String jour = element["jour"] ?? "";
    int numeroDuJour = extraireNumeroDuJour(jour);

    return EvolutionVenteParJour(
      totalVentes: totalVentes,
      jour: jour,
      nbJoursMois: nbJoursMois,
      numeroDuJour: numeroDuJour,
    );
  }
}
