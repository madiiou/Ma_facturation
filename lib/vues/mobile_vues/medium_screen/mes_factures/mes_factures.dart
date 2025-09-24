import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_adaptive_layout/flutter_adaptive_layout.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../large_screen/mes_factures_large_screen/mes_factures_large_screen.dart';
import '../../small_screen/mes_facture_small_screen/mes_facture_small_scren.dart';
import '../../../../utils/my_style.dart';

import 'widgets/mes_factures_non_regler.dart';
import 'widgets/mes_factures_regler.dart';

class MesFactures extends StatefulWidget {
  const MesFactures({super.key});
  static String routeName = "MesFactures";

  @override
  State<MesFactures> createState() => _MesFacturesState();
}

class _MesFacturesState extends State<MesFactures> {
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
    return AdaptiveLayout(smallBuilder: (context, child) {
      return const MesFactureSmallScren();
    }, largeBuilder: (context, child) {
      return const MesFacturesLargeScreen();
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
            Stack(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height * 0.75,
                  child: TabBarView(
                    children: [MesFactureNonRegler(), MesFactureRegler()],
                  ),
                ),
                /* user!.type_user_id > 1
                    ? Positioned(
                        bottom: 55,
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
                                      context, MesFactureForEvent.routeName);
                                },
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                          ],
                        ),
                      )
                    : const SizedBox.shrink()*/
              ],
            )
          ],
        ),
      );
    });
  }
}
