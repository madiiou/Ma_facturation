import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';


import '../../../../engine/entite/Physical/user.dart';

import '../../../../utils/my_style.dart';
import 'widgets/web_mes_facture_for_event.dart';
import 'widgets/web_mes_facture_non_regler.dart';
import 'widgets/web_mes_facture_regler.dart';

class WebMesFactures extends StatefulWidget {
  const WebMesFactures({super.key});
  static String routeName = "web_mes_factures";

  @override
  State<WebMesFactures> createState() => _WebMesFacturesState();
}

class _WebMesFacturesState extends State<WebMesFactures> {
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
                height: MediaQuery.of(context).size.height * 0.9,
                child: TabBarView(
                  children: [
                    WebMesFactureNonRegler(),
                    WebMesFactureRegler(),
                  ],
                ),
              ),
              user!.type_user_id > 1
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
                                  context,
                                  WebMesFactureForEvent.routeName,
                                );
                              },
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink()
            ],
          )
        ],
      ),
    );
  }
}
