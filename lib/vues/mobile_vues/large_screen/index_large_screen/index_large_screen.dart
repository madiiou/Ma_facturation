import 'package:flutter/material.dart';
import 'package:winnastock/providers/data_provider.dart';
import 'package:winnastock/vues/mobile_vues/large_screen/index_large_screen/widgets/all_product_large_screen.dart';
import '../../../../engine/entite/Physical/produit.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../medium_screen/create_product/create_product.dart';
import '../../medium_screen/details_produit/details_produit.dart';

import '../../../../utils/my_style.dart';
import '../../medium_screen/index/widgets/produit_item.dart';


class IndexLargeScreen extends StatefulWidget {
  final DataProvider dataProvider;
  final List<Produit> filteredeProduits;
  final TextEditingController searcController;
  final Function(String) filterProduits;
  final Function() refreshIndex;
  final User user;

  const IndexLargeScreen({
    Key? key,
    required this.dataProvider,
    required this.filterProduits,
    required this.searcController,
    required this.filteredeProduits,
    required this.refreshIndex,
    required this.user,
  }) : super(key: key);

  @override
  State<IndexLargeScreen> createState() => _IndexLargeScreenState();
}

class _IndexLargeScreenState extends State<IndexLargeScreen> {
  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

  onClick(Produit produit) {
    Navigator.pushNamed(
            context, DetailsProduit.routeName, arguments: {"produit": produit})
        .then((value) => () {
              setState(() {});
            });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.82,
          child: widget.dataProvider.produits.isEmpty
              ? Center(
                  child: Text(
                    "Aucun Produit pour le moment",
                    style: MyStyle.isEmptyList,
                  ),
                )
              : Column(
                  children: [
                    widget.dataProvider.produits.isNotEmpty
                        ? Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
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
                                widget.filterProduits(text);
                              },
                              controller: widget.searcController,
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(
                                    width: 1,
                                    color: MyStyle.cambridgeBlue,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: const BorderSide(width: 1),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: const BorderSide(
                                    width: 1,
                                    color: Colors.red,
                                  ),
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
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children:
                            widget.dataProvider.categories.map((categorie) {
                          return InkWell(
                            onTap: () {},
                            child: Container(
                              height: MediaQuery.of(context).size.height * 0.07,
                              width: MediaQuery.of(context).size.width * 0.3,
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
                    Align(
                      alignment: Alignment.topRight,
                      child: IconButton(
                        onPressed: () {
                          Navigator.pushNamed(
                              context, AllProductLargeScreen.routeName);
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
                        itemCount: widget.filteredeProduits.length,
                        itemBuilder: (_, i) {
                          Produit produit = widget.filteredeProduits[i];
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
        widget.user.type_user_id == 3
            ? Positioned(
                bottom: 20,
                right: 20,
                child: FloatingActionButton(
                  onPressed: () {
                    Navigator.pushNamed(context, CreateProduct.routeName)
                        .then((value) => widget.refreshIndex());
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
    /*f*/
  }
}
