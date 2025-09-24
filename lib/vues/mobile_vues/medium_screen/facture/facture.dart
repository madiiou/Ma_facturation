import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_adaptive_layout/flutter_adaptive_layout.dart';
import 'package:winnastock/vues/mobile_vues/large_screen/facture_large_screen/facture_large_screen.dart';
import 'package:winnastock/vues/mobile_vues/small_screen/facture/facture_small_screen.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../../../utils/my_style.dart';
import '../create_facture/create_facture.dart';

import '../remplir_profil/remplir_profil.dart';
import 'widgets/facture_non_regler.dart';
import 'widgets/facture_regler_widget.dart';

class Facture extends StatefulWidget {
  const Facture({super.key});
  static String routeName = "facture";

  @override
  State<Facture> createState() => _FactureState();
}

class _FactureState extends State<Facture> {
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

  setIsShowed() {
    setState(() {
      isShowed = !isShowed;
    });
  }

  @override
  Widget build(BuildContext context) {
  
    return AdaptiveLayout(
      smallBuilder: (context, child) {
        return FactureSmallScreen(
          isShowed: isShowed,
          setIsShowed: setIsShowed,
          user: user!,
        );
      },
      largeBuilder: (context, child) {
        return FactureLargeScreen(
          isShowed: isShowed,
          setIsShowed: setIsShowed,
          user: user!,
        );
      },
      mediumBuilder: (context, child) {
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
              Stack(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height >= 1000
                        ? MediaQuery.of(context).size.height * 0.78
                        : MediaQuery.of(context).size.height <= 667
                            ? MediaQuery.of(context).size.height * 0.7
                            : MediaQuery.of(context).size.height * 0.75,
                    child: TabBarView(
                      children: [
                        FactureNonRegler(),
                        FactureRegler(),
                      ],
                    ),
                  ),
                  if (user!.type_user_id > 1) ...{
                    Positioned(
                      bottom: 55,
                      right: 15,
                      child: SizedBox(
                        height: 70,
                        width: 70,
                        child: FloatingActionButton(
                          backgroundColor: MyStyle.night,
                          child: const Icon(
                            Icons.add,
                            size: 40,
                            color: Colors.white,
                          ),
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              CreateFacture.routeName,
                            ).then(
                              (value) => setState(
                                () {},
                              ),
                            );
                          },
                        ),
                      ),
                    )
                  } else ...{
                    Positioned(
                      bottom: 20,
                      right: 15,
                      child: SizedBox(
                        height: 70,
                        width: 70,
                        child: FloatingActionButton(
                          backgroundColor: MyStyle.night,
                          child: const Icon(
                            Icons.add,
                            size: 40,
                            color: Colors.white,
                          ),
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              RemplirProfil.routeName,
                            );
                          },
                        ),
                      ),
                    )
                  }
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
