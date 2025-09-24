import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../../engine/entite/Physical/produit.dart';
import '../../../../../utils/my_style.dart';

// ignore: must_be_immutable
class WebProduitItem extends StatelessWidget {
  final Produit produit;
  Function() onClick;
  bool isDeletable = false;
  Function()? onDelete;

  WebProduitItem({
    super.key,
    required this.produit,
    required this.onClick,
    this.isDeletable = false,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    String basePah = "https://apistock.wiseandwinner.com/Images/Produits";
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: onClick,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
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
          child: Padding(
            padding: const EdgeInsets.only(
              top: 10,
              left: 15,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isDeletable) ...{
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      onPressed: onDelete,
                      icon: ShaderMask(
                        shaderCallback: (Rect bounds) {
                          return const LinearGradient(
                            colors: [
                              Colors.red,
                              Colors.purple,
                            ],
                            begin: Alignment.bottomLeft,
                            end: Alignment.topRight,
                          ).createShader(bounds);
                        },
                        child: const Icon(
                          FontAwesomeIcons.trash,
                          size: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                },
                Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                          20), // Applique les coins arrondis
                      child: SizedBox(
                        width: MediaQuery.of(context).size.height * 0.25,
                        height: MediaQuery.of(context).size.height * 0.23,
                        child: produit.image == "Image"
                            ? Image.asset(
                                "assets/images/produits/ordinateur.jpg",
                                fit: BoxFit.cover,
                              )
                            : Image.network(
                                "$basePah/${produit.image}",
                                fit: BoxFit.cover,
                              ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text(
                    produit.designation,
                    style: TextStyle(
                      color: MyStyle.night,
                      fontWeight: FontWeight.w800,
                      fontSize: MediaQuery.of(context).size.height * 0.03,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text(
                    produit.qtCarton == 0
                        ? "${(produit.quantite).toInt()} Pièce"
                        : "${(produit.quantite).toInt() ~/ (produit.qtCarton).toInt()} Cartons et ${(produit.quantite).toInt() % (produit.qtCarton).toInt()} Pièces",
                    style: TextStyle(
                      color: MyStyle.night,
                      fontWeight: FontWeight.w800,
                      fontSize: MediaQuery.of(context).size.height * 0.029,
                    ),
                  ),
                ),
                const Spacer(),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.053,
                    decoration: BoxDecoration(
                      color: MyStyle.night,
                      borderRadius: const BorderRadius.only(
                        bottomRight: Radius.circular(20),
                        topLeft: Radius.circular(20),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        "${produit.prix} ${produit.devise}",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: MediaQuery.of(context).size.height * 0.029,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
