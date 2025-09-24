import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/produit.dart';
import '../../../../../utils/my_style.dart';

// ignore: must_be_immutable
class IndexProductItemLargeScreen extends StatelessWidget {
  final Produit produit;
  Function() onClick;
  IndexProductItemLargeScreen(
      {super.key, required this.produit, required this.onClick});

  @override
  Widget build(BuildContext context) {
    String basePah = "https://apistock.wiseandwinner.com/Images/Produits";
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: onClick,
        child: Container(
          height: MediaQuery.of(context).size.height * 0.35,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: MyStyle.antiflashWhite,
          ),
          child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    flex: 2,
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.4,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        image: DecorationImage(
                            image: produit.image == "Image"
                                ? const AssetImage(
                                    "assets/images/produits/ordinateur.jpg",
                                  )
                                : NetworkImage(
                                    "$basePah/${produit.image}",
                                  ) as ImageProvider,
                            fit: BoxFit.fill),
                      ),
                    ),
                  ),
                  Flexible(
                      flex: 3,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                child: Container(
                                  width: MediaQuery.of(context).size.width / 3,
                                  height:
                                      MediaQuery.of(context).size.height * 0.09,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: Colors.white),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: Center(
                                      child: FittedBox(
                                        child: Text(
                                          produit.designation,
                                          style: TextStyle(
                                            color: MyStyle.night,
                                            fontSize: 22,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: MediaQuery.of(context).size.width / 5,
                                  height:
                                      MediaQuery.of(context).size.height * 0.07,
                                  decoration: BoxDecoration(
                                      color: MyStyle.night,
                                      borderRadius: BorderRadius.circular(20)),
                                  child: Center(
                                    child: FittedBox(
                                      child: Text(
                                        "${produit.prix.toString()}  ${produit.devise}",
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width / 5,
                                  height:
                                      MediaQuery.of(context).size.height * 0.07,
                                  decoration: BoxDecoration(
                                      color: MyStyle.cambridgeBlue,
                                      borderRadius: BorderRadius.circular(20)),
                                  child: Center(
                                    child: FittedBox(
                                      child: Text(
                                        "${produit.quantite} unité",
                                        style: TextStyle(
                                          color: MyStyle.night,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ))
                ],
              )),
        ),
      ),
    );
  }
}
