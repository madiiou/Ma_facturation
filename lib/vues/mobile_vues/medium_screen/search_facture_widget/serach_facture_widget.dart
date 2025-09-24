import 'package:flutter/material.dart';

//import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../../engine/entite/Physical/facture.dart';
import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../engine/interface/Observateur.dart';
import '../../../../../model/Model.dart';

import '../../../../../providers/data_provider.dart';

import '../../../../utils/my_style.dart';
import '../facture/widgets/facture_item.dart';
import '../facture_for_event/widgets/details_facture_event.dart';

class SerachFactureWidget extends StatefulWidget {
  static String routeName = "/search_facture_widget";

  const SerachFactureWidget({super.key});
  @override
  _SerachFactureWidgetState createState() => _SerachFactureWidgetState();
}

String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

class _SerachFactureWidgetState extends State<SerachFactureWidget>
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
  bool isSearchClicked = false;

  int etat = 0, entrepriseId = 0;

  DateTime? pickedDate;
  DateTime? pickedSecondDate;

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    etat = args['etat'];
    entrepriseId = args['entrepriseId'];
  }

  _afterInit() async {
    _dataProvider = Provider.of<DataProvider>(context, listen: false);

    _model = Model();
    _model.addObservateur(this);
    user = await User.loadFromPrefs();
  }

  _searchFacture() {
    setState(() {
      isLoading = true;
      isSearchClicked = true;
    });
    _model.searchFactureOnDb(
      obs: this,
      searchText: searchController.text,
      etat: etat.toString(),
      entrepriseId: entrepriseId.toString(),
      userPhone: user!.telephone.toString(),
    );
  }

  @override
  void dispose() {
    super.dispose();
    searchController.dispose();
    secondDate.dispose();
    dateController.dispose();
  }

  /*void _filterFacturesByDate(DateTime startDate, DateTime endDate) {
    setState(
      () {
        filteredFactures = _dataProvider.searchedFacture.where((facture) {
          DateTime factureDate = facture.original_date;
          return factureDate.isAtSameMomentAs(startDate) ||
              factureDate.isAtSameMomentAs(endDate) ||
              (factureDate.isAfter(startDate) || factureDate.isBefore(endDate));
        }).toList();
        setState(() {
          isFiltering = true;
        });
      },
    );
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
  }*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            size: 36,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 20,
        ),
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
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: TextFormField(
                onChanged: (text) {},
                onFieldSubmitted: (value) {
                  _searchFacture();
                },
                controller: searchController,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(width: 1),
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
                  hintText: "Recherchez",
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            /*Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                flex: 2,
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 2),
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
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 2),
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
                                        DateTime startDate =
                                            DateTime.parse(dateController.text);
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
                                Flexible(
                                  flex: 1,
                                  child: IconButton(
                                    onPressed: () {
                                      // Réinitialiser les dates et le filtrage
                                      setState(() {
                                        dateController.clear();
                                        secondDate.clear();
                                        filteredFactures =
                                            _dataProvider.searchedFacture;
                                        isFiltering = false;
                                      });
                                    },
                                    icon: const Icon(Icons.close),
                                  ),
                                ),
                            ],
                          ),
                        ),*/

            if (isSearchClicked && _dataProvider.searchedFacture.isEmpty) ...{
              const Align(
                alignment: Alignment.center,
                child: Text("Aucune Correspondance Trouvé"),
              )
            } else if (isSearchClicked && isLoading) ...{
              Align(
                alignment: Alignment.center,
                child: CircularProgressIndicator(
                  color: MyStyle.night,
                ),
              )
            } else ...{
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
                            'fromEntreprise': "fromEntreprise",
                          },
                        )
                            /*.then((result) {
                                    _refreshFactureForEvent();
                                  })*/
                            ;
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(5),
                        child: FactureItem(
                          facture: facture,
                          basePah: basePah,
                        ),
                      ),
                    );
                  },
                ),
              ),
            }
          ],
        ),
      ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SEARCH_FACTURE_ON_DB":
        List<Facture> facturesEntreprises = [];
        setState(() {
          for (var element in responseData) {
            Facture fac = Facture.fromJson(element);
            facturesEntreprises.add(fac);
          }
          _dataProvider.setSearchedFacture(facturesEntreprises);
          filteredFactures = _dataProvider.searchedFacture;
          setState(() {
            isLoading = false;
          });
        });

        break;

      default:
        // Case non gérée
        break;
    }
  }
}
