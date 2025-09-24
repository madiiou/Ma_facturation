import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../../../utils/my_style.dart';

import '../../mobile_vues/medium_screen/facture_for_event/facture_for_event.dart';
import '../../mobile_vues/medium_screen/remplir_profil/remplir_profil.dart';
import '../web_create_facture/web_create_facture.dart';
import '../web_facture_for_event/web_facture_for_event.dart';
import 'widgets/web_facture_non_regler.dart';
import 'widgets/web_facture_regler.dart';

class WebFacture extends StatefulWidget {
  const WebFacture({super.key});
  static String routeName = "web_facture";

  @override
  State<WebFacture> createState() => _WebFactureState();
}

class _WebFactureState extends State<WebFacture> {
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
                height: MediaQuery.of(context).size.height * 0.9,
                child: TabBarView(
                  children: [
                    WebFactureNonRegler(),
                    WebFactureRegler(),
                  ],
                ),
              ),
              user!.type_user_id > 1
                  ? Positioned(
                      bottom: 55,
                      right: 15,
                      child: SizedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              height: 50,
                              width: 50,
                              child: FloatingActionButton(
                                backgroundColor: MyStyle.cambridgeBlue,
                                child: Image.asset(
                                  "assets/images/logo_facture.png",
                                  fit: BoxFit.cover,
                                ),
                                onPressed: () {
                                  Navigator.pushNamed(
                                    context,
                                    WebFactureForEvent.routeName,
                                  );
                                },
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            SizedBox(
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
                                    WebCreateFacture.routeName,
                                  ).then(
                                    (value) => setState(
                                      () {},
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : Positioned(
                      bottom: 20,
                      right: 15,
                      child: Row(
                        children: [
                          SizedBox(
                            height: 50,
                            width: 50,
                            child: FloatingActionButton(
                              backgroundColor: MyStyle.cambridgeBlue,
                              child: Image.asset(
                                "assets/images/logo_facture.png",
                                fit: BoxFit.cover,
                              ),
                              onPressed: () {
                                Navigator.pushNamed(
                                  context,
                                  FactureForEvent.routeName,
                                );
                              },
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          SizedBox(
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
                        ],
                      ),
                    )
            ],
          ),
        ],
      ),
    );
  }
}
