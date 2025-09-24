import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:winnastock/utils/global_functions.dart';
import 'package:winnastock/utils/my_style.dart';

import '../../../../engine/entite/Physical/souscription_model.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../pricing_page/pricing_page.dart';
import '../souscription_paiement_page/souscription_paiement_page.dart';
import 'widgets/date_souscription_item.dart';

class Souscriptions extends StatefulWidget {
  const Souscriptions({super.key});

  static String routeName = "/souscriptions";

  @override
  State<Souscriptions> createState() => _SouscriptionsState();
}

class _SouscriptionsState extends State<Souscriptions> implements Observateur {
  bool isLoading = true;
  bool isEnterIntoUpdate = false;
  SouscriptionModel souscription = SouscriptionModel(
    id: 0,
    nom: '',
    montant: 0,
    offres: [],
  );

  late Model _model;
  User? user = User.fromNullVallue();
  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    user = await User.loadFromPrefs();
    _refreshFactureRegler();
  }

  _refreshFactureRegler() {
    _model.selectEntrepriseLastSouscription(
        this, user!.entreprise_id.toString());
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: MyStyle.night,
              ),
            ),
          )
        : Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              centerTitle: true,
              leading: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  FontAwesomeIcons.arrowLeft,
                  color: MyStyle.night,
                ),
              ),
              title: Text(
                souscription.nom.isNotEmpty ? souscription.nom : "",
                style: TextStyle(
                  color: MyStyle.night,
                  fontWeight: FontWeight.w600,
                  fontSize: MediaQuery.of(context).size.width * 0.05,
                ),
              ),
              actions: [
                souscription.nom.isNotEmpty
                    ? Container(
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                            color: souscription.status == 1
                                ? MyStyle.cambridgeBlue
                                : Colors.redAccent,
                            borderRadius: BorderRadius.circular(3)),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 3, horizontal: 6),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                souscription.status == 1 ? "Actif" : "Inactif",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize:
                                      MediaQuery.of(context).size.width * 0.034,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : const SizedBox(),
              ],
            ),
            body: souscription.nom.isEmpty
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Votre entreprise n’a pas encore souscrit à une offre. Veuillez choisir une offre pour profiter de nos services",
                        style: TextStyle(
                          color: MyStyle.night,
                          fontWeight: FontWeight.w600,
                          fontSize: MediaQuery.of(context).size.width * 0.035,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MyStyle.night,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 5),
                        ),
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            PricingPage.routeName,
                          );
                        },
                        child: Text(
                          "Souscrire",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: MediaQuery.of(context).size.width * 0.04,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      )
                    ],
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Container(
                            width: double.infinity,
                            height: MediaQuery.of(context).size.height * 0.05,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  MyStyle.cambridgeBlue,
                                  MyStyle.night,
                                ],
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "${souscription.montant} GNF/AN",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize:
                                      MediaQuery.of(context).size.width * 0.05,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          for (var item in souscription.offres) ...{
                            souscriptionOffreRow(
                              context: context,
                              value: item,
                            )
                          },
                          const SizedBox(
                            height: 40,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              DateSouscriptionItem(
                                title: "Début",
                                value: souscription.dateDebut!,
                              ),
                              DateSouscriptionItem(
                                title: "Fin",
                                value: souscription.dateFin!,
                                isFistDate: false,
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          if (souscription.status != 1) ...{
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: MyStyle.cambridgeBlue,
                              ),
                              onPressed: () {
                                Navigator.pushNamed(
                                  context,
                                  SouscriptionPaiementPage.routeName,
                                );
                              },
                              child: Text(
                                "Procéder au paiement",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize:
                                      MediaQuery.of(context).size.width * 0.04,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          },
                        ],
                      ),
                    ),
                  ),
            bottomNavigationBar: souscription.nom.isNotEmpty
                ? BottomAppBar(
                    color: Colors.white,
                    child: Center(
                        child: GestureDetector(
                      onTap: () {
                        if (souscription.id == 3) {
                          showAlertInfoIntoSouscription(
                            context: context,
                            onYesClicked: () => Navigator.pushNamed(
                              context,
                              PricingPage.routeName,
                            ),
                            message:
                                "Votre abonnement est sur l'offre la plus élevée actuellement active. Voulez-vous tout de même effectuer un changement ?",
                          );
                        } else {
                          Navigator.pushNamed(
                            context,
                            PricingPage.routeName,
                          );
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: LinearGradient(
                            colors: [
                              MyStyle.cambridgeBlue,
                              MyStyle.night,
                            ],
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              child: Text(
                                "Passez à une autre offre",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.033,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )),
                  )
                : null,
          );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECT_ENTREPRISE_LAST_SOUSCRIPTION":
        if (responseData.isNotEmpty) {
          var element = responseData[0];
          souscription = SouscriptionModel.withDateAndStatusFromJson(element);

          setState(() {
            isLoading = false;
          });
        } else {
          setState(() {
            isLoading = false;
          });
        }

        break;

      default:
        // Case non gérée
        break;
    }
  }
}

Widget souscriptionOffreRow(
    {required BuildContext context, required String value}) {
  return Column(
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              FontAwesomeIcons.checkDouble,
              color: MyStyle.cambridgeBlue,
              size: MediaQuery.of(context).size.width * 0.038,
            ),
            const SizedBox(
              width: 5,
            ),
            Text(
              value,
              style: TextStyle(
                color: MyStyle.night,
                fontWeight: FontWeight.bold,
                fontSize: MediaQuery.of(context).size.width * 0.038,
              ),
            )
          ],
        ),
      ),
      const SizedBox(
        height: 7,
      ),
    ],
  );
}
