import 'package:flutter/material.dart';
import 'package:flutter_adaptive_layout/flutter_adaptive_layout.dart';
import 'package:provider/provider.dart';

import '../../../../engine/entite/Physical/evenement.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../providers/data_provider.dart';

import '../../large_screen/evenements_large_screen/evenements_large_screen.dart';

import '../../../../utils/my_style.dart';
import '../../small_screen/evenements/evenements_small_screen.dart';
import '../appel_action/appel_action.dart';
import '../show_event_item/show_event_item.dart';
import 'widgets/all_event.dart';
import 'widgets/evenement_item.dart';

class Evenements extends StatefulWidget {
  const Evenements({super.key});

  @override
  State<Evenements> createState() => _EvenementsState();
}

class _EvenementsState extends State<Evenements> implements Observateur {
  TextEditingController searcController = TextEditingController();
  late Model _model;
  late DataProvider _dataProvider;
  List<Evenement> _filteredEvents = [];
  bool isLoading = true;
  User? user = User.fromNullVallue();

  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

  void filterEvents(String searchText) {
    setState(() {
      _filteredEvents = _dataProvider.events
          .where((evenement) =>
              evenement.date.toLowerCase().contains(searchText.toLowerCase()) ||
              evenement.nom.toLowerCase().contains(searchText.toLowerCase()))
          .toList();
    });
  }

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    _model.selectionEvenement(this);

    user = await User.loadFromPrefs();
    _dataProvider = Provider.of<DataProvider>(context, listen: false);
  }

  Future onRefresh() async {
    _model.selectionEvenement(this);
    setState(() {});
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    searcController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(smallBuilder: (context, child) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        child: Stack(
          children: [
            SizedBox(
              width: double.infinity,
              height: MediaQuery.of(context).size.height / 1.26,
              child: isLoading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: MyStyle.cambridgeBlue,
                      ),
                    )
                  : _dataProvider.events.isEmpty
                      ? Center(
                          child: Text(
                            "Aucun événement pour le moment",
                            style: MyStyle.isEmptyList,
                          ),
                        )
                      : EvenementsSmallScreen(
                          dataProvider: _dataProvider,
                          filterEvents: filterEvents,
                          searcController: searcController,
                          filteredEvents: _filteredEvents,
                          user: user!,
                        ),
            ),
            user!.type_user_id == 1
                ? Positioned(
                    bottom: 5,
                    right: 5,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, AppelAction.routeName);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: MyStyle.cambridgeBlue,
                      ),
                      child: const Text(
                        "Lancer mon entreprise ?",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  )
                : const SizedBox.shrink()
          ],
        ),
      );
    }, largeBuilder: (context, child) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        child: Stack(
          children: [
            SizedBox(
              width: double.infinity,
              height: MediaQuery.of(context).size.height / 1.26,
              child: isLoading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: MyStyle.cambridgeBlue,
                      ),
                    )
                  : _dataProvider.events.isEmpty
                      ? Center(
                          child: Text(
                            "Aucun événement pour le moment",
                            style: MyStyle.isEmptyList,
                          ),
                        )
                      : EvenementsLargeScreen(
                          dataProvider: _dataProvider,
                          filterEvents: filterEvents,
                          searcController: searcController,
                          filteredEvents: _filteredEvents,
                          user: user!,
                        ),
            ),
            user!.type_user_id == 1
                ? Positioned(
                    bottom: 5,
                    right: 5,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, AppelAction.routeName);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: MyStyle.cambridgeBlue,
                      ),
                      child: const Text(
                        "Lancer mon entreprise ?",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  )
                : const SizedBox.shrink()
          ],
        ),
      );
    }, mediumBuilder: (context, child) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        child: Stack(
          children: [
            SizedBox(
              width: double.infinity,
              height: MediaQuery.of(context).size.height <= 670
                  ? MediaQuery.of(context).size.height / 1.25
                  : MediaQuery.of(context).size.height / 1.23,
              child: isLoading
                  ? Center(
                      child: CircularProgressIndicator(
                          color: MyStyle.cambridgeBlue),
                    )
                  : _dataProvider.events.isEmpty
                      ? Center(
                          child: Text(
                            "Aucun événement pour le moment",
                            style: MyStyle.isEmptyList,
                          ),
                        )
                      : Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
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
                              child: TextFormField(
                                onChanged: (text) {
                                  filterEvents(text);
                                },
                                controller: searcController,
                                keyboardType: TextInputType.text,
                                decoration: InputDecoration(
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide(
                                        width: 1, color: MyStyle.cambridgeBlue),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: const BorderSide(width: 1),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: const BorderSide(
                                        width: 1, color: Colors.red),
                                  ),
                                  labelStyle: TextStyle(color: MyStyle.night),
                                  focusColor: MyStyle.cambridgeBlue,
                                  hintText: "Date , Entreprise ",
                                  suffixIcon: Container(
                                    margin: const EdgeInsets.only(right: 10),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: MyStyle.night,
                                    ),
                                    child: const Icon(
                                      Icons.search,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Align(
                              alignment: Alignment.topRight,
                              child: IconButton(
                                onPressed: () {
                                  Navigator.pushNamed(
                                      context, AllEvents.routeName);
                                },
                                icon: Icon(
                                  Icons.arrow_forward,
                                  size:
                                      MediaQuery.of(context).size.height >= 1000
                                          ? 40
                                          : 34,
                                ),
                              ),
                            ),
                            Expanded(
                              child: GridView.builder(
                                itemCount: _filteredEvents.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  mainAxisSpacing: 8,
                                  crossAxisSpacing: 8,
                                  childAspectRatio: 0.7,
                                  crossAxisCount: 2,
                                ),
                                itemBuilder: (_, index) {
                                  Evenement evenement = _filteredEvents[index];
                                  return InkWell(
                                    onTap: () {
                                      Navigator.pushNamed(
                                          context, ShowEventItem.routeName,
                                          arguments: {
                                            "evenement": evenement,
                                            "fromHome": "fromHome",
                                          });
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(2),
                                      child: EvenementItem(
                                        evenement: evenement,
                                        basePah: basePah,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
            ),
            user!.type_user_id == 1
                ? Positioned(
                    bottom: 5,
                    right: 5,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, AppelAction.routeName);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: MyStyle.cambridgeBlue,
                      ),
                      child: const Text(
                        "Lancer mon entreprise ?",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  )
                : const SizedBox.shrink()
          ],
        ),
      );
    });
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_EVENEMENTS_API":
        List<Evenement> events = [];
        setState(() {
          for (var element in responseData) {
            Evenement event = Evenement.fromMap(element);
            events.add(event);
          }
        });
        _dataProvider.setEvents(events);
        _filteredEvents = _dataProvider.events;
        setState(() {
          isLoading = false;
        });
        break;

      default:
        // Case non gérée
        break;
    }
  }
}
