import 'package:flutter/material.dart';
import 'package:winnastock/engine/interface/Observateur.dart';

import '../../../../engine/entite/Physical/produit.dart';
import '../../../../engine/entite/Physical/qunatite_livree_model.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../model/Model.dart';
import '../../../../utils/my_style.dart';
import '../edit_produit/edit_produit.dart';
import '../historique_stock/historique_stock.dart';
import 'widgets/detail_produit_item.dart';

class DetailsProduit extends StatefulWidget {
  const DetailsProduit({super.key});

  static String routeName = "/details_produit";

  @override
  State<DetailsProduit> createState() => _DetailsProduitState();
}

class _DetailsProduitState extends State<DetailsProduit>
    implements Observateur {
  Produit? produit;
  User? user = User.fromNullVallue();
  QunatiteLivreeModel qunatiteLivreeModel = QunatiteLivreeModel(
    quantiteCarton: -1,
    quantiteUnite: -1,
    typeStockage: "Pièce",
    isNotEmpty: false,
  );
  QunatiteLivreeModel qunatiteNonLivreeModel = QunatiteLivreeModel(
    quantiteCarton: -1,
    quantiteUnite: -1,
    typeStockage: "Pièce",
    isNotEmpty: false,
  );
  late Model _model;
  bool isCharging = true;
  bool isSecondCharging = true;
  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    produit = args["produit"];
  }

  _afterInit() async {
    user = await User.loadFromPrefs();
    _model = Model();
    _model.addObservateur(this);
    _model.selectQuantiteLivreeParProduit(this, produit!.id.toString());
    _model.selectQuantiteNonLivreeParProduit(this, produit!.id.toString());
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: isCharging && isSecondCharging
          ? Center(
              child: CircularProgressIndicator(
                color: MyStyle.night,
              ),
            )
          : Padding(
              padding: EdgeInsets.symmetric(
                  horizontal:
                      MediaQuery.of(context).size.height >= 1000 ? 180 : 15,
                  vertical: 10),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 30,
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        size: 36,
                      ),
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        height: MediaQuery.of(context).size.height * 0.5,
                        width: MediaQuery.of(context).size.width * 0.7,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  Colors.black.withAlpha((0.3 * 255).toInt()),
                              spreadRadius: 2,
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: produit!.image == "Image"
                                ? const AssetImage(
                                    "assets/images/produits/ordinateur.jpg",
                                  ) as ImageProvider
                                : NetworkImage("$basePah/${produit!.image}"),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      margin: const EdgeInsets.only(left: 50),
                      child: Text(
                        produit!.designation,
                        style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: MyStyle.cambridgeBlue),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Container(
                      margin: const EdgeInsets.only(left: 50),
                      child: const Text(
                        "Description",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      margin: const EdgeInsets.only(left: 50),
                      width: MediaQuery.of(context).size.width * 0.7,
                      child: Text(
                        produit!.description,
                        style: TextStyle(color: MyStyle.onyx),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    if (qunatiteLivreeModel.isNotEmpty) ...{
                      DetailProduitItem(
                        title: "Quantitées dejà livrées",
                        qunatiteLivreeModel: qunatiteLivreeModel,
                      ),
                    },
                    if (qunatiteNonLivreeModel.isNotEmpty) ...{
                      DetailProduitItem(
                        title: "Quantitées en cours de livraison",
                        qunatiteLivreeModel: qunatiteNonLivreeModel,
                      ),
                    },
                    const SizedBox(
                      height: 50,
                    ),
                    user!.type_user_id == 3
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.pushNamed(
                                      context, HistoriqueStock.routeName,
                                      arguments: {
                                        "produit": produit,
                                      });
                                },
                                child: Container(
                                  height: 55,
                                  width: 140,
                                  margin: const EdgeInsets.only(right: 30),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    color: MyStyle.night,
                                  ),
                                  child: const Center(
                                    child: Text(
                                      "Historique",
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 20),
                                    ),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.pushNamed(
                                      context, EditProduit.routeName,
                                      arguments: {
                                        "produit": produit,
                                      });
                                },
                                child: Container(
                                  height: 55,
                                  width: 140,
                                  margin: const EdgeInsets.only(right: 30),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    color: MyStyle.cambridgeBlue,
                                  ),
                                  child: const Center(
                                    child: Text(
                                      "Editer",
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 20),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : const SizedBox.shrink(),
                  ],
                ),
              ),
            ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECT_QUANTITE_LIVREE_PAR_PRODUIT":
        if (responseData.isEmpty) {
          qunatiteNonLivreeModel = QunatiteLivreeModel(
            quantiteCarton: -1,
            quantiteUnite: -1,
            typeStockage: "Pièce",
            isNotEmpty: false,
          );
        } else {
          for (var element in responseData) {
            QunatiteLivreeModel qlv = QunatiteLivreeModel.fromMap(element);
            qunatiteLivreeModel = qlv;
          }
        }

        setState(() {
          isCharging = false;
        });
        break;

      case "tag_SELECT_QUANTITE_NON_LIVREE_PAR_PRODUIT":
   

        if (responseData.isEmpty) {
          qunatiteNonLivreeModel = QunatiteLivreeModel(
            quantiteCarton: -1,
            quantiteUnite: -1,
            typeStockage: "Pièce",
            isNotEmpty: false,
          );
        } else {
          for (var element in responseData) {
            QunatiteLivreeModel qlv = QunatiteLivreeModel.fromMap(element);
            qunatiteNonLivreeModel = qlv;
          }
        }

        setState(() {
          isSecondCharging = false;
        });
        break;
      default:
        // Case non gérée
        break;
    }
  }
}
