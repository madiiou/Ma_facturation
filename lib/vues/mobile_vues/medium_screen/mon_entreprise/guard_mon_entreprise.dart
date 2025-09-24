/*
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:winnastock/utils/my_style.dart';
import 'package:winnastock/vue/medium_screen/mes_clients/mes_clients.dart';
import 'package:winnastock/vue/medium_screen/mes_employes/mes_employes.dart';
import 'package:winnastock/vue/medium_screen/mes_evenements/mes_evenements.dart';
import 'package:winnastock/vue/medium_screen/mon_stock/mon_stock.dart';

import '../../../engine/entite/Physical/user.dart';
import '../edit_entreprise/edit_entreprise.dart';
import 'widgets/custom_container.dart';


class MonEntreprise extends StatefulWidget {
  static String routeName = "/mon_entreprise";

  @override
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

  @override
  Widget build(BuildContext context) {
    String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            size: 36,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                EditEntreprise.routeName,
                arguments: {
                  'entrepriseId': user!.entreprise_id,
                }
              );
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
              child: const Icon(
                FontAwesomeIcons.pen,
                size: 20,
                color: Colors.white,
              ),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Image de l'entreprise
              Container(
                height: MediaQuery.of(context).size.width * 0.3,
                width: MediaQuery.of(context).size.width * 0.3,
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
                    height: MediaQuery.of(context).size.width * 0.3,
                    width: MediaQuery.of(context).size.width * 0.3,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: user!.entreprise_logo == "Image"
                            ? const AssetImage(
                                    "assets/images/produits/ordinateur.jpg")
                                as ImageProvider
                            : NetworkImage("$basePah/${user!.entreprise_logo}"),
                      ),
                    ),
                  ),
                ),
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

              StaggeredGrid.count(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                children: [
                  CustomContainer(
                    icon: Icon(
                      Icons.local_shipping,
                      color: MyStyle.night,
                    ),
                    name: Text(
                      "Mon Stock",
                      style: TextStyle(
                        color: MyStyle.night,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onClick: () {
                      Navigator.pushNamed(
                        context,
                        MonStock.routeName,
                      );
                    },
                  ),
                  CustomContainer(
                    icon: Icon(
                      Icons.assignment_ind,
                      color: MyStyle.night,
                    ),
                    name: Text(
                      "Mes Clients",
                      style: TextStyle(
                        color: MyStyle.night,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onClick: () {
                      Navigator.pushNamed(
                        context,
                        MesClients.routeName,
                      );
                    },
                  ),
                  CustomContainer(
                    icon: Icon(
                      Icons.event,
                      color: MyStyle.night,
                    ),
                    name: Text(
                      "Mes Événements",
                      style: TextStyle(
                        color: MyStyle.night,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onClick: () {
                      Navigator.pushNamed(
                        context,
                        MesEvenements.routeName,
                      );
                    },
                  ),
                  CustomContainer(
                    icon: Icon(
                      Icons.supervised_user_circle,
                      color: MyStyle.night,
                    ),
                    name: Text(
                      "Mes Employés",
                      style: TextStyle(
                        color: MyStyle.night,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onClick: () {
                      Navigator.pushNamed(
                        context,
                        MesEmployes.routeName,
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

*/