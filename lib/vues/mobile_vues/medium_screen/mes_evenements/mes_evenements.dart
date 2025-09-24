import 'package:flutter/material.dart';
import 'package:flutter_adaptive_layout/flutter_adaptive_layout.dart';
import 'package:provider/provider.dart';

import '../../../../engine/entite/Physical/evenement.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../providers/data_provider.dart';

import '../add_event/add_event.dart';
import '../show_event_item/show_event_item.dart';
import '../../../../utils/app_message.dart';

import '../../../../utils/my_style.dart';
import 'widgets/mes_evements_item.dart';
import 'widgets/mes_evenements_large_screen.dart';

class MesEvenements extends StatefulWidget {
  const MesEvenements({super.key});
  static String routeName = "/mes_evements";

  @override
  State<MesEvenements> createState() => _MesEvenementsState();
}

class _MesEvenementsState extends State<MesEvenements> implements Observateur {
  late Model _model;
  User? user = User.fromNullVallue();
  late DataProvider _dataProvider;

  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

  @override
  void initState() {
    _afterInit();
    super.initState();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    _dataProvider = Provider.of<DataProvider>(context, listen: false);
    user = await User.loadFromPrefs();

    _refreshEvents();
  }

  _refreshEvents() {
    _model.selectionEvenementEntreprise(this, user!.entreprise_id.toString());
  }

  hideOneEvent(BuildContext context, Evenement event) async {
    bool confirmed = await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Confirmation"),
          content: const Text(
              "Souhaitez-vous vraiment modifier le statut de cet événement ?"),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: const Text(
                "Annuler",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(true);
              },
              child: const Text(
                "Confirmer",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      setState(() {
        event.isHide = !event.isHide;
      });
      int isHide = event.isHide ? 1 : 0;
      bool result = await _model.hideEvent(
        this,
        event.id.toString(),
        isHide.toString(),
      );

      if (result == true) {
        showScaffoldMessage(
          context,
          "Statut mis à jour.",
          const Icon(
            Icons.check,
            color: Colors.white,
          ),
          MyStyle.cambridgeBlue,
        );
        _refreshEvents();
      } else {
        showScaffoldMessage(
          context,
          "Erreur",
          const Icon(
            Icons.close,
            color: Colors.white,
          ),
          Colors.red.withOpacity(0.9),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyStyle.cambridgeBlue,
      body: AdaptiveLayout(
        smallBuilder: (context, child) => child!,
        mediumBuilder: (context, child) => child!,
        largeBuilder: (context, child) {
          return const MesEvenementsLargeScreen();
        },
        child: Column(
          children: [
            Flexible(
              flex: 3,
              child: Padding(
                padding: EdgeInsets.symmetric(
                    vertical:
                        MediaQuery.of(context).size.height <= 667 ? 10 : 30,
                    horizontal: 15),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 5,
                    ),
                    Padding(
                      padding: MediaQuery.of(context).size.height >= 1000
                          ? const EdgeInsets.symmetric(horizontal: 100)
                          : const EdgeInsets.all(0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.arrow_back,
                              size: 40,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          ),
                          Text(
                            "Mes Evenements",
                            style: MyStyle.myClientsInProfileTextStyle,
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.pushNamed(context, AddEvent.routeName)
                                  .then((value) => _refreshEvents());
                            },
                            child: Container(
                              height: 35,
                              width: 35,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.8),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Icon(
                                Icons.add,
                                size: 36,
                                color: MyStyle.night,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: MediaQuery.of(context).size.height / 10,
                      width: MediaQuery.of(context).size.height / 10,
                      decoration: BoxDecoration(
                        border: Border.all(width: 3, color: Colors.white),
                        boxShadow: [
                          BoxShadow(
                            spreadRadius: 2,
                            blurRadius: 10,
                            color: Colors.black.withOpacity(0.1),
                          )
                        ],
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: user!.entreprise_logo == "Image"
                              ? const AssetImage(
                                  "assets/images/produits/ordinateur.jpg",
                                ) as ImageProvider
                              : NetworkImage(
                                  "$basePah/${user!.entreprise_logo}"),
                        ),
                      ),
                    ),
                    Text(
                      user!.entreprise_nom,
                      style: MyStyle.myClientsInProfileTextStyle,
                    ),
                  ],
                ),
              ),
            ),
            Flexible(
              flex: 7,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: 20,
                      horizontal:
                          MediaQuery.of(context).size.height >= 1000 ? 80 : 20),
                  child: _dataProvider.evenements.isEmpty
                      ? Center(
                          child: Text(
                            "Aucun Evenement pour le moment",
                            style: MyStyle.isEmptyList,
                          ),
                        )
                      : GridView.builder(
                          itemCount: _dataProvider.evenements.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio:
                                MediaQuery.of(context).size.height >= 1000
                                    ? 0.9
                                    : 0.7,
                            crossAxisCount: 2, // Nombre d'éléments par ligne
                          ),
                          itemBuilder: (_, index) {
                            Evenement evenement =
                                _dataProvider.evenements[index];
                            return InkWell(
                              onTap: () {
                                Navigator.pushNamed(
                                    context, ShowEventItem.routeName,
                                    arguments: {
                                      "evenement": evenement,
                                    });
                              },
                              child: MesEvementsItem(
                                evenement: evenement,
                                basePah: basePah,
                                deleteOneItem: () => hideOneEvent(
                                  context,
                                  evenement,
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_EVENEMENTS_ENTREPRISE_API":
        List<Evenement> events = [];
        setState(() {
          for (var element in responseData) {
            Evenement event = Evenement.fromOriginalDateMap(element);

            events.add(event);
          }
          _dataProvider.setEventsFromEntreprise(events);
        });

        break;

      default:
        // Case non gérée
        break;
    }
  }
}
