import 'package:flutter/material.dart';
import 'package:winnastock/providers/data_provider.dart';

import '../../../../engine/entite/Physical/evenement.dart';
import '../../../../engine/entite/Physical/user.dart';

import '../../medium_screen/evenements/widgets/all_event.dart';
import '../../medium_screen/evenements/widgets/evenement_item.dart';
import '../../medium_screen/show_event_item/show_event_item.dart';
import '../../../../utils/my_style.dart';

// ignore: must_be_immutable
class EvenementsLargeScreen extends StatefulWidget {
  DataProvider dataProvider;
  Function(String) filterEvents;
  TextEditingController searcController;
  List<Evenement> filteredEvents;
  User user;

  EvenementsLargeScreen({
    super.key,
    required this.dataProvider,
    required this.filterEvents,
    required this.searcController,
    required this.filteredEvents,
    required this.user,
  });

  @override
  State<EvenementsLargeScreen> createState() => _EvenementsLargeScreenState();
}

class _EvenementsLargeScreenState extends State<EvenementsLargeScreen> {
  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";
 
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: MyStyle.night,
                  spreadRadius: 0,
                  blurRadius: 5, // Ajustez cette valeur pour contrôler le flou
                  offset: const Offset(0,
                      3), // Ombre en bas (décalage positif sur l'axe vertical)
                ),
              ],
            ),
            child: TextFormField(
              onChanged: (text) {
                widget.filterEvents(text);
              },
              controller: widget.searcController,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide:
                      BorderSide(width: 1, color: MyStyle.cambridgeBlue),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(width: 1),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(width: 1, color: Colors.red),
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
                Navigator.pushNamed(context, AllEvents.routeName);
              },
              icon: const Icon(Icons.arrow_forward, size: 40),
            ),
          ),
          Expanded(
            child: GridView.builder(
              itemCount: widget.filteredEvents.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                childAspectRatio: 0.7,
                crossAxisCount: 3,
              ),
              itemBuilder: (_, index) {
                Evenement evenement = widget.filteredEvents[index];
                return InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, ShowEventItem.routeName,
                        arguments: {
                          "evenement": evenement,
                          "fromHome": "fromHome",
                        });
                  },
                  child: EvenementItem(
                    evenement: evenement,
                    basePah: basePah,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
