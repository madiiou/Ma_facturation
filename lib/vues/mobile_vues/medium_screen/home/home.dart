import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:lite_rolling_switch/lite_rolling_switch.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../utils/my_style.dart';
import '../../../web_vues/web_home/web_home.dart';
import '../../widgets/soon_page.dart';
import '../evenements/evenements.dart';
import '../facture/facture.dart';
import '../index/index.dart';

import '../mes_factures/mes_factures.dart';
import '../profile/profile.dart';

class Home extends StatefulWidget {
  static String routeName = "/home";
  final int initialIndex;

  const Home({
    super.key,
    this.initialIndex = 0,
  });
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";
  int index = 0;
  bool _isSwitchActivated = false;
  User? user = User.fromNullVallue();
  void switchIndex(i) {
    setState(() {
      index = i;
    });
  }

  @override
  void initState() {
    super.initState();
    index = widget.initialIndex;
    _afterInit();
  }

  _afterInit() async {
    user = await User.loadFromPrefs();
    setState(() {});
  }

  List<BottomNavigationBarItem> getBottomNavBarItems() {
    if (user!.type_user_id == 1) {
      return [
        const BottomNavigationBarItem(
            icon: Icon(Icons.home), label: "Événement"),
        const BottomNavigationBarItem(
            icon: Icon(Icons.inventory), label: "Facture"),
      ];
    } else {
      return [
        const BottomNavigationBarItem(
            icon: Icon(Icons.home), label: "Événement"),
        const BottomNavigationBarItem(icon: Icon(Icons.store), label: "Stock"),
        const BottomNavigationBarItem(
            icon: Icon(Icons.inventory), label: "Facture"),
      ];
    }
  }

  Widget toggleView() {
    List<BottomNavigationBarItem> verif = getBottomNavBarItems();
    if (verif.length == 3) {
      switch (index) {
        case 0:
          return const Evenements();

        case 1:
          return Index();

        case 2:
          return _isSwitchActivated ? const MesFactures() : const Facture();

        default:
          return const Evenements();
      }
    } else {
      switch (index) {
        case 0:
          return const Evenements();

        case 1:
          return const Facture();

        default:
          return const Evenements();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return kIsWeb
        ? WebHome()
        : Scaffold(
            resizeToAvoidBottomInset: false,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10
                  //MediaQuery.of(context).size.height >= 1000 ? 150 : 10,
                  ),
              child: Column(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 30,
                  ),
                  SizedBox(
                    //  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              Profile.routeName,
                            );
                          },
                          child: user!.image != "Image"
                              ? CircleAvatar(
                                  backgroundImage:
                                      NetworkImage("$basePah/${user!.image}"),
                                )
                              : const CircleAvatar(
                                  backgroundImage:
                                      AssetImage("assets/images/portrait.jpg"),
                                ),
                        ),
                        user!.type_user_id != 1 && index == 2
                            ? LiteRollingSwitch(
                                textOnColor: Colors.white,
                                value: _isSwitchActivated,
                                textOn: "Reçues",
                                textOff: "Emises",
                                iconOff: FontAwesomeIcons.fileInvoice,
                                iconOn: FontAwesomeIcons.fileInvoice,
                                colorOn: MyStyle.cambridgeBlue,
                                colorOff: MyStyle.onyx,
                                onChanged: (bool position) {
                                  setState(() {
                                    _isSwitchActivated = !_isSwitchActivated;
                                  });
                                },
                                onSwipe: () {},
                                onTap: () {},
                                onDoubleTap: () {},
                                textSize: 12,
                              )
                            : const SizedBox.shrink(),
                        IconButton(
                          icon: const Icon(Icons.notifications),
                          onPressed: () {
                            Navigator.pushNamed(context, SoonPage.routeName);
                          },
                          iconSize: 35,
                          color: MyStyle.night,
                        ),
                      ],
                    ),
                  ),
                  /*const SizedBox(
              height: 5,
            ),*/
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 1),
                    child: toggleView(),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: BottomNavigationBar(
              items: getBottomNavBarItems(),
              currentIndex: index,
              onTap: (i) {
                switchIndex(i);
              },
            ),
          );
  }
}
