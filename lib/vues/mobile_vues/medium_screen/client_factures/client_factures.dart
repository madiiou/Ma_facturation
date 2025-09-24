import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../engine/entite/Physical/client.dart';
import '../../../../engine/entite/Physical/user.dart';

import '../../../../utils/my_style.dart';

import 'widgets/client_facture_regler.dart';
import 'widgets/client_factures_non_regler.dart';

class ClientFactures extends StatefulWidget {
  const ClientFactures({super.key});
  static String routeName = "/client_factures";

  @override
  State<ClientFactures> createState() => _ClientFacturesState();
}

class _ClientFacturesState extends State<ClientFactures> {
  User? user = User.fromNullVallue();
  bool isShowed = false;
  Client? client;

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    client = args["client"];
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
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            width: double.infinity,
            child: DefaultTabController(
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
                  Expanded(
                    child: TabBarView(
                      children: [
                        ClientFacturesNonRegler(
                          client: client!,
                        ),
                        ClientFactureRegler(
                          client: client!,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
