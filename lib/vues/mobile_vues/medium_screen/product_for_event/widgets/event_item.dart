import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/produit.dart';
import '../../../../../utils/my_style.dart';

// ignore: must_be_immutable
class EventItem extends StatelessWidget {
  final Produit produit;
  final int index;
  final Function(int) onDelete;

  EventItem({
    required Key key,
    required this.produit,
    required this.index,
    required this.onDelete,
  }) : super(key: key);
  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          child: Stack(
            children: [
              Container(
                height: MediaQuery.of(context).size.height * 0.13,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: MyStyle.antiflashWhite,
                ),
              ),
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 10,
                  ),
                  child: Container(
                    height: MediaQuery.of(context).size.height * 13,
                    width: MediaQuery.of(context).size.width * 0.25,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: produit.image == "Image"
                            ? const AssetImage(
                                    "assets/images/produits/ordinateur.jpg")
                                as ImageProvider
                            : NetworkImage("$basePah/${produit.image}"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: MediaQuery.of(context).size.height >= 1000 ? 245 : 120,
                top: 20,
                child: Text(
                  produit.designation,
                  style: TextStyle(
                    color: MyStyle.night,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              Positioned(
                left: MediaQuery.of(context).size.height >= 1000 ? 245 : 120,
                bottom: 20,
                child: Text(
                  "${produit.prix} ${produit.devise}",
                  style: TextStyle(
                    color: MyStyle.onyx,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              Positioned(
                right: 10,
                bottom: 20,
                child: Container(
                  height: 30,
                  width: 100,
                  decoration: BoxDecoration(
                    color: MyStyle.cambridgeBlue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      produit.quantite.toString(),
                      style: TextStyle(
                        color: MyStyle.onyx,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: InkWell(
                  onTap: () {
                    onDelete(index);
                  },
                  child: const Icon(
                    Icons.delete,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 10,
        ),
      ],
    );
  }
}
