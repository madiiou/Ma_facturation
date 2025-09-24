class Client {
  late final int id, entreprise_client_id,montantDu;
  late final String prenom, nom, telephone, addresse;

  Client({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.telephone,
    required this.addresse,
  });

   Client.fromNulleValues({
     this.id=0,
     this.nom="",
     this.prenom="",
     this.telephone="",
     this.addresse=""
  });
  

  Client.fromCreateProduct({
    required this.nom,
    required this.prenom,
    required this.telephone,
    required this.addresse,
  });

  Client.forEntreprise({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.telephone,
    required this.addresse,
    required this.entreprise_client_id,
    required this.montantDu,
  });
}
