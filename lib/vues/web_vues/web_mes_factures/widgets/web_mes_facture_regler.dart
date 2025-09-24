import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:winnastock/vues/web_vues/web_details_facture/web_details_facture.dart';
import 'package:winnastock/vues/web_vues/web_facture/widgets/web_facture_item.dart';

import '../../../../../engine/entite/Physical/facture.dart';
import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../engine/interface/Observateur.dart';
import '../../../../../model/Model.dart';

import '../../../../../providers/data_provider.dart';

import '../../../../../utils/my_style.dart';

class WebMesFactureRegler extends StatefulWidget {
  static String routeName = "/web_mes_facture_regler";

  const WebMesFactureRegler({super.key});
  @override
  _WebMesFactureReglerState createState() => _WebMesFactureReglerState();
}

class _WebMesFactureReglerState extends State<WebMesFactureRegler>
    implements Observateur {
  late DataProvider _dataProvider;
  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

  late Model _model;
  User? user = User.fromNullVallue();
  List<Facture> filteredFactures = [];
  TextEditingController searchController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController secondDate = TextEditingController();

  DateTime? pickedDate;
  DateTime? pickedSecondDate;

  bool isLoading = true;
  bool isFiltering = false;

  int paginationActiveIndex = 0;
  int totalPage = 0;
  bool isPaginationLoading = true;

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
    _refreshFactureRegler();
  }

  _refreshFactureRegler() {
    _model.selectionFactureReglerUser(
      obs: this,
      telephone: user!.telephone,
      index: (paginationActiveIndex + 1).toString(),
      isOnMobile: "0",
    );

    _model.selectPaginationLength(
      this,
      "0",
      "1",
      user!.telephone.toString(),
    );
    setState(() {
      isLoading = true;
    });
  }

  Future onRefresh() async {
    _refreshFactureRegler();
    setState(() {});
  }

  void filterFactures(String searchText) {
    setState(() {
      filteredFactures = _dataProvider.mesFactureRegler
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
      filteredFactures = _dataProvider.mesFactureRegler.where((facture) {
        DateTime factureDate = facture.original_date;
        return factureDate.isAtSameMomentAs(startDate) ||
            factureDate.isAtSameMomentAs(endDate) ||
            (factureDate.isAfter(startDate) || factureDate.isBefore(endDate));
      }).toList();

      isFiltering = true;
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
    return isLoading
        ? Center(
            child: CircularProgressIndicator(
              color: MyStyle.cambridgeBlue,
            ),
          )
        : _dataProvider.mesFactureRegler.isEmpty
            ? const Center(
                child: Text("Aucune facture pour le moment"),
              )
            : RefreshIndicator(
                onRefresh: onRefresh,
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 50),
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
                                hintText: "Nom ,Tél , N° facture",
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
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                      width: 120,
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
                                            _dataProvider.mesFactureRegler;
                                        isFiltering = false;
                                      });
                                    },
                                    icon: const Icon(Icons.close),
                                  ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                children: List.generate(
                                  filteredFactures.length + 1,
                                  (index) {
                                    if (index == filteredFactures.length) {
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          if (paginationActiveIndex > 0) ...{
                                            TextButton(
                                              onPressed: () {
                                                paginationActiveIndex--;
                                                _refreshFactureRegler();
                                              },
                                              child: Text(
                                                "Précedent",
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.025,
                                                ),
                                              ),
                                            ),
                                          },
                                          const SizedBox(
                                            width: 20,
                                          ),
                                          if (paginationActiveIndex <
                                              totalPage - 1) ...{
                                            ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: MyStyle.night,
                                              ),
                                              onPressed: () {
                                                paginationActiveIndex++;
                                                _refreshFactureRegler();
                                              },
                                              child: Text(
                                                "Suivant",
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.025,
                                                ),
                                              ),
                                            )
                                          },
                                        ],
                                      );
                                    }

                                    if (index < filteredFactures.length) {
                                      Facture facture = filteredFactures[index];
                                      return InkWell(
                                        onTap: () {
                                          Navigator.pushNamed(
                                            context,
                                            WebDetailsFacture.routeName,
                                            arguments: {
                                              'facture': facture,
                                              'fromEntreprise':
                                                  "fromEntreprise",
                                            },
                                          );
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.all(5),
                                          child: WebFactureItem(
                                            facture: facture,
                                            basePah: basePah,
                                          ),
                                        ),
                                      );
                                    }

                                    return const SizedBox.shrink();
                                  },
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_FACTURE_REGLER_USER_API":
        List<Facture> facturesClient = [];
        for (var element in responseData) {
          Facture fac = Facture.fromJson(element);
          facturesClient.add(fac);
        }

        _dataProvider.setMesFactureRegler(facturesClient);

        filteredFactures = _dataProvider.mesFactureRegler;

        break;

      case "tag_SELECT_PAGINATION_LENGTH":
        totalPage =
            int.tryParse(responseData[0]["total_pages"]?.toString() ?? "0") ??
                0;

        setState(() {
          isPaginationLoading = false;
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
