import 'package:flutter/material.dart';
import 'package:winnastock/utils/my_style.dart';

import '../../../engine/entite/Physical/user.dart';
import '../web_evenements/web_evenement.dart';
import '../web_facture/web_facture.dart';
import '../web_index/web_index.dart';
import '../web_mes_factures/web_mes_factures.dart';

import '../web_notification/web_soon_page.dart';
import '../web_profile/web_profile.dart';
import 'widgets/web_navigation_item.dart';
import 'widgets/web_user_profile_container.dart';

class WebHome extends StatefulWidget {
  final int initialIndex;

  const WebHome({super.key, this.initialIndex = 1});

  static String routeName = "/web_home";

  @override
  State<WebHome> createState() => _WebHomeState();
}

class _WebHomeState extends State<WebHome> {
  int activeIndex = 1;
  User? user = User.fromNullVallue();

  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";
  @override
  void initState() {
    super.initState();
    activeIndex = widget.initialIndex;
    _afterInit();
  }

  _afterInit() async {
    user = await User.loadFromPrefs();
    setState(() {});
  }

  Widget toggleView() {
    switch (activeIndex) {
      case 1:
        return const WebEvenement();

      case 2:
        return WebIndex();

      case 3:
        return const WebFacture();

      case 4:
        return const WebMesFactures();

      case 5:
        return WebProfile();

      case 6:
        return const WebSoonPage();

      default:
        return const WebEvenement();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width * 0.2,
                decoration: BoxDecoration(
                  color: MyStyle.antiflashWhite,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                  child: Column(
                    children: [
                      WebUserProfileContainer(
                        user: user!,
                        basePah: basePah,
                        onClick: () {
                          setState(() {
                            activeIndex = 5;
                          });
                        },
                      ),
                      const SizedBox(height: 30),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              WebNavigationItem(
                                iconData: Icons.home,
                                title: "Événement",
                                isActive: activeIndex == 1,
                                onClick: () {
                                  setState(() {
                                    activeIndex = 1;
                                  });
                                },
                              ),
                              WebNavigationItem(
                                iconData: Icons.store,
                                title: "Stock",
                                isActive: activeIndex == 2,
                                onClick: () {
                                  setState(() {
                                    activeIndex = 2;
                                  });
                                },
                              ),
                              WebNavigationItem(
                                iconData: Icons.inventory,
                                title: "Facture",
                                isActive: activeIndex == 3,
                                onClick: () {
                                  setState(() {
                                    activeIndex = 3;
                                  });
                                },
                              ),
                              WebNavigationItem(
                                iconData: Icons.inventory_2,
                                title: "Mes Factures",
                                isActive: activeIndex == 4,
                                onClick: () {
                                  setState(
                                    () {
                                      activeIndex = 4;
                                    },
                                  );
                                },
                              ),
                              const SizedBox(
                                height: 50,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  activeIndex = 6;
                                });
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: MyStyle.night,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.notifications,
                                      color: Colors.white,
                                      size: MediaQuery.of(context).size.width *
                                          0.018,
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      "Notifications",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize:
                                            MediaQuery.of(context).size.width *
                                                0.015,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width * 0.75,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: toggleView(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
