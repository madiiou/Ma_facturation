import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:winnastock/vues/mobile_vues/medium_screen/mes_factures/widgets/mes_factures_non_regler.dart';
import 'package:winnastock/vues/mobile_vues/medium_screen/mes_factures/widgets/mes_factures_regler.dart';

import '../../../../engine/entite/Physical/user.dart';

import '../../../../utils/my_style.dart';

class MesFactureSmallScren extends StatefulWidget {
  const MesFactureSmallScren({super.key});
  static String routeName = "MesFactureSmallScren";

  @override
  State<MesFactureSmallScren> createState() => _MesFactureSmallScrenState();
}

class _MesFactureSmallScrenState extends State<MesFactureSmallScren> {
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
                height: MediaQuery.of(context).size.height * 0.73,
                child: TabBarView(
                  children: [MesFactureNonRegler(), MesFactureRegler()],
                ),
              ),
              /*user!.type_user_id > 1
                  ? Positioned(
                      bottom: 55,
                      right: 15,
                      child: SizedBox(
                        height: MediaQuery.of(context).size.width * 0.15,
                        width: MediaQuery.of(context).size.width * 0.15,
                        child: FloatingActionButton(
                          backgroundColor: MyStyle.cambridgeBlue,
                          child: Image.asset(
                            "assets/images/logo_facture.png",
                            fit: BoxFit.cover,
                          ),
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              MesFactureForEvent.routeName,
                            );
                          },
                        ),
                      ),
                    )
                  : const SizedBox.shrink()*/
            ],
          )
        ],
      ),
    );
  }
}
