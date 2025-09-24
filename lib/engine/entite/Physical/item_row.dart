class ItemRow {
  late String designation, methode;
  late int quantite;
  late double totale, prix;
  late int quantityRestante;
  late int mf_id;
  late int produit_id;
  int coefficient = 0;
  int mtp_id = 0;
  int id = 0;
  bool inStock = true;
  late String devise;
  bool isForModification =
      false; // Nouvelle variable pour déterminer si l'élément est pour modification

  ItemRow({
    required this.designation,
    required this.methode,
    required this.prix,
    this.quantite = 1,
    required this.mtp_id,
    required this.mf_id,
    required this.produit_id,
  }) : totale = prix * quantite;

  ItemRow.forUpdateBugs({
    required this.designation,
    required this.methode,
    required this.prix,
    this.quantite = 1,
    required this.mtp_id,
    required this.mf_id,
    required this.produit_id,
    required this.quantityRestante,
  }) : totale = prix * quantite;

  ItemRow.fromFactureList({
    required this.devise,
    required this.designation,
    required this.methode,
    required this.prix,
    required this.quantite,
    required this.totale,
    required this.id,
    this.coefficient = 0,
    this.produit_id = 0,
    this.isForModification = false,
    this.mtp_id = 0,
  });

  ItemRow.fromFactureListForProductNotInStock(
      {required this.designation,
      required this.methode,
      required this.prix,
      required this.quantite,
      required this.totale,
      required this.id,
      this.isForModification = false,
      required this.devise,
      sdf})
      : inStock = false;

  ItemRow.fromConfirmInvoice({
    required this.designation,
    required this.methode,
    required this.prix,
    required this.quantite,
    required this.totale,
    required this.mtp_id,
    this.produit_id = 0,
    this.inStock = true,
    this.id = 0,
    this.isForModification =
        false, // Par défaut, l'élément n'est pas pour modification
  });
}
