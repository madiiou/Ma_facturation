import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../../../../engine/entite/Physical/evenement.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../providers/data_provider.dart';
import '../../../utils/my_style.dart';

import '../../mobile_vues/medium_screen/show_event_item/show_event_item.dart';
import '../web_all_events/web_all_events.dart';
import 'widgets/web_evenement_item.dart';

class WebEvenement extends StatefulWidget {
  const WebEvenement({super.key});

  @override
  State<WebEvenement> createState() => _WebEvenementState();
}

class _WebEvenementState extends State<WebEvenement> implements Observateur {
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
    super.dispose();
    searcController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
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
                            borderSide:
                                const BorderSide(width: 1, color: Colors.red),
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
                            context,
                            WebAllEvents.routeName,
                          );
                        },
                        icon: const Icon(
                          Icons.arrow_forward,
                          size: 40,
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
                          childAspectRatio: 0.8,
                          crossAxisCount: 4,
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
                              child: WebEvenementItem(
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
    );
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
