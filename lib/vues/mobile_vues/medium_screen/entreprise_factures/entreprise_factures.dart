import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_adaptive_layout/flutter_adaptive_layout.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../large_screen/entreprise_facture_large_screen/entreprise_facture_large_screen.dart';

import '../../small_screen/entreprise_factures_small_screen/entreprise_factures_small_screen.dart';

import '../../../../utils/my_style.dart';
import 'widgets/entreprise_facture_non_regler.dart';
import 'widgets/entreprise_facture_regler.dart';

class EntrepriseFactures extends StatefulWidget {
  const EntrepriseFactures({super.key});
  static String routeName = "/entrepries_factures";

  @override
  State<EntrepriseFactures> createState() => _EntrepriseFacturesState();
}

class _EntrepriseFacturesState extends State<EntrepriseFactures> {
  User? user = User.fromNullVallue();
  bool isShowed = false;

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    user = await User.loadFromPrefs();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            FontAwesomeIcons.arrowLeft,
            color: MyStyle.night,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: AdaptiveLayout(smallBuilder: (context, child) {
        return const EntrepriseFacturesSmallScreen();
      }, largeBuilder: (context, child) {
        return const EntrepriseFactureLargeScreen();
      }, mediumBuilder: (context, child) {
        return DefaultTabController(
          length: 2,
          child: Column(
            children: [
              ButtonsTabBar(
                center: false,
                backgroundColor: MyStyle.cambridgeBlue,
                unselectedBackgroundColor: MyStyle.night,
                radius: 100,
                tabs: [
                  Tab(
                    child: SizedBox(
                      height: 40,
                      width: 120,
                      child: Align(
                        child: Text(
                          "en cours",
                          style: MyStyle.myFactureTabStyle,
                        ),
                      ),
                    ),
                  ),
                  Tab(
                    child: SizedBox(
                      height: 40,
                      width: 120,
                      child: Align(
                          child: Text(
                        "régler ",
                        style: MyStyle.myFactureTabStyle,
                      )),
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.75,
                child: const TabBarView(
                  children: [
                    EntrepriseFactureNonRegler(),
                    EntrepriseFactureRegler()
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
