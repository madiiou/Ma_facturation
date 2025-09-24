import 'package:flutter/material.dart';

import '../../../utils/my_style.dart';

class SoonPage extends StatelessWidget {
  const SoonPage({super.key});

  static String routeName = "soon_page";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyStyle.cambridgeBlue,
      body: Column(
        children: [
          Expanded(
            child: Image.asset("assets/images/logo.png"),
          ),
          Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.4,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(50),
                topRight: Radius.circular(50),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                  vertical:
                      MediaQuery.of(context).size.height <= 667 ? 80 : 100,
                  horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Disponible Bientôt",
                    style: TextStyle(
                        color: MyStyle.night,
                        fontWeight: FontWeight.bold,
                        fontSize: 30),
                  ),
                  ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: MyStyle.night,
                      ),
                      child: const Text(
                        "Retour",
                        style: TextStyle(color: Colors.white),
                      )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
