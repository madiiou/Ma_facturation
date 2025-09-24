import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/client.dart';
import '../../../../../utils/my_style.dart';
import '../../../mobile_vues/medium_screen/mes_clients/widgets/update_client.dart';


class WebMesClientItem extends StatelessWidget {
  final Client client;
  final Function() refreshClient;
  final Function() deleteOneClient;
  final Function() onClick;
  const WebMesClientItem({
    super.key,
    required this.client,
    required this.refreshClient,
    required this.deleteOneClient,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: MyStyle.night,
              spreadRadius: 0,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
          borderRadius: BorderRadius.circular(15),
        ),
        width: double.infinity,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
              child: Row(
                children: [
                  Text(
                    "${client.prenom} ${client.nom}",
                    style: TextStyle(
                      color: MyStyle.night,
                      fontWeight: FontWeight.w700,
                      fontSize: MediaQuery.of(context).size.height * 0.04,
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, UpdateClient.routeName,
                          arguments: {
                            "client": client,
                          }).then((value) => refreshClient);
                    },
                    child: Icon(
                      Icons.edit,
                      size: 28,
                      color: MyStyle.cambridgeBlue,
                    ),
                  ),
                  InkWell(
                    onTap: deleteOneClient,
                    child: Icon(
                      Icons.delete,
                      size: 28,
                      color: MyStyle.night,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  child: Text(
                    client.telephone,
                    style: TextStyle(
                      color: MyStyle.night,
                      fontWeight: FontWeight.w500,
                      fontSize: MediaQuery.of(context).size.height * 0.038,
                    ),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width *
                      0.5, // Max à 50% de l'écran
                  decoration: BoxDecoration(
                    color: MyStyle.night,
                    borderRadius: const BorderRadius.only(
                      bottomRight: Radius.circular(15),
                      topLeft: Radius.circular(15),
                    ),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 5, horizontal: 3),
                    child: Center(
                      child: Text(
                        "Montant du : ${client.montantDu}",
                        maxLines: 3,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: MediaQuery.of(context).size.height * 0.035,
                          overflow: TextOverflow.visible,
                        ),
                      ),
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
