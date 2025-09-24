import '../../../utils/global_functions.dart';

class Evenement {
  late final int id, entreprise_id;
  late final String date, title, nom, orignalDate, logo_entreprise;
  bool isHide = false;

  Evenement({
    required this.id,
    required this.entreprise_id,
    required this.date,
    required this.title,
    required this.nom,
    required this.logo_entreprise,
    this.isHide = false,
  });

  Evenement.withMinimalInformation({
    required this.id,
    required this.title,
    required this.date,
    this.isHide = false,
  });

  Evenement.withOriginalDate({
    required this.id,
    required this.entreprise_id,
    required this.date,
    required this.title,
    required this.nom,
    required this.orignalDate,
    required this.logo_entreprise,
    this.isHide = false,
  });

  // Factory for the default constructor
  factory Evenement.fromMap(Map<String, dynamic> element) {
    String date = element["date"] ?? "";
    date = formatDateLessHourAndMinute(date);
    int isHideInt = int.tryParse(element["is_hide"] ?? "0") ?? 0;
    bool isHide = isHideInt == 1;

    return Evenement(
      id: int.tryParse(element["id"] ?? "0") ?? 0,
      entreprise_id: int.tryParse(element["entreprise_id"] ?? "0") ?? 0,
      date: date,
      title: element["titre"] ?? "",
      nom: element["nom_entreprise"] ?? "",
      logo_entreprise: element["logo_entreprise"] ?? "",
      isHide: isHide,
    );
  }

  // Factory for the minimal information constructor
  factory Evenement.fromMinimalMap(Map<String, dynamic> element) {
    String date = element["date"] ?? "";
    date = formatDateLessHourAndMinute(date);
    int isHideInt = int.tryParse(element["is_hide"] ?? "0") ?? 0;
    bool isHide = isHideInt == 1;
    return Evenement.withMinimalInformation(
      id: int.tryParse(element["id"] ?? "0") ?? 0,
      title: element["titre"] ?? "",
      date: date,
      isHide: isHide,
    );
  }

  // Factory for the original date constructor
  // Factory for the original date constructor
  factory Evenement.fromOriginalDateMap(Map<String, dynamic> element) {
    int id = int.tryParse(element["id"] ?? "0") ?? 0;
    int isHideInt = int.tryParse(element["is_hide"] ?? "0") ?? 0;
    int entrepriseID = int.tryParse(element["entreprise_id"] ?? "0") ?? 0;
    String titre = element["titre"] ?? "";
    String date = element["date"] ?? "";
    String nom = element["nom_entreprise"] ?? "";
    String logoEntreprise = element["logo_entreprise"] ?? "";
    String originalDate = date;
    date = formatDateLessHourAndMinute(date);
    bool isHide = isHideInt == 1;

    return Evenement.withOriginalDate(
      nom: nom,
      id: id,
      entreprise_id: entrepriseID,
      date: date,
      title: titre,
      orignalDate: originalDate,
      logo_entreprise: logoEntreprise,
      isHide: isHide,
    );
  }
}
