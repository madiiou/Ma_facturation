import 'dart:async';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:winnastock/utils/app_message.dart';

import '../../../../engine/entite/Physical/categorie.dart';
import '../../../../engine/entite/Physical/produit.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';

import '../../../../providers/data_provider.dart';
import '../../../../utils/my_style.dart';
import '../../../../utils/second_app_message.dart';
import '../../mobile_vues/medium_screen/create_product/create_product.dart';
import '../../mobile_vues/medium_screen/details_produit/details_produit.dart';

import '../web_index/widgets/web_produit_item.dart';

class WebProduitsInStock extends StatefulWidget {
  static String routeName = "/web_produit_in_stock";

  const WebProduitsInStock({super.key});

  @override
  _WebProduitsInStockState createState() => _WebProduitsInStockState();
}

class _WebProduitsInStockState extends State<WebProduitsInStock>
    implements Observateur {
  User? user = User.fromNullVallue();
  int? stockId;
  late Model _model;
  late DataProvider _dataProvider;
  List<Produit> _filteredeProduits = [];
  bool isAlreadyUsed = false;
  late Completer<void> completer;
  TextEditingController searcController = TextEditingController();

  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (stockId == null) {
      final args =
          ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
      stockId = args['stockID'];

      _afterInit();
    }
  }

  @override
  void initState() {
    super.initState();
  }

  _afterInit() async {
    _model = Model();

    _dataProvider = Provider.of<DataProvider>(context, listen: false);
    user = await User.loadFromPrefs();

    _model.addObservateur(this);
    _refreshProduitInStocks();
  }

  _refreshProduitInStocks() {
    _model.selectionProductStock(this, stockId.toString());
    _model.selectionCategorieStock(this, stockId.toString());
  }

  _deleteOneProduit(BuildContext context, int id) async {
    bool confirmed = await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Confirmation"),
          content: const Text("Voulez-vous vraiment supprimer ce produit ?"),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: Text(
                "Annuler",
                style: TextStyle(
                  color: MyStyle.night,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(true);
              },
              child: const Text(
                "Supprimer",
                style: TextStyle(
                  color: Colors.red,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      completer = Completer<void>();
      await _model.countNumberProductCommanded(
        this,
        id.toString(),
      );

      await completer.future;

      if (isAlreadyUsed) {
        secondShowScaffoldMessage(
          // ignore: use_build_context_synchronously
          context: context,
          message:
              "Vous ne pouvez pas supprimer ce produit car il existe déjà dans une ou plusieurs factures.",
          title: "Suppression impossible",
          icondata: FontAwesomeIcons.check,
          textColor: Colors.white,
          backColor: MyStyle.night,
        );
        return;
      }

      bool result = await _model.deleteproduit(
        this,
        id.toString(),
      );

      bool historiqueStockResponse = await _model.addHistoriqueStock(
        obs: this,
        realisateurId: user!.id.toString(),
        quantite: "",
        nouvelleQuantite: "",
        prix: "",
        stock: "",
        stockMigration: "",
        numeroAction: "5",
        produitId: id.toString(),
      );

      if (result && historiqueStockResponse) {
        showScaffoldMessage(
          // ignore: use_build_context_synchronously
          context,
          "Suppression effectuée",
          const Icon(FontAwesomeIcons.check),
          MyStyle.cambridgeBlue,
        );

        _refreshProduitInStocks();
      } else {
        showScaffoldMessage(
          // ignore: use_build_context_synchronously
          context,
          "Erreur de suppression",
          const Icon(FontAwesomeIcons.xmark),
          Colors.red,
        );
      }
    }
  }

  void filterProduits(String searchText) {
    setState(() {
      _filteredeProduits = _dataProvider.produitInStocks
          .where((produit) => produit.designation
              .toLowerCase()
              .contains(searchText.toLowerCase()))
          .toList();
    });
  }

  onClick(Produit produit) {
    Navigator.pushNamed(
      context,
      DetailsProduit.routeName,
      arguments: {"produit": produit},
    ).then((value) => () {
          setState(() {});
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            size: 36,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, CreateProduct.routeName)
              .then((value) => _refreshProduitInStocks());
        },
        backgroundColor: MyStyle.night,
        child: const Icon(
          Icons.add,
          size: 40,
          color: Colors.white,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
        ),
        child: Column(
          children: [
            _dataProvider.produitInStocks.isEmpty
                ? const SizedBox.shrink()
                : Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: MyStyle.night,
                          spreadRadius: 0,
                          blurRadius:
                              5, // Ajustez cette valeur pour contrôler le flou
                          offset: const Offset(0,
                              3), // Ombre en bas (décalage positif sur l'axe vertical)
                        ),
                      ],
                    ),
                    child: TextFormField(
                      onChanged: (text) {
                        filterProduits(text);
                      },
                      controller: searcController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(
                              width: 1, color: MyStyle.cambridgeBlue),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: const BorderSide(width: 1),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide:
                              const BorderSide(width: 1, color: Colors.red),
                        ),
                        labelStyle: TextStyle(color: MyStyle.night),
                        focusColor: MyStyle.cambridgeBlue,
                        hintText: "Désignation",
                        suffixIcon: Container(
                          margin: const EdgeInsets.only(right: 10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: MyStyle.night,
                          ),
                          child: const Icon(
                            Icons.search,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
            _dataProvider.produitInStocks.isEmpty
                ? const SizedBox.shrink()
                : SizedBox(
                    height: MediaQuery.of(context).size.height * 0.1,
                    width: double.infinity,
                    child: Center(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children:
                              _dataProvider.categorieInStocks.map((categorie) {
                            return InkWell(
                              onTap: () {},
                              child: Container(
                                margin: const EdgeInsets.all(8.0),
                                padding: const EdgeInsets.all(16.0),
                                decoration: BoxDecoration(
                                  color: MyStyle.cambridgeBlue,
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                child: FittedBox(
                                  child: Text(
                                    categorie.nom,
                                    style: TextStyle(
                                      color: MyStyle.night,
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ),
            _dataProvider.produitInStocks.isEmpty
                ? Center(
                    child: Text(
                      "Aucun Produit pour le moment",
                      style: MyStyle.isEmptyList,
                    ),
                  )
                : Expanded(
                    child: GridView.builder(
                      itemCount: _filteredeProduits.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                        childAspectRatio: 0.9,
                        crossAxisCount: 3,
                      ),
                      shrinkWrap: true,
                      itemBuilder: (_, i) {
                        Produit produit = _filteredeProduits[i];
                        return WebProduitItem(
                          isDeletable: true,
                          onDelete: () =>
                              _deleteOneProduit(context, produit.id),
                          produit: produit,
                          onClick: () {
                            onClick(produit);
                          },
                        );
                      },
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_PRODUCT_STOCK_API":
        List<Produit> produits = [];
        setState(() {
          for (var element in responseData) {
            Produit prod = Produit.fromPrincipaleMap(element);
            produits.add(prod);
          }
          _dataProvider.setProduitInStocks(produits);
          _filteredeProduits = _dataProvider.produitInStocks;
        });

        break;

      case "tag_COUNT_NUMBER_PRODUCT_COMMANDED":
        setState(() {
          isAlreadyUsed = responseData.isNotEmpty;
        });

        completer.complete();

        break;

      case "tag_SELECTION_CATEGORIE_STOCK_API":
        List<Categorie> categories = [];
        setState(() {
          for (var element in responseData) {
            int id = int.tryParse(element["id"] ?? "0") ?? 0;
            String nom = element["nom"] ?? "";

            Categorie cat = Categorie(id: id, nom: nom);
            categories.add(cat);
          }
          _dataProvider.setCategorieInStocks(categories);
        });

        break;
      default:
        // Case non gérée
        break;
    }
  }
}
