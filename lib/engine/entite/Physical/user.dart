import 'package:shared_preferences/shared_preferences.dart';

class User {
  late final int id, type_user_id, entreprise_id;
  late final String nom,
      prenom,
      telephone,
      addresse,
      password,
      image,
      entrepriseContact,
      entreprise_nom,
      entreprise_logo;

  User({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.telephone,
    required this.addresse,
    required this.image,
    required this.type_user_id,
    required this.password,
    required this.entreprise_id,
    required this.entreprise_nom,
    required this.entreprise_logo,
    required this.entrepriseContact,
  });

  User.fromNullVallue() {
    id = 0;
    entreprise_id = 0;
    type_user_id = 0;
    prenom = "";
    telephone = "";
    addresse = "";
    nom = "";
    password = "";
    image = "";
    entreprise_nom = "";
    entreprise_logo = "";
    entrepriseContact = "";
  }

  User.Employes({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.telephone,
    required this.addresse,
    required this.image,
    required this.type_user_id,
  });

  User.fromFristStepLogin({
    required this.telephone,
    required this.password,
  });

  // Fonction pour stocker les informations de l'utilisateur dans SharedPreferences
  Future<void> saveToPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('user_id', id);
    prefs.setString('user_nom', nom);
    prefs.setString('user_prenom', prenom);
    prefs.setString('user_telephone', telephone);
    prefs.setString('user_addresse', addresse);
    prefs.setString('user_image', image);
    prefs.setString('user_type_user_id', type_user_id.toString());
    prefs.setString('user_password', password);
    prefs.setString('user_entreprise_id', entreprise_id.toString());
    prefs.setString('user_entreprise_nom', entreprise_nom);
    prefs.setString('user_entreprise_logo', entreprise_logo);
    prefs.setString('user_entreprise_contact', entrepriseContact);
  }

  // Fonction pour charger les informations de l'utilisateur depuis SharedPreferences
  static Future<User?> loadFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? userId = prefs.getInt('user_id');

    if (userId != null) {
      return User(
        id: userId,
        nom: prefs.getString('user_nom') ?? '',
        prenom: prefs.getString('user_prenom') ?? '',
        telephone: prefs.getString('user_telephone') ?? '',
        addresse: prefs.getString('user_addresse') ?? '',
        image: prefs.getString('user_image') ?? '',
        type_user_id: int.parse(prefs.getString('user_type_user_id') ?? ''),
        password: prefs.getString('user_password') ?? '',
        entreprise_id: int.parse(prefs.getString('user_entreprise_id') ?? ''),
        entreprise_nom: prefs.getString('user_entreprise_nom') ?? '',
        entreprise_logo: prefs.getString('user_entreprise_logo') ?? '',
        entrepriseContact: prefs.getString('user_entreprise_contact') ?? '',
      );
    }

    return null;
  }

  static User testUser() {
    return User(
        id: 104,
        nom: "Bah",
        prenom: "Mamadou Dian",
        telephone: "626969454",
        addresse: "Sangoyah",
        image: "WW1717690087.jpg",
        type_user_id: 1,
        password: "560179",
        entreprise_id: 33,
        entreprise_nom: "Jaabir Tech",
        entreprise_logo: "WW1717679238.jpg",
        entrepriseContact: "77777777777");
  }

  Future<void> updateUserFromPrefs({
    required String newNom,
    required String newPrenom,
    required String newAdresse,
    required String newImage,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    prefs.setString('user_nom', newNom);
    prefs.setString('user_prenom', newPrenom);
    prefs.setString('user_addresse', newAdresse);
    prefs.setString('user_image', newImage);

    loadFromPrefs();
  }

  static Future<int?> getEnterpriseIdFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? enterpriseIdString = prefs.getString('user_entreprise_id');
    return int.tryParse(enterpriseIdString ?? '');
  }
}
