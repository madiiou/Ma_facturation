import 'package:flutter/material.dart';

import '../../../../utils/my_style.dart';
import 'widgets/contact_item.dart';

class Contact extends StatefulWidget {
  const Contact({super.key});
  static String routeName = "contact";
  @override
  State<Contact> createState() => _ContactState();
}

class _ContactState extends State<Contact> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyStyle.cambridgeBlue,
      body: Stack(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Column(
              children: [
                Flexible(
                  flex: 7,
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(50),
                        bottomRight: Radius.circular(50),
                      ),
                    ),
                    child: Padding(
                      padding: MediaQuery.of(context).size.height >= 1000
                          ? const EdgeInsets.symmetric(horizontal: 150)
                          : const EdgeInsets.all(8),
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 45,
                          ),
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                icon: const Icon(
                                  Icons.arrow_back,
                                  size: 36,
                                ),
                              ),
                              const SizedBox(
                                width: 50,
                              ),
                              Text(
                                "Contactez nous",
                                style: TextStyle(
                                    color: MyStyle.night,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 45,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 40),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  height:
                                      MediaQuery.of(context).size.height / 16,
                                  width:
                                      MediaQuery.of(context).size.height / 14,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.3),
                                        blurRadius: 5,
                                        spreadRadius: 3,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                    image: const DecorationImage(
                                        image: AssetImage(
                                            "assets/images/wiseandwinner.jpg"),
                                        fit: BoxFit.cover),
                                  ),
                                ),
                                const Text(
                                  "WISE & WINNER-SARL",
                                  style: TextStyle(fontSize: 20),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 45,
                          ),
                          ContactItem(
                            iconName: const Icon(
                              Icons.phone,
                              size: 32,
                            ),
                            itemName: "+224 626568749",
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          ContactItem(
                            iconName: const Icon(
                              Icons.location_on,
                              size: 32,
                            ),
                            itemName: "Cosa - Ratoma",
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          ContactItem(
                            iconName: const Icon(
                              Icons.email,
                              size: 28,
                            ),
                            itemName: "contact@wiseandwinner.com",
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Flexible(
                  flex: 3,
                  child: Container(
                    decoration: BoxDecoration(
                      color: MyStyle.cambridgeBlue,
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 100),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  image: const DecorationImage(
                                    image: AssetImage("assets/images/fb.png"),
                                  ),
                                ),
                              ),
                              Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  image: const DecorationImage(
                                    image: AssetImage(
                                        "assets/images/instagram.png"),
                                  ),
                                ),
                              ),
                              Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  image: const DecorationImage(
                                    image:
                                        AssetImage("assets/images/twitter.png"),
                                  ),
                                ),
                              ),
                              Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  image: const DecorationImage(
                                    image: AssetImage(
                                        "assets/images/linkedin.png"),
                                  ),
                                ),
                              ),
                            ]),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: MediaQuery.of(context).size.height * 0.29,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                height: MediaQuery.of(context).size.height / 10,
                width: MediaQuery.of(context).size.width / 2.5,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: MyStyle.cambridgeBlue),
                child: Padding(
                  padding: const EdgeInsets.all(5),
                  child: Container(
                    height: MediaQuery.of(context).size.height / 10,
                    width: MediaQuery.of(context).size.width / 2.5,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.white),
                    child: const Center(
                      child: Text(
                        "Nos réseaux",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
