import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../engine/entite/Physical/evenement.dart';
import '../../../../../engine/interface/Observateur.dart';
import '../../../../../model/Model.dart';
import '../../../../../providers/data_provider.dart';
import '../../../utils/my_style.dart';

import '../../mobile_vues/medium_screen/show_event_item/show_event_item.dart';
import '../web_evenements/widgets/web_evenement_item.dart';

class WebAllEvents extends StatefulWidget {
  const WebAllEvents({super.key});

  static String routeName = "web_all_events";

  @override
  State<WebAllEvents> createState() => _WebAllEventsState();
}

class _WebAllEventsState extends State<WebAllEvents> implements Observateur {
  TextEditingController searcController = TextEditingController();
  late Model _model;
  late DataProvider _dataProvider;
  List<Evenement> _filteredEvents = [];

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

  _afterInit() {
    _model = Model();
    _model.addObservateur(this);
    _model.selectAllEvent(this);

    // Initialisation du DataProvider dans le initState
    _dataProvider = Provider.of<DataProvider>(context, listen: false);
  }

  Future onRefresh() async {
    _model.selectAllEvent(this);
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
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, size: 34),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: onRefresh,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: SizedBox(
            width: double.infinity,
            height: MediaQuery.of(context).size.height,
            child: _dataProvider.events.isEmpty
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
                              blurRadius:
                                  5, // Ajustez cette valeur pour contrôler le flou
                              offset: const Offset(0,
                                  3), // Ombre en bas (décalage positif sur l'axe vertical)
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
                      Expanded(
                        child: GridView.builder(
                          itemCount: _filteredEvents.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio: 0.8,
                            crossAxisCount: 5,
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
          ),
        ),
      ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECT_ALL_EVENT_API":
        List<Evenement> events = [];
        setState(() {
          for (var element in responseData) {
            Evenement event = Evenement.fromMap(element);

            events.add(event);
          }
        });
        _dataProvider.setEvents(events);
        _filteredEvents = _dataProvider.events;
        break;

      default:
        // Case non gérée
        break;
    }
  }
}
