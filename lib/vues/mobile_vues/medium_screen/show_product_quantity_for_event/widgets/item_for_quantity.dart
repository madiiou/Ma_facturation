import 'package:flutter/material.dart';


import '../../../../../engine/entite/Physical/produit.dart';
import '../../../../../utils/my_style.dart';

class ItemForQuantity extends StatelessWidget {
  final Produit produit;
  const ItemForQuantity({super.key, required this.produit});

  final String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.17,
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.only(
        bottom: 15,
      ),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: MyStyle.antiflashWhite),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
        child: Row(
          children: [
            Flexible(
              flex: 2,
              child: Container(
                height: MediaQuery.of(context).size.height * 0.17,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: produit.image == "Image"
                        ? const AssetImage("assets/images/produits/ordinateur.jpg")
                        :  NetworkImage("$basePah/${produit.image}") as ImageProvider,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Flexible(
                flex: 5,
                child: Container(
                  margin: const EdgeInsets.only(left: 10),
                  padding: const EdgeInsets.only(top: 8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        produit.designation,
                        style: TextStyle(
                            color: MyStyle.night,
                            fontWeight: FontWeight.w800,
                            fontSize: 17),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          //unité
                          Column(
                            children: [
                              Container(
                                height: 25,
                                width: 60,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: Colors.white,
                                ),
                                child: Center(
                                  child: Text(
                                    produit.totalUnite.toString(),
                                    style: TextStyle(
                                      color: MyStyle.cambridgeBlue,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                "Pièce",
                                style: TextStyle(
                                  color: MyStyle.night,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),

                          //douzaine
                          Column(
                            children: [
                              Container(
                                height: 25,
                                width: 60,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: Colors.white,
                                ),
                                child: Center(
                                  child: Text(
                                    produit.totalDouzaine.toString(),
                                    style: TextStyle(
                                      color: MyStyle.cambridgeBlue,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                "Douzaine",
                                style: TextStyle(
                                  color: MyStyle.night,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          //carton
                          Column(
                            children: [
                              Container(
                                height: 25,
                                width: 60,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: Colors.white,
                                ),
                                child: Center(
                                  child: Text(
                                    produit.totalCarton.toString(),
                                    style: TextStyle(
                                      color: MyStyle.cambridgeBlue,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                "Carton",
                                style: TextStyle(
                                  color: MyStyle.night,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
