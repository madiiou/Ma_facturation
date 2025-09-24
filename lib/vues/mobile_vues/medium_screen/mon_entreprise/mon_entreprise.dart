import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../engine/entite/Physical/user.dart';

import '../../../../utils/my_style.dart';
import '../edit_entreprise/edit_entreprise.dart';
import '../entreprise_factures/entreprise_factures.dart';
import '../facture_supprime/facture_supprime.dart';
import '../mes_clients/mes_clients.dart';
import '../mes_employes/mes_employes.dart';
import '../mes_evenements/mes_evenements.dart';
import '../mon_stock/mon_stock.dart';
import '../recus/create_recu.dart';
import 'widgets/custom_container.dart';

class MonEntreprise extends StatefulWidget {
  static String routeName = "/mon_entreprise";

  const MonEntreprise({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _MonEntrepriseState createState() => _MonEntrepriseState();
}

class _MonEntrepriseState extends State<MonEntreprise> {
  User? user = User.fromNullVallue();

  _afterInit() async {
    user = await User.loadFromPrefs();
    setState(() {});
  }

  @override
  void initState() {
    _afterInit();
    super.initState();
  }

  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";
  @override
  Widget build(BuildContext context) {
    double totaleWidth = MediaQuery.of(context).size.width * 0.9;
    double semiWidth = totaleWidth * 0.44;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            size: 36,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: MediaQuery.of(context).size.width * 0.28,
                    width: MediaQuery.of(context).size.width * 0.28,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            MyStyle.night,
                            MyStyle.cambridgeBlue,
                          ],
                        )),
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: Container(
                        height: MediaQuery.of(context).size.width * 0.28,
                        width: MediaQuery.of(context).size.width * 0.28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: user!.entreprise_logo == "Image"
                                ? const AssetImage(
                                        "assets/images/produits/ordinateur.jpg")
                                    as ImageProvider
                                : NetworkImage(
                                    "$basePah/${user!.entreprise_logo}"),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -MediaQuery.of(context).size.width * 0.025,
                    right: 3,
                    child: IconButton(
                      onPressed: () {
                        Navigator.pushNamed(context, EditEntreprise.routeName,
                            arguments: {
                              'entrepriseId': user!.entreprise_id,
                            });
                      },
                      icon: ShaderMask(
                        shaderCallback: (Rect bounds) {
                          return LinearGradient(
                            colors: [
                              MyStyle.cambridgeBlue,
                              MyStyle.night,
                            ],
                            begin: Alignment.bottomLeft,
                            end: Alignment.topRight,
                          ).createShader(bounds);
                        },
                        child: Icon(
                          FontAwesomeIcons.pen,
                          size: MediaQuery.of(context).size.width * 0.06,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  )
                ],
              ),
              ShaderMask(
                shaderCallback: (Rect bounds) {
                  return LinearGradient(
                    colors: [
                      MyStyle.night,
                      MyStyle.cambridgeBlue,
                    ],
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                  ).createShader(bounds);
                },
                child: Text(
                  user!.entreprise_nom,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: MediaQuery.of(context).size.width * 0.05),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Row(
                  children: [
                    Column(
                      children: [
                        CustomContainer(
                          height: 180,
                          color: MyStyle.onyx,
                          icon: const Icon(
                            Icons.local_shipping,
                            color: Colors.white,
                          ),
                          width: semiWidth,
                          name: const Text(
                            "Mon Stock",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          onClick: () {
                            Navigator.pushNamed(context, MonStock.routeName);
                          },
                        ),
                        CustomContainer(
                          height: 180,
                          color: MyStyle.antiflashWhite,
                          icon: Icon(
                            Icons.assignment_ind,
                            color: MyStyle.night,
                          ),
                          width: semiWidth,
                          name: Text(
                            "Mes Clients",
                            style: TextStyle(
                                color: MyStyle.night,
                                fontWeight: FontWeight.bold),
                          ),
                          onClick: () {
                            Navigator.pushNamed(context, MesClients.routeName);
                          },
                        ),
                      ],
                    ),
                    CustomContainer(
                      height: 340,
                      color: MyStyle.cambridgeBlue,
                      icon: const Icon(
                        Icons.event,
                        color: Colors.white,
                      ),
                      width: totaleWidth * 0.5,
                      name: const Text(
                        "Mes Événements",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      onClick: () {
                        Navigator.pushNamed(context, MesEvenements.routeName);
                      },
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: CustomContainer(
                  height: MediaQuery.of(context).size.height / 5,
                  color: MyStyle.night,
                  icon: const Icon(
                    Icons.supervised_user_circle,
                    color: Colors.white,
                  ),
                  width: MediaQuery.of(context).size.width * 0.85,
                  name: const Text(
                    "Mes Employés",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  onClick: () {
                    Navigator.pushNamed(context, MesEmployes.routeName);
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: CustomContainer(
                  height: MediaQuery.of(context).size.height / 5,
                  color: MyStyle.cambridgeBlue,
                  icon: const Icon(
                    Icons.inventory_outlined,
                    color: Colors.white,
                  ),
                  width: MediaQuery.of(context).size.width * 0.85,
                  name: const Text(
                    "Mes Factures d'entreprise",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  onClick: () {
                    Navigator.pushNamed(
                      context,
                      EntrepriseFactures.routeName,
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: CustomContainer(
                  height: MediaQuery.of(context).size.height / 5,
                  color: MyStyle.antiflashWhite,
                  icon: Icon(
                    Icons.inventory_outlined,
                    color: MyStyle.night,
                  ),
                  width: MediaQuery.of(context).size.width * 0.85,
                  name: Text(
                    "Mes Factures supprimées",
                    style: TextStyle(
                      color: MyStyle.night,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onClick: () {
                    Navigator.pushNamed(
                      context,
                      FactureSupprime.routeName,
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: CustomContainer(
                  height: MediaQuery.of(context).size.height / 5,
                  color: MyStyle.cambridgeBlue,
                  icon: const Icon(
                    Icons.inventory_outlined,
                    color: Colors.white,
                  ),
                  width: MediaQuery.of(context).size.width * 0.85,
                  name: const Text(
                    "Reçus de paiement",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  onClick: () {
                    Navigator.pushNamed(
                      context,
                      CreateRecu.routeName,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
