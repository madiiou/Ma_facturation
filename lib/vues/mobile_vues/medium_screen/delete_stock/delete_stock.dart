import 'package:flutter/material.dart';

import '../../../../engine/entite/Physical/stock.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';
import '../../../../utils/searchable_text_field.dart';

class DeleteStock extends StatefulWidget {
  const DeleteStock({super.key});

  static String routeName = "/delete_stock";

  @override
  State<DeleteStock> createState() => _DeleteStockState();
}

class _DeleteStockState extends State<DeleteStock> implements Observateur {
  TextEditingController stockController = TextEditingController();

  late Model _model;
  User? user;
  String? stockId;
  int? deletedStockId;
  List<Stock> stocks = [];
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    stockController.dispose();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);

    user = await User.loadFromPrefs();

    _model.selectionStocs(this, user!.entreprise_id.toString());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    Map<String, dynamic>? arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (arguments != null) {
      deletedStockId = arguments["deletedStockId"];
    }
    _afterInit();
  }

  _deleteOneStock(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      bool confirmed = await showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text("Confirmation"),
            content: const Text("Voulez-vous vraiment supprimer ce stock ?"),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(false);
                },
                child: const Text("Annuler"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(true);
                },
                child: const Text("Supprimer"),
              ),
            ],
          );
        },
      );

      if (confirmed == true) {
        bool result = await _model.deleteStock(
          this,
          deletedStockId.toString(),
          stockId.toString(),
        );

        bool historiqueStockResponse = await _model.addHistoriqueStock(
          obs: this,
          realisateurId: user!.id.toString(),
          quantite: "",
          nouvelleQuantite: "",
          prix: "",
          stock: deletedStockId.toString(),
          stockMigration: stockId.toString(),
          numeroAction: "3",
          produitId: "",
        );

        if (result && historiqueStockResponse) {
          showScaffoldMessage(
            // ignore: use_build_context_synchronously
            context,
            "Suppression effectuée",
            const Icon(
              Icons.check,
              color: Colors.white,
            ),
            MyStyle.cambridgeBlue,
          );
          Navigator.pop(context, true);
        } else {
          showScaffoldMessage(
            // ignore: use_build_context_synchronously
            context,
            "Erreur",
            const Icon(
              Icons.close,
              color: Colors.white,
            ),
            Colors.redAccent,
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyStyle.antiflashWhite,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height >= 1000 ? 150 : 30,
              vertical: 15),
          child: Stack(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height,
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 40,
                      ),
                      Align(
                        alignment: Alignment.topLeft,
                        child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(
                            Icons.arrow_back,
                            size: 36,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: Container(
                          height: 130,
                          width: 130,
                          decoration: BoxDecoration(
                            border: Border.all(width: 3, color: Colors.white),
                            boxShadow: [
                              BoxShadow(
                                spreadRadius: 2,
                                blurRadius: 10,
                                color: Colors.black.withOpacity(0.1),
                              )
                            ],
                            color: MyStyle.cambridgeBlue,
                            shape: BoxShape.circle,
                            image: const DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage("assets/images/logo.png"),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 35,
                      ),
                      FittedBox(
                        child: Text(
                          "Selectionner le stock de migration des produits",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: MyStyle.night,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: CustomSearchableDropDownField(
                          items: stocks
                              .where((stock) => stock.id != deletedStockId)
                              .map((stock) => stock.nom)
                              .toList(),
                          title: "Stock",
                          hintText: "Selectionner le stock",
                          dropdownSearchFieldController: stockController,
                          onSuggestionSelected: (value) {
                            Stock suggestion = stocks
                                .firstWhere((stock) => stock.nom == value);

                            stockId = suggestion.id.toString();
                            stockController.text = suggestion.nom;
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 70,
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal:
                                  MediaQuery.of(context).size.height >= 1000
                                      ? 100
                                      : 40),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: MyStyle.cambridgeBlue,
                              shape: ContinuousRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            onPressed: () {
                              _deleteOneStock(context);
                            },
                            child: const Text(
                              "Confirmer",
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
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
      case "tag_SELECTION_STOCKS_API":
        setState(() {
          for (var element in responseData) {
            int id = int.tryParse(element["id"] ?? "0") ?? 0;
            int entrepriseId =
                int.tryParse(element["entreprise_id"] ?? "0") ?? 0;
            String nom = element["nom"] ?? "";

            Stock stock = Stock(id: id, nom: nom, entreprise_id: entrepriseId);
            stocks.add(stock);
          }
        });

        break;
      default:
        // Case non gérée
        break;
    }
  }
}
