import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';

import 'package:winnastock/vues/mobile_vues/large_screen/facture_large_screen/widgets/facture_non_regler_large_screen.dart';
import 'package:winnastock/vues/mobile_vues/large_screen/facture_large_screen/widgets/facture_regler_large_screen.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../medium_screen/create_facture/create_facture.dart';

import '../../../../utils/my_style.dart';
import '../../medium_screen/remplir_profil/remplir_profil.dart';

// ignore: must_be_immutable
class FactureLargeScreen extends StatefulWidget {
  bool isShowed;
  Function() setIsShowed;
  User user;
  FactureLargeScreen({
    super.key,
    required this.isShowed,
    required this.setIsShowed,
    required this.user,
  });

  @override
  State<FactureLargeScreen> createState() => _FactureLargeScreenState();
}

class _FactureLargeScreenState extends State<FactureLargeScreen> {
  @override
  Widget build(BuildContext context) {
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
                height: MediaQuery.of(context).size.height * 0.762,
                child: TabBarView(
                  children: [
                    FactureNonReglerLargeScreen(),
                    FactureReglerLargeScreen(),
                  ],
                ),
              ),
              if (widget.user.type_user_id > 1) ...{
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
  }
}
