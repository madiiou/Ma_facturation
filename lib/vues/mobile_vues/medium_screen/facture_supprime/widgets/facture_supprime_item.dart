import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../../engine/entite/Physical/facture.dart';
import '../../../../../utils/global_functions.dart';
import '../../../../../utils/my_style.dart';

// ignore: must_be_immutable
class FactureSupprimeItem extends StatelessWidget {
  final Facture facture;
  final String basePah;
  bool isSelected = false;
  final Function() onSelect;
  bool isEntrepriseFacture = true;

  FactureSupprimeItem(
      {super.key,
      required this.facture,
      required this.basePah,
      this.isEntrepriseFacture = true,
      this.isSelected = false,
      required this.onSelect,
      r});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: onSelect, // Active la sélection sur un appui long
      //onTap: onSelect,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        width: double.infinity,
        decoration: BoxDecoration(
          border: isSelected
              ? Border.all(
                  color: MyStyle.cambridgeBlue,
                  width: 4,
                )
              : null,
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: MyStyle.night,
              spreadRadius: 0,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.05,
                child: Row(
                  children: [
                    Flexible(
                      child: Center(
                        child: Text(
                          facture.numero,
                          style: TextStyle(
                              color: MyStyle.cambridgeBlue,
                              fontWeight: FontWeight.w800,
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.04),
                        ),
                      ),
                    ),
                    Flexible(
                      child: Container(
                        decoration: BoxDecoration(
                          color: MyStyle.antiflashWhite,
                          borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(10),
                            bottomLeft: Radius.circular(10),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            isEntrepriseFacture ? "Emis" : "Réçu",
                            style: TextStyle(
                              color: MyStyle.night,
                              fontWeight: FontWeight.w800,
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.04,
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 15,
                  right: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      flex: 5,
                      child: Row(
                        children: [
                          Flexible(
                            flex: 1,
                            child: SizedBox(
                              height: MediaQuery.of(context).size.width * 0.12,
                              width: MediaQuery.of(context).size.width * 0.12,
                              child: facture.entreprise_logo == "Image"
                                  ? const CircleAvatar(
                                      backgroundImage: AssetImage(
                                          "assets/images/produits/ordinateur.jpg"),
                                    )
                                  : CircleAvatar(
                                      backgroundImage: NetworkImage(
                                          "$basePah/${facture.entreprise_logo}")),
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Flexible(
                            flex: 4,
                            child: FittedBox(
                              child: Text(
                                facture.prenom_nom,
                                style: TextStyle(
                                  color: MyStyle.night,
                                  fontSize:
                                      MediaQuery.of(context).size.width * 0.045,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Flexible(
                      flex: 1,
                      child: facture.isDelivred
                          ? Center(
                              child: ShaderMask(
                                shaderCallback: (Rect bounds) {
                                  return LinearGradient(
                                    colors: [
                                      MyStyle.cambridgeBlue,
                                      MyStyle.night
                                    ],
                                    begin: Alignment.bottomLeft,
                                    end: Alignment.topRight,
                                  ).createShader(bounds);
                                },
                                child: const Icon(
                                  FontAwesomeIcons.check,
                                  size: 20,
                                  color: Colors.white,
                                ),
                              ),
                            )
                          : facture.isCanceled
                              ? Center(
                                  child: ShaderMask(
                                    shaderCallback: (Rect bounds) {
                                      return const LinearGradient(
                                        colors: [Colors.red, Colors.purple],
                                        begin: Alignment.bottomLeft,
                                        end: Alignment.topRight,
                                      ).createShader(bounds);
                                    },
                                    child: const Icon(
                                      FontAwesomeIcons.xmark,
                                      size: 20,
                                      color: Colors.white,
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 20,
                ),
                child: Row(
                  children: [
                    Icon(
                      FontAwesomeIcons.calendarDay,
                      color: MyStyle.cambridgeBlue,
                      size: MediaQuery.of(context).size.width * 0.043,
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    Text(
                      facture.date_creation,
                      style: TextStyle(
                        color: MyStyle.night,
                        fontSize: MediaQuery.of(context).size.width * 0.036,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 20,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.receipt_long,
                      color: MyStyle.cambridgeBlue,
                      size: MediaQuery.of(context).size.width * 0.043,
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    Text(
                      facture.total.toString(),
                      style: TextStyle(
                        color: MyStyle.night,
                        fontSize: MediaQuery.of(context).size.width * 0.036,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    /* Padding(
                      padding: const EdgeInsets.all(4),
                      child: GestureDetector(
                        onTap: () {
                          showDialogToDeleteFActure(
                            context: context,
                            onClick: onDeleteClick,
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Icon(
                            Icons.delete,
                            size: MediaQuery.of(context).size.width * 0.055,
                            color: Colors.redAccent,
                          ),
                        ),
                      ),
                    ),*/
                    if (facture.jourDepuisLivraison >= 15 &&
                        facture.etat != 1) ...{
                      Padding(
                        padding: const EdgeInsets.all(4),
                        child: GestureDetector(
                          onTap: () {
                            showUnpaidInvoiceAlert(context);
                          },
                          child: Container(
                            decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.redAccent),
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: Icon(
                                Icons.info,
                                size: MediaQuery.of(context).size.width * 0.055,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    },
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
