import 'package:flutter/material.dart';
import 'package:flutter_adaptive_layout/flutter_adaptive_layout.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../../engine/entite/Physical/facture.dart';
import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../engine/interface/Observateur.dart';
import '../../../../../model/Model.dart';

import '../../../../../providers/data_provider.dart';

import '../../../large_screen/mes_factures_large_screen/widgets/mes_factures_for_event_large_screen.dart';

import '../../../../../utils/my_style.dart';
import '../../facture/widgets/facture_item.dart';
import '../../facture_for_event/widgets/details_facture_event.dart';

class MesFactureForEvent extends StatefulWidget {
  static String routeName = "/mes_facture_for_event";

  const MesFactureForEvent({super.key});
  @override
  // ignore: library_private_types_in_public_api
  _MesFactureForEventState createState() => _MesFactureForEventState();
}

String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

class _MesFactureForEventState extends State<MesFactureForEvent>
    implements Observateur {
  late DataProvider _dataProvider;
  List<Facture> filteredFactures = [];

  late Model _model;
  User? user = User.fromNullVallue();

  TextEditingController searchController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController secondDate = TextEditingController();

  bool isFiltering = false;
  bool isLoading = true;

  DateTime? pickedDate;
  DateTime? pickedSecondDate;
  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _dataProvider = Provider.of<DataProvider>(context, listen: false);

    _model = Model();
    _model.addObservateur(this);
    user = await User.loadFromPrefs();
    _refreshFactureNonRegler();
  }

  _refreshFactureNonRegler() {
    setState(() {
      isLoading = true;
    });
    _model.selectionFactureUserForEvent(this, user!.telephone.toString());
  }

  Future onRefresh() async {
    _refreshFactureNonRegler();
    setState(() {});
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    searchController.dispose();
    secondDate.dispose();
    dateController.dispose();
  }

  void filterFactures(String searchText) {
    setState(() {
      filteredFactures = _dataProvider.factureForEvent
          .where((facture) =>
              facture.numero.toLowerCase().contains(searchText.toLowerCase()) ||
              facture.client_telephone
                  .toLowerCase()
                  .contains(searchText.toLowerCase()) ||
              facture.prenom_nom
                  .toLowerCase()
                  .contains(searchText.toLowerCase()))
          .toList();
    });
  }

  void _filterFacturesByDate(DateTime startDate, DateTime endDate) {
    setState(() {
      filteredFactures = _dataProvider.factureForEvent.where((facture) {
        DateTime factureDate = facture.original_date;
        return factureDate.isAtSameMomentAs(startDate) ||
            factureDate.isAtSameMomentAs(endDate) ||
            (factureDate.isAfter(startDate) || factureDate.isBefore(endDate));
      }).toList();
      setState(() {
        isFiltering = true;
      });
    });
  }

  pickDate() async {
    pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.parse('2023-11-01'),
      lastDate: DateTime.now().add(
        const Duration(
          days: 730,
        ),
      ),
    );

    if (pickedDate != null) {
      setState(() {
        dateController.text = DateFormat("yyyy-MM-dd").format(pickedDate!);
      });
    }
  }

  pickSecondDate() async {
    pickedSecondDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.parse('2023-11-01'),
      lastDate: DateTime.now().add(
        const Duration(
          days: 730,
        ),
      ),
    );

    if (pickedDate != null) {
      setState(() {
        secondDate.text = DateFormat("yyyy-MM-dd").format(pickedSecondDate!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
        smallBuilder: (context, child) => child!,
        mediumBuilder: (context, child) => child!,
        largeBuilder: (context, child) {
          return const MesFacturesForEventLargeScreen();
        },
        child: Scaffold(
          body: isLoading
              ? Center(
                  child:
                      CircularProgressIndicator(color: MyStyle.cambridgeBlue),
                )
              : _dataProvider.factureForEvent.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 10),
                      child: Column(
                        children: [
                          const SizedBox(height: 50),
                          Align(
                            alignment: Alignment.topLeft,
                            child: IconButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: const Icon(Icons.arrow_back, size: 30.0),
                            ),
                          ),
                          const SizedBox(height: 300),
                          Center(
                            child: Text(
                              "Aucune Facture pour le moment",
                              style: MyStyle.isEmptyList,
                            ),
                          ),
                        ],
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: onRefresh,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 20),
                        child: Column(
                          children: [
                            SizedBox(
                              height: MediaQuery.of(context).size.height / 100,
                            ),
                            Align(
                              alignment: Alignment.topLeft,
                              child: IconButton(
                                icon: const Icon(
                                  Icons.arrow_back,
                                  size: 36,
                                ),
                                onPressed: () {
                                  FocusScope.of(context).unfocus();
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            _dataProvider.factureForEvent.isNotEmpty
                                ? Container(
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
                                        filterFactures(text);
                                      },
                                      controller: searchController,
                                      keyboardType: TextInputType.text,
                                      decoration: InputDecoration(
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          borderSide: BorderSide(
                                              width: 1,
                                              color: MyStyle.cambridgeBlue),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          borderSide:
                                              const BorderSide(width: 1),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          borderSide: const BorderSide(
                                              width: 1, color: Colors.red),
                                        ),
                                        labelStyle:
                                            TextStyle(color: MyStyle.night),
                                        focusColor: MyStyle.cambridgeBlue,
                                        hintText: "Nom , Tél , N° fact",
                                        suffixIcon: Container(
                                          margin:
                                              const EdgeInsets.only(right: 10),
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
                                  )
                                : const SizedBox.shrink(),
                            const SizedBox(
                              height: 10,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 2),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    flex: 2,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 2),
                                      child: SizedBox(
                                        height: 40,
                                        child: TextFormField(
                                          readOnly: true,
                                          validator: (value) {
                                            if (value!.isEmpty) {
                                              return 'choisissez la date de début';
                                            }
                                            return null;
                                          },
                                          controller: dateController,
                                          decoration: InputDecoration(
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              borderSide: BorderSide(
                                                  width: 0,
                                                  color: MyStyle.cambridgeBlue),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              borderSide: BorderSide(
                                                  width: 0,
                                                  color: MyStyle.cambridgeBlue),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              borderSide: const BorderSide(
                                                  width: 0, color: Colors.red),
                                            ),
                                            labelText: "Du",
                                            labelStyle:
                                                TextStyle(color: MyStyle.night),
                                            focusColor: MyStyle.cambridgeBlue,
                                          ),
                                          onTap: () {
                                            pickDate();
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                  Flexible(
                                    flex: 2,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 2),
                                      child: SizedBox(
                                        height: 40,
                                        child: TextFormField(
                                          readOnly: true,
                                          validator: (value) {
                                            if (value!.isEmpty) {
                                              return 'choisissez la date de fin';
                                            }
                                            return null;
                                          },
                                          controller: secondDate,
                                          decoration: InputDecoration(
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              borderSide: BorderSide(
                                                  width: 0,
                                                  color: MyStyle.cambridgeBlue),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              borderSide: BorderSide(
                                                  width: 0,
                                                  color: MyStyle.cambridgeBlue),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              borderSide: const BorderSide(
                                                  width: 0, color: Colors.red),
                                            ),
                                            labelText: "Au",
                                            labelStyle:
                                                TextStyle(color: MyStyle.night),
                                            focusColor: MyStyle.cambridgeBlue,
                                          ),
                                          onTap: () {
                                            pickSecondDate();
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (!isFiltering)
                                    Flexible(
                                      flex: 1,
                                      child: InkWell(
                                        onTap: () {
                                          if (dateController.text.isNotEmpty &&
                                              secondDate.text.isNotEmpty) {
                                            DateTime startDate = DateTime.parse(
                                                dateController.text);
                                            DateTime endDate =
                                                DateTime.parse(secondDate.text);
                                            _filterFacturesByDate(
                                                startDate, endDate);
                                          }
                                        },
                                        child: Container(
                                          width: 70,
                                          height: 40,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              color: MyStyle.cambridgeBlue),
                                          child: const Center(
                                            child: Icon(
                                              Icons.check,
                                              color: Colors.white,
                                              size: 32,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  if (isFiltering)
                                    IconButton(
                                      onPressed: () {
                                        // Réinitialiser les dates et le filtrage
                                        setState(() {
                                          dateController.clear();
                                          secondDate.clear();
                                          filteredFactures =
                                              _dataProvider.factureForEvent;
                                          isFiltering = false;
                                        });
                                      },
                                      icon: const Icon(Icons.close),
                                    ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: ListView.builder(
                                itemCount: filteredFactures.length,
                                itemBuilder: (_, index) {
                                  Facture facture = filteredFactures[index];

                                  return InkWell(
                                    onTap: () {
                                      Navigator.pushNamed(
                                        context,
                                        DetailsFactureEvent.routeName,
                                        arguments: {
                                          'facture': facture,
                                        },
                                      );
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(5),
                                      child: FactureItem(
                                        facture: facture,
                                        basePah: basePah,
                                        isEntrepriseFacture: false,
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
        ));
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_FACTURE_USER_EVENT_API":
        List<Facture> facturesEntreprises = [];
        setState(() {
          for (var element in responseData) {
            Facture fac = Facture.fromJson(element);
            facturesEntreprises.add(fac);
          }
          _dataProvider.setFactureForEvent(facturesEntreprises);
          filteredFactures = _dataProvider.factureForEvent;
        });

        break;

      default:
        // Case non gérée
        break;
    }

    setState(() {
      isLoading = false;
    });
  }
}
