import 'package:flutter/material.dart';

import '../../../../utils/my_style.dart';
import '../create_entreprise/create_entreprise.dart';

class AppelAction extends StatelessWidget {
  static const String routeName = "appel_action";
  const AppelAction({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: MediaQuery.of(context).size.height >= 1000
            ? const EdgeInsets.symmetric(horizontal: 150, vertical: 20)
            : const EdgeInsets.all(20),
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(
                  height: 40,
                ),
                Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    color: MyStyle.night,
                  ),
                ),
                Container(
                  height: MediaQuery.of(context).size.height >= 1 ? 200 : 100,
                  width: MediaQuery.of(context).size.height >= 1000 ? 200 : 100,
                  decoration: BoxDecoration(
                    color: MyStyle.cambridgeBlue,
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      image: AssetImage("assets/images/logo.png"),
                    ),
                  ),
                ),
                Text(
                  "Pourquoi lancer mon entreprise ??",
                  style: TextStyle(
                    color: MyStyle.night,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                      color: MyStyle.antiflashWhite,
                      borderRadius: BorderRadius.circular(10)),
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        child: Text(
                          "Prenez le contrôle en dirigeant une équipe qui partage votre vision et vos valeurs. ",
                          style: TextStyle(
                            color: MyStyle.onyx,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        child: Text(
                          "Émettez des factures en toute simplicité et suivez vos finances en temps réel pour une gestion optimale. ",
                          style: TextStyle(color: MyStyle.onyx),
                          textAlign: TextAlign.justify,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        child: Text(
                          "Accédez à des informations détaillées sur vos clients, vous permettant d'offrir un service personnalisé et efficace.",
                          style: TextStyle(color: MyStyle.onyx),
                          textAlign: TextAlign.justify,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(bottom: 35),
                        child: Text(
                          "Recrutez les talents qui contribueront à la croissance de votre entreprise et à la réalisation de vos objectifs.",
                          style: TextStyle(color: MyStyle.onyx),
                          textAlign: TextAlign.justify,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: Text(
                    "Ne manquez pas l'opportunité de créer et de développer votre propre entreprise dès maintenant !.",
                    style: TextStyle(
                        color: MyStyle.night, fontWeight: FontWeight.w500),
                    textAlign: TextAlign.justify,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, CreateEntreprise.routeName);
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: MyStyle.cambridgeBlue),
                    child: const Text(
                      "Lancer mon entreprise",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
