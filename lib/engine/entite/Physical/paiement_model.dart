import '../../../utils/global_functions.dart';

class PaiementModel {
  final int id, factureId;
  final double montantPayer, restePayer;
  final String type, date;
  final Map<String, String>? details;

  PaiementModel({
    required this.id,
    required this.factureId,
    required this.montantPayer,
    required this.restePayer,
    required this.type,
    required this.date,
    required this.details,
  });

  // Factory pour créer une instance de PaiementModel
  factory PaiementModel.fromJson(Map<String, dynamic> json) {
    int id = int.tryParse(json["id"] ?? "0") ?? 0;
    int factureId = int.tryParse(json["facture_id"] ?? "0") ?? 0;
    double montantPayer =
        double.tryParse(json["montant_payer"] ?? "0.0") ?? 0.0;
    double restePayer = double.tryParse(json["reste_payer"] ?? "0.0") ?? 0.0;
    String type = json["type"] ?? "";
    String date = json["date"] ?? "";

    date = formatDate(date);
    Map<String, String>? details = parseDetails(json["details"]);

    return PaiementModel(
      id: id,
      factureId: factureId,
      montantPayer: montantPayer,
      restePayer: restePayer,
      type: type,
      date: date,
      details: details,
    );
  }
}
