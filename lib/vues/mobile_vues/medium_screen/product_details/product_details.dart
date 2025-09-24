import 'package:flutter/material.dart';

import '../../../../utils/my_style.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyStyle.cambridgeBlue,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 45,
          ),
          Container(
            margin: const EdgeInsets.only(left: 10),
            child: InkWell(
              onTap: () {},
              child: Icon(
                Icons.arrow_back,
                size: 40,
                color: MyStyle.night,
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Center(
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.32,
              width: MediaQuery.of(context).size.width * 0.95,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: const Image(
                  image: AssetImage("assets/images/produits/ordinateur.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const Spacer(),
          Align(
            child: Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.55,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                  color: Colors.white),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 25,
                      ),
                      Row(
                        children: [
                          Flexible(
                            child: FittedBox(
                              child: Text(
                                "Nom Produit",
                                style: TextStyle(
                                    color: MyStyle.night,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 25),
                              ),
                            ),
                          ),
                          const Spacer(),
                          Align(
                            child: SizedBox(
                              width: 50,
                              height: 50,
                              child: const CircleAvatar(
                                backgroundImage: AssetImage(
                                    "assets/images/produits/pain.jpg"),
                                backgroundColor: Colors.white,
                              ),
                            ),
                          )
                        ],
                      ),
                      Text(
                        "120.000",
                        style: TextStyle(
                          color: MyStyle.onyx,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Center(
                        child: Text(
                          "Descriptions",
                          style: TextStyle(
                            color: MyStyle.night,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Flexible(
                        child: Align(
                          alignment: Alignment.topCenter,
                          child: Text(
                            "ceci la description du produit tels et nous allons ajouter beaucoup de texte pour voir si ça revient à la ligne ",
                            style: TextStyle(color: MyStyle.onyx),
                          ),
                        ),
                      ),
                      const Spacer(),
                      Align(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              bottom: 10, left: 5, right: 5),
                          child: Container(
                            width: double.infinity,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: MyStyle.night,
                            ),
                            child: Center(
                                child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              child: Row(
                                children: [
                                  Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 2),
                                    child: Container(
                                      decoration: BoxDecoration(
                                          border: Border.all(
                                            color: Colors.white,
                                            width: 1,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(50)),
                                      width: 150,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          IconButton(
                                            onPressed: () {},
                                            iconSize: 30,
                                            icon: const Icon(
                                              Icons.remove,
                                              color: Colors.white,
                                            ),
                                          ),
                                          const Text(
                                            "1",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 20),
                                          ),
                                          IconButton(
                                            onPressed: () {},
                                            iconSize: 30,
                                            icon: const Icon(
                                              Icons.add,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  Align(
                                    child: SizedBox(
                                      width: 150,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                MyStyle.cambridgeBlue),
                                        child: const Text("valider"),
                                        onPressed: () {},
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            )),
                          ),
                        ),
                      ),
                    ]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
