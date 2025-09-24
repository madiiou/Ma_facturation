import 'package:flutter/material.dart';
import 'package:flutter_adaptive_layout/flutter_adaptive_layout.dart';
import 'package:provider/provider.dart';

import '../../../../engine/entite/Physical/categorie.dart';
import '../../../../engine/entite/Physical/produit.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';

import '../../../../providers/data_provider.dart';

import '../../large_screen/index_large_screen/index_large_screen.dart';

import '../../small_screen/index/index_small_screen.dart';
import '../../../../utils/my_style.dart';
import '../create_product/create_product.dart';
import '../details_produit/details_produit.dart';
import 'widgets/all_product.dart';
import 'widgets/produit_item.dart';

class Index extends StatefulWidget {
  const Index({super.key});

  @override
  _IndexState createState() => _IndexState();
}

class _IndexState extends State<Index> implements Observateur {
  User? user = User.fromNullVallue();
  late Model _model;
  late DataProvider _dataProvider;
  TextEditingController searcController = TextEditingController();

  var basePah = "https://apistock.wiseandwinner.com/Images/Produits";

  List<Produit> _filteredeProduits = [];
  bool isLoading = true;

  void filterProduits(var searchText) {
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
    setState(() {
      isLoading = true;
    });
    _model.selectionProduct(this, user!.entreprise_id.toString());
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
    return isLoading
        ? Center(
            child: CircularProgressIndicator(color: MyStyle.cambridgeBlue),
          )
        : AdaptiveLayout(
            smallBuilder: (context, child) {
              return RefreshIndicator(
                onRefresh: onRefresh,
                child: IndexSmallScrren(
                  dataProvider: _dataProvider,
                  filterProduits: filterProduits,
                  searcController: searcController,
                  filteredeProduits: _filteredeProduits,
                  refreshIndex: _refreshIndex,
                  user: user!,
                ),
              );
            },
            largeBuilder: (context, child) {
              return RefreshIndicator(
                onRefresh: onRefresh,
                child: IndexLargeScreen(
                  dataProvider: _dataProvider,
                  filterProduits: filterProduits,
                  searcController: searcController,
                  filteredeProduits: _filteredeProduits,
                  refreshIndex: _refreshIndex,
                  user: user!,
                ),
              );
            },
            mediumBuilder: (context, child) {
              return Stack(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.8,
                    child: _dataProvider.produits.isEmpty
                        ? Center(
                            child: Text(
                              "Aucun Produit pour le moment",
                              style: MyStyle.isEmptyList,
                            ),
                          )
                        : RefreshIndicator(
                            onRefresh: onRefresh,
                            child: Column(
                              children: [
                                _dataProvider.produits.isNotEmpty
                                    ? Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          color: Colors.white,
                                          boxShadow: [
                                            BoxShadow(
                                              color: MyStyle.night,
                                              spreadRadius: 0,
                                              blurRadius: 5,
                                              offset: const Offset(0, 3),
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
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              borderSide: BorderSide(
                                                width: 1,
                                                color: MyStyle.cambridgeBlue,
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              borderSide:
                                                  const BorderSide(width: 1),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              borderSide: const BorderSide(
                                                width: 1,
                                                color: Colors.red,
                                              ),
                                            ),
                                            labelStyle:
                                                TextStyle(color: MyStyle.night),
                                            focusColor: MyStyle.cambridgeBlue,
                                            hintText: "Désignation",
                                            suffixIcon: Container(
                                              margin: const EdgeInsets.only(
                                                  right: 10),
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
                                      children: _dataProvider.categories
                                          .map((categorie) {
                                        return InkWell(
                                          onTap: () {},
                                          child: Container(
                                            margin: const EdgeInsets.all(8.0),
                                            padding: const EdgeInsets.all(16.0),
                                            decoration: BoxDecoration(
                                              color: MyStyle.cambridgeBlue,
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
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
                                Align(
                                  alignment: Alignment.topRight,
                                  child: IconButton(
                                    onPressed: () {
                                      Navigator.pushNamed(
                                          context, AllProduct.routeName);
                                    },
                                    icon: Icon(
                                      Icons.arrow_forward,
                                      size: 34,
                                      color: MyStyle.night,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: ListView.builder(
                                    itemCount: _filteredeProduits.length,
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
                  user!.type_user_id == 3
                      ? Positioned(
                          bottom: 20,
                          right: 20,
                          child: FloatingActionButton(
                            onPressed: () {
                              Navigator.pushNamed(
                                      context, CreateProduct.routeName)
                                  .then((value) => _refreshIndex());
                            },
                            backgroundColor: MyStyle.night,
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 40,
                            ),
                          ))
                      : const SizedBox.shrink()
                ],
              );
            },
          );
  }

  @override
  void update(var responseData, var tag) {
    switch (tag) {
      case "tag_SELECTION_PRODUCT_API":
        List<Produit> produits = [];
        setState(() {
          for (var element in responseData) {
            Produit prod = Produit.fromPrincipaleMap(element);

            produits.add(prod);
          }
          _dataProvider.setProduits(produits);
          _filteredeProduits = _dataProvider.produits;
          setState(() {
            isLoading = false;
          });
        });

        break;

      case "tag_SELECTION_CATEGORIE_ENTREPRISE_API":
        List<Categorie> categories = [];
        setState(() {
          for (var element in responseData) {
            int id = int.tryParse(element["id"] ?? "0") ?? 0;
            var nom = element["nom"] ?? "";

            Categorie cat = Categorie(id: id, nom: nom);
            categories.add(cat);
          }
          _dataProvider.setCategories(categories);
          setState(() {
            isLoading = false;
          });
        });

        break;
      default:
        // Case non gérée
        break;
    }
  }
}
