import 'package:flutter/material.dart';

import '../../../utils/my_style.dart';

class WebNotification extends StatelessWidget {
  static String routeName = "/web_notifications";

  const WebNotification({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 20,
            ),
            Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: const Icon(
                  Icons.arrow_back,
                  size: 36,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              "Notifications",
              style: TextStyle(
                color: MyStyle.night,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (_, index) {
                  return Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 12),
                      height: MediaQuery.of(context).orientation ==
                              Orientation.portrait
                          ? MediaQuery.of(context).size.height * 0.1
                          : MediaQuery.of(context).size.height * 0.3,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: MyStyle.antiflashWhite),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(2),
                          child: ListTile(
                            leading: Container(
                              width: 55,
                              height: 70,
                              decoration: BoxDecoration(
                                  color: MyStyle.cambridgeBlue,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Padding(
                                padding: const EdgeInsets.all(1),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: const Image(
                                    image: AssetImage(
                                        "assets/images/produits/ordinateur.jpg"),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                            title: FittedBox(
                                child: Text(
                              "Jaabir Technologies",
                              style: TextStyle(
                                color: MyStyle.night,
                                fontWeight: FontWeight.bold,
                              ),
                            )),
                            subtitle: const Text(
                              "Nouvvele arrivage de produit cosmetiques et de produit vraiment trop long ",
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: const Text("24 heures"),
                          ),
                        ),
                      ));
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
