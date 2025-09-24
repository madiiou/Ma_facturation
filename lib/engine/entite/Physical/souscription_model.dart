import 'package:winnastock/utils/global_functions.dart';

class SouscriptionModel {
  final int id, montant;
  final String nom;
  final int? nbFactureJour, nbEvenementMois, nbStockMax, nbEmployeMax;
  final List<String> offres;

  // Champs ajoutés dans le constructeur withDateAndStatus
  String? dateDebut, dateFin;
  int? status;

  SouscriptionModel({
    required this.id,
    required this.montant,
    required this.nom,
    required this.offres,
    this.nbFactureJour,
    this.nbEvenementMois,
    this.nbStockMax,
    this.nbEmployeMax,
  });

  // Constructeur withDateAndStatus
  SouscriptionModel.withDateAndStatus({
    required this.id,
    required this.montant,
    required this.nom,
    required this.offres,
    this.nbFactureJour,
    this.nbEvenementMois,
    this.nbStockMax,
    this.nbEmployeMax,
    required this.dateDebut,
    required this.dateFin,
    required this.status,
  });

  factory SouscriptionModel.fromJson(Map<String, dynamic> json) {
    // la fonction qui determine la descriptiion
    String description(int? value, String unit) {
      if (value == null || value == 0 || value > 1000000000) {
        return "$unit illimité";
      } else {
        return "$value $unit par jour";
      }
    }

    return SouscriptionModel(
      id: int.tryParse(json["id"] ?? "0") ?? 0,
      montant: int.tryParse(json["montant"] ?? "0") ?? 0,
      nom: json["nom"] ?? "",
      nbFactureJour: int.tryParse(json["nb_factures_jour"] ?? "0"),
      nbEvenementMois: int.tryParse(json["nb_evenements_mois"] ?? "0"),
      nbStockMax: int.tryParse(json["nb_stock_max"] ?? "0"),
      nbEmployeMax: int.tryParse(json["nb_employes_max"] ?? "0"),
      offres: [
        description(int.tryParse(json["nb_factures_jour"] ?? "0"), "Factures"),
        description(
            int.tryParse(json["nb_evenements_mois"] ?? "0"), "Événements"),
        description(int.tryParse(json["nb_stock_max"] ?? "0"), "Stock"),
        description(int.tryParse(json["nb_employes_max"] ?? "0"), "Employés"),
      ],
    );
  }

  factory SouscriptionModel.withDateAndStatusFromJson(
      Map<String, dynamic> json) {
    String description(int? value, String unit) {
      if (value == null || value == 0 || value > 1000000000) {
        return "$unit illimité";
      } else {
        return "$value $unit par jour";
      }
    }

    return SouscriptionModel.withDateAndStatus(
      id: int.tryParse(json["id"] ?? "0") ?? 0,
      montant: int.tryParse(json["montant"] ?? "0") ?? 0,
      nom: json["nom"] ?? "",
      nbFactureJour: int.tryParse(json["nb_factures_jour"] ?? "0"),
      nbEvenementMois: int.tryParse(json["nb_evenements_mois"] ?? "0"),
      nbStockMax: int.tryParse(json["nb_stock_max"] ?? "0"),
      nbEmployeMax: int.tryParse(json["nb_employes_max"] ?? "0"),
      dateDebut: formatDateLessHourAndMinute(json["date_debut"] ?? ""),
      dateFin: formatDateLessHourAndMinute(json["date_fin"] ?? ""),
      status: int.tryParse(json["status"] ?? "0"),
      offres: [
        description(int.tryParse(json["nb_factures_jour"] ?? "0"), "Factures"),
        description(
            int.tryParse(json["nb_evenements_mois"] ?? "0"), "Événements"),
        description(int.tryParse(json["nb_stock_max"] ?? "0"), "Stock"),
        description(int.tryParse(json["nb_employes_max"] ?? "0"), "Employés"),
      ],
    );
  }
}
