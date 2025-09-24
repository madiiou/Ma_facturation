import 'package:flutter/material.dart';
import 'package:flutter_adaptive_layout/flutter_adaptive_layout.dart';
import 'package:provider/provider.dart';
import 'package:winnastock/vues/mobile_vues/large_screen/index_large_screen/widgets/all_product_large_screen.dart';

import '../../../../../engine/entite/Physical/categorie.dart';
import '../../../../../engine/entite/Physical/produit.dart';
import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../engine/interface/Observateur.dart';
import '../../../../../model/Model.dart';
import '../../../../../providers/data_provider.dart';
import '../../../../../utils/my_style.dart';
import '../../details_produit/details_produit.dart';
import 'produit_item.dart';

class AllProduct extends StatefulWidget {
  const AllProduct({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _AllProductState createState() => _AllProductState();

  static String routeName = "all_product";
}

class _AllProductState extends State<AllProduct> implements Observateur {
  User? user = User.fromNullVallue();
  late Model _model;
  late DataProvider _dataProvider;
  TextEditingController searcController = TextEditingController();

  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

  List<Produit> _filteredeProduits = [];

  void filterProduits(String searchText) {
    setState(() {
      _filteredeProduits = _dataProvider.produits
          .where((produit) => produit.designation
              .toLowerCase()
              .contains(searchText.toLowerCase()))
          .toList();
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    searcController.dispose();
  }

  @override
  void initState() {
    _afterInit();
    super.initState();
  }

  _afterInit() async {
    _dataProvider = Provider.of<DataProvider>(context, listen: false);
    _model = Model();
    user = await User.loadFromPrefs();
    _model.addObservateur(this);
    _refreshIndex();
  }

  _refreshIndex() {
    _model.selectAllProduct(this, user!.entreprise_id.toString());
    _model.selectionCategorieEntreprise(this, user!.entreprise_id.toString());
  }

  Future onRefresh() async {
    _refreshIndex();
    setState(() {});
  }

  onClick(Produit produit) {
    Navigator.pushNamed(
            context, DetailsProduit.routeName, arguments: {"produit": produit})
        .then((value) => () {
              setState(() {});
            });
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
        smallBuilder: (context, child) => child!,
        mediumBuilder: (context, child) => child!,
        largeBuilder: (context, child) {
          return AllProductLargeScreen();
        },
        child: Scaffold(
          body: RefreshIndicator(
            onRefresh: onRefresh,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
              child: Column(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 35,
                  ),
                  Align(
                      alignment: Alignment.topLeft,
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(
                          Icons.arrow_back,
                          size: 34,
                        ),
                      )),
                  const SizedBox(
                    height: 5,
                  ),
                  _dataProvider.produits.isNotEmpty
                      ? Container(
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
                                borderSide: const BorderSide(
                                    width: 1, color: Colors.red),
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
                        )
                      : const SizedBox.shrink(),
                  Center(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _dataProvider.categories.map((categorie) {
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
                  Expanded(
                    child: ListView.builder(
                      itemCount: _filteredeProduits.length,
                      shrinkWrap: true,
                      itemBuilder: (_, i) {
                        Produit produit = _filteredeProduits[i];
                        return ProduitItem(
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
          ),
        ));
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_ALL_PRODUCT_API":
        List<Produit> produits = [];
        setState(() {
          for (var element in responseData) {
            Produit prod = Produit.fromPrincipaleMap(element);

            produits.add(prod);
          }
          _dataProvider.setProduits(produits);
          _filteredeProduits = _dataProvider.produits;
        });

        break;

      case "tag_SELECTION_CATEGORIE_ENTREPRISE_API":
        List<Categorie> categories = [];
        setState(() {
          for (var element in responseData) {
            int id = int.tryParse(element["id"] ?? "0") ?? 0;
            String nom = element["nom"] ?? "";

            Categorie cat = Categorie(id: id, nom: nom);
            categories.add(cat);
          }
          _dataProvider.setCategories(categories);
        });

        break;
      default:
        // Case non gérée
        break;
    }
  }
}
