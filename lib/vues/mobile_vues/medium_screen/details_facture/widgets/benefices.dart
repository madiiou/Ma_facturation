import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/historisation.dart';
import '../../../../../engine/entite/Physical/item_row.dart';
import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../engine/interface/Observateur.dart';
import '../../../../../model/Model.dart';

import '../../../../../utils/my_style.dart';

class Benefices extends StatefulWidget {
  static String routeName = "/benefices";

  const Benefices({super.key});

  @override
  _BeneficesState createState() => _BeneficesState();
}

class _BeneficesState extends State<Benefices> implements Observateur {
  int? commandeID;
  String? factureNumero;
  String? fromEntreprise;
  String? entrepriseNom;
  String? entrepriseLogo;

  int? factureId;
  Historisation historisation = Historisation.fromNothing();

  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";
  late Model _model;
  User? user = User.fromNullVallue();

  List<ItemRow> items = [];

  double calculateTotale() {
    double result = 0;
    for (var item in items) {
      result += item.totale;
    }
    setState(() {});
    return result;
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    commandeID = args['commandeID'];
    factureNumero = args['factureNumero'];
    factureId = args['factureId'];
    fromEntreprise = args['fromEntreprise'];
    entrepriseNom = args['entrepriseNom'];
    entrepriseLogo = args['entreprise_logo'];

    _model = Model();
    _model.addObservateur(this);
    _model.selectionFactureBenefices(this, commandeID.toString());
    _afterInit();
  }

  _afterInit() async {
    user = await User.loadFromPrefs();
    setState(() {});
  }

  String formatDate(String inputDate) {
    DateTime date = DateTime.parse(inputDate);

    List<String> monthsInFrench = [
      "janvier",
      "février",
      "mars",
      "avril",
      "mai",
      "juin",
      "juillet",
      "août",
      "septembre",
      "octobre",
      "novembre",
      "décembre"
    ];

    String formattedDate =
        "${date.day} ${monthsInFrench[date.month - 1]} ${date.year}";

    return formattedDate;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding:
            const EdgeInsets.only(top: 45, bottom: 10, left: 20, right: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    margin: const EdgeInsets.only(left: 10),
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Icons.arrow_back,
                        size: 35,
                      ),
                    ),
                  ),
                  const Text(
                    "Bénéfices",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(),
                ],
              ),
              const SizedBox(
                height: 35,
              ),
              Row(
                children: [
                  Text(
                    "Facture N°",
                    style: TextStyle(
                      color: MyStyle.night,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    factureNumero.toString(),
                    style: TextStyle(
                      color: MyStyle.cambridgeBlue,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: MyStyle.antiflashWhite,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(1),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image(
                          image: entrepriseLogo == "Image"
                              ? const AssetImage(
                                      "assets/images/produits/ordinateur.jpg")
                                  as ImageProvider
                              : NetworkImage("$basePah/$entrepriseLogo"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    entrepriseNom!,
                    style: TextStyle(
                      color: MyStyle.night,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 40,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    flex: 2,
                    child: SizedBox(
                      child: Text(
                        "Désignation",
                        style: MyStyle.myDetailsFactureContentTitle,
                      ),
                    ),
                  ),
                  Flexible(
                    flex: 2,
                    child: SizedBox(
                      child: Text(
                        "Unité de distribution",
                        style: MyStyle.myDetailsFactureContentTitle,
                      ),
                    ),
                  ),
                  Flexible(
                    flex: 1,
                    child: SizedBox(
                      child: Text(
                        "Prix Unitaire",
                        style: MyStyle.myDetailsFactureContentTitle,
                      ),
                    ),
                  ),
                  Flexible(
                    flex: 1,
                    child: SizedBox(
                      child: Text(
                        "Qte",
                        style: MyStyle.myDetailsFactureContentTitle,
                      ),
                    ),
                  ),
                  Flexible(
                    flex: 2,
                    child: SizedBox(
                      child: Text(
                        "Bénéfice",
                        style: MyStyle.myDetailsFactureContentTitle,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 5,
              ),
              Divider(
                color: MyStyle.night,
                height: 5,
              ),
              const SizedBox(
                height: 10,
              ),
              for (int index = 0; index < items.length; index++)
                Container(
                  height: 45,
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child:
                              FittedBox(child: Text(items[index].designation)),
                        ),
                        Flexible(
                          child: Text(items[index].methode),
                        ),
                        Flexible(
                            child: FittedBox(
                                child: Text(items[index].prix.toString()))),
                        Flexible(
                            child: FittedBox(
                                child: Text(items[index].quantite.toString()))),
                        Flexible(
                          child: FittedBox(
                              child: Text(items[index].totale.toString())),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(
                height: 25,
              ),
              Divider(
                height: 5,
                color: MyStyle.night,
              ),
              const SizedBox(
                height: 50,
              ),
              Row(
                children: [
                  Text(
                    "Total des bénéfices",
                    style: MyStyle.myDetailsFactureBottomContent,
                  ),
                  const Spacer(),
                  Text(
                    calculateTotale().toString(),
                    style: MyStyle.myDetailsFactureBottomContent,
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_FACTURE_BENEFICE_API":
        setState(() {});
        for (var element in responseData) {
          String designation = element["designation_produit"] ?? "";
          String methode = element["methode_fourniture"] ?? "";
          double prix = double.tryParse(element["prix"] ?? "0.0") ?? 0.0;

          int quantite = int.tryParse(element["quantite"] ?? "0") ?? 0;
          int id = int.tryParse(element["id"] ?? "0") ?? 0;
          double benefice =
              double.tryParse(element["benefice"] ?? "0.0") ?? 0.0;

          String devise = element["produit_devise"] ?? "";

          ItemRow item = ItemRow.fromFactureList(
            designation: designation,
            methode: methode,
            prix: prix,
            quantite: quantite,
            totale: benefice,
            id: id,
            devise: devise,
          );
          items.add(item);
        }

        break;

      default:
        // Case non gérée
        break;
    }
  }
}
