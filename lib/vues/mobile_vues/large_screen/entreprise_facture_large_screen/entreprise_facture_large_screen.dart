import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../medium_screen/entreprise_factures/widgets/entreprise_facture_non_regler.dart';
import '../../medium_screen/entreprise_factures/widgets/entreprise_facture_regler.dart';

import '../../../../utils/my_style.dart';

class EntrepriseFactureLargeScreen extends StatefulWidget {
  const EntrepriseFactureLargeScreen({super.key});
  static String routeName = "EntrepriseFactureLargeScreen";

  @override
  State<EntrepriseFactureLargeScreen> createState() =>
      _EntrepriseFactureLargeScreenState();
}

class _EntrepriseFactureLargeScreenState
    extends State<EntrepriseFactureLargeScreen> {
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
    return DefaultTabController(
      length: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
        ),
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
              height: MediaQuery.of(context).size.height * 0.765,
              child: const TabBarView(
                children: [
                  EntrepriseFactureNonRegler(),
                  EntrepriseFactureRegler()
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
