import 'package:flutter/material.dart';
import 'package:flutter_adaptive_layout/flutter_adaptive_layout.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../../engine/entite/Physical/facture.dart';
import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../engine/interface/Observateur.dart';
import '../../../../../model/Model.dart';

import '../../../../../providers/data_provider.dart';

import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';
import '../../large_screen/facture_supprime_large_screen/facture_supprime_large_screen.dart';
import '../../small_screen/facture_supprime_small_screen/facture_supprime_small_screen.dart';
import '../details_facture/details_facture.dart';

import 'widgets/facture_supprime_item.dart';

class FactureSupprime extends StatefulWidget {
  static String routeName = "/facture_supprime_widgets";

  const FactureSupprime({super.key});
  @override
  _FactureSupprimeState createState() => _FactureSupprimeState();
}

String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

class _FactureSupprimeState extends State<FactureSupprime>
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
  Set<String> selectedFactures = {}; // Stocke les factures sélectionnées
  bool isSelectionMode = false; // Mode sélection activé ?

  DateTime? pickedDate;
  DateTime? pickedSecondDate;
  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _deleteOrRestoreFacure({
    bool isDelete = true,
  }) async {
    bool globalResponse = true;
    bool response = true;

    for (var item in _dataProvider.factureForEvent
        .where((facture) => selectedFactures.contains(facture.numero))) {
      if (isDelete) {
        response = await _model.deleteFacture(
          this,
          item.id.toString(),
          item.commande_id.toString(),
        );
      } else {
        response = await _model.restoreFacture(
          this,
          item.id.toString(),
          item.commande_id.toString(),
        );
      }

      if (response == false) {
        globalResponse = false;
      }
    }

    if (globalResponse) {
      showScaffoldMessage(
        // ignore: use_build_context_synchronously
        context,
        isDelete
            ? "Facture(s) supprimée(s) définitivement"
            : "Facture(s) restorée(s) ",
        const Icon(
          Icons.check,
          color: Colors.white,
        ),
        MyStyle.cambridgeBlue,
      );

      setState(() {
        _refreshFactureForEvent();
      });
    } else {
      showScaffoldMessage(
        // ignore: use_build_context_synchronously
        context,
        isDelete
            ? "Erreur lors de la suppression "
            : "Erreur lors de la restoration ",

        const Icon(
          Icons.close,
          color: Colors.white,
        ),
        Colors.redAccent,
      );
    }
  }

  _afterInit() async {
    _dataProvider = Provider.of<DataProvider>(context, listen: false);

    _model = Model();
    _model.addObservateur(this);
    user = await User.loadFromPrefs();
    _refreshFactureForEvent();
  }

  _refreshFactureForEvent() {
    setState(() {
      isLoading = true;
    });
    _model.selectionFactureSupprimeEntreprise(
        this, user!.entreprise_id.toString());
  }

  Future onRefresh() async {
    _refreshFactureForEvent();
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

  void toggleSelection(Facture facture) {
    setState(() {
      if (isSelectionMode) {
        if (selectedFactures.contains(facture.numero)) {
          selectedFactures.remove(facture.numero);
          if (selectedFactures.isEmpty) {
            isSelectionMode = false;
          }
        } else {
          selectedFactures.add(facture.numero);
        }
      } else {
        selectedFactures.add(facture.numero);
        isSelectionMode = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
        smallBuilder: (context, child) => FactureSupprimeSmallScreen(),
        mediumBuilder: (context, child) => child!,
        largeBuilder: (context, child) {
          return FactureSupprimeLargeScreen();
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back,
                size: MediaQuery.of(context).size.width * 0.055,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            centerTitle: true,
            title: Text(
              "Corbeille",
              style: TextStyle(
                  color: MyStyle.night,
                  fontWeight: FontWeight.bold,
                  fontSize: MediaQuery.of(context).size.width * 0.045),
            ),
            actions: isSelectionMode
                ? [
                    IconButton(
                      onPressed: () {
                        _deleteOrRestoreFacure(isDelete: true);
                      },
                      icon: Icon(
                        FontAwesomeIcons.trash,
                        color: MyStyle.night,
                        size: MediaQuery.of(context).size.width * 0.045,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        _deleteOrRestoreFacure(isDelete: false);
                      },
                      icon: Icon(
                        FontAwesomeIcons.rotateLeft,
                        color: MyStyle.night,
                        size: MediaQuery.of(context).size.width * 0.045,
                      ),
                    ),
                  ]
                : [],
          ),
          body: isLoading
              ? Center(
                  child: CircularProgressIndicator(
                    color: MyStyle.cambridgeBlue,
                  ),
                )
              : _dataProvider.factureForEvent.isEmpty
                  ? Center(
                      child: Text(
                        "Aucune Facture dans la corbeille pour le moment",
                        style: MyStyle.isEmptyList,
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: onRefresh,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 20,
                        ),
                        child: Column(
                          children: [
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
                                          borderSide:
                                              const BorderSide(width: 1),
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
                                        hintText: "Nom , Tél , N° facture,",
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
                                  const SizedBox(
                                    height: 5,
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
                                    Flexible(
                                      flex: 1,
                                      child: IconButton(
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
                                    ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: ListView.builder(
                                itemCount: filteredFactures.length,
                                itemBuilder: (_, index) {
                                  Facture facture = filteredFactures[index];

                                  return GestureDetector(
                                    onTap: () {
                                      if (isSelectionMode) {
                                        toggleSelection(facture);
                                      } else {
                                        Navigator.pushNamed(
                                          context,
                                          DetailsFacture.routeName,
                                          arguments: {
                                            'facture': facture,
                                            'fromEntreprise': "fromEntreprise",
                                          },
                                        ).then((result) {
                                          _refreshFactureForEvent();
                                        });
                                      }
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(5),
                                      child: FactureSupprimeItem(
                                        facture: facture,
                                        basePah: basePah,
                                        isSelected: selectedFactures
                                            .contains(facture.numero),
                                        onSelect: () =>
                                            toggleSelection(facture),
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
      case "tag_SELECT_FACTURE_SUPPRIME_ENTREPRISE":
        List<Facture> facturesEntreprises = [];
        setState(() {
          for (var element in responseData) {
            Facture fac = Facture.fromJson(element);
            facturesEntreprises.add(fac);
          }
          _dataProvider.setFactureForEvent(facturesEntreprises);
          filteredFactures = _dataProvider.factureForEvent;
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
