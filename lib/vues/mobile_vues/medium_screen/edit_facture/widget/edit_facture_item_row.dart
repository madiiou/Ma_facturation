import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:winnastock/providers/data_provider.dart'; // Importez votre DataProvider
import '../../../../../engine/entite/Physical/item_row.dart';
import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../engine/interface/Observateur.dart';
import '../../../../../model/Model.dart';
import '../../../../../utils/app_message.dart';
import '../../../../../utils/changeableCustomTextfieldColumn.dart';
import '../../../../../utils/my_style.dart';
import '../../../../../utils/searchable_text_field.dart';
import '../edit_facture.dart';

class EditFactureItemRow extends StatefulWidget {
  static String routeName = "/edit_facture_item_row";

  EditFactureItemRow({super.key});

  final List<String> mesText = ["", "", "", "", "", ""];

  void setMesText(String des, String prix, String qt, String totale,
      String methode, String designation) {
    mesText[0] = des;
    mesText[1] = prix;
    mesText[2] = qt;
    mesText[3] = totale;
    mesText[4] = methode;
    mesText[5] = designation;
  }

  void setMethode(String methode) {
    mesText[4] = methode;
  }

  @override
  State<EditFactureItemRow> createState() => _EditFactureItemRowState();
}

class _EditFactureItemRowState extends State<EditFactureItemRow>
    implements Observateur {
  late ItemRow myItemRow;
  late int _index; // Index de l'élément à modifier

  bool isFilled = false;

  List<ItemRow> items = [];
  List<String> methodesItems = ["Pièce", "douzaine", "carton"];
  ItemRow? returnedItem;
  late Model _model;
  String id = "0";

  int mpcId = 0, mtpID = 0;
  String produitId = "0";
  User? user = User.fromNullVallue();

  bool isSecondTypeAheadReadOnly = false;
  bool isFirstTypeAhedSelected = false;
  late int maxQuantityAvailable;

  TextEditingController designationController = TextEditingController();
  TextEditingController methodeController = TextEditingController();
  TextEditingController prixController = TextEditingController();
  TextEditingController quantiteController = TextEditingController();
  TextEditingController totaleController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    myItemRow = args['item'];
    _index = args['index']; // Récupérer l'index de l'élément

    _model = Model();
    _model.addObservateur(this);

    _afterInit();
  }

  clearEntries() {
    designationController.clear();
    methodeController.clear();
    prixController.clear();
    quantiteController.clear();
    totaleController.clear();
    setState(() {
      isSecondTypeAheadReadOnly = false;
    });
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);

    user = await User.loadFromPrefs();

    _model.SelectionProduitMethode(this, user!.entreprise_id.toString());
    fillTextfield();
    setState(() {
      isFilled = true;
    });
  }

  fillTextfield() {
    if (!isFilled) {
      designationController.text = myItemRow.designation;
      methodeController.text = myItemRow.methode;
      prixController.text = myItemRow.prix.toString();
      quantiteController.text = myItemRow.quantite.toString();
      totaleController.text = myItemRow.totale.toString();
      mpcId = myItemRow.id;
      mtpID = myItemRow.mtp_id;
    }
  }

  _caluclateTotale() {
    var prix = double.parse(prixController.text);
    var quantite = int.parse(quantiteController.text);

    double totale = prix * quantite;
    totaleController.text = totale.toString();
  }

  insertItemRow(BuildContext context) async {
    if (designationController.text.isNotEmpty) {
      if (formKey.currentState!.validate()) {
        if (returnedItem != null) {
          if (isFirstTypeAhedSelected &&
              maxQuantityAvailable < int.parse(quantiteController.text)) {
            showScaffoldMessage(
              context,
              "Quantité restante pour ce produit : $maxQuantityAvailable",
              const Icon(
                Icons.error,
                color: Colors.white,
              ),
              MyStyle.onyx,
            );

            return;
          }

          // Mettre à jour l'élément dans le Provider
          final dataProvider =
              Provider.of<DataProvider>(context, listen: false);

          dataProvider.updateItem(_index, returnedItem!);
          dataProvider.udateItemIDs(_index, mtpID, mpcId);

          Navigator.pushNamed(
            context,
            EditFacture.routeName,
          );
        }
      }
    } else {
      showScaffoldMessage(
        context,
        "Vous devez remplir tout les champs",
        const Icon(
          Icons.error,
          color: Colors.white,
        ),
        MyStyle.onyx,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const SizedBox(
                  height: 30,
                ),
                Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      size: 34,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
                const SizedBox(
                  height: 25,
                ),
                if (!myItemRow.inStock) ...{
                  ChangeableCustomTextfieldColum(
                    title: "Total",
                    hintText: "Désignation du produit",
                    controller: designationController,
                    keyboardType: TextInputType.text,
                    onChanged: (value) {
                      widget.setMesText(
                        id,
                        prixController.text,
                        quantiteController.text,
                        value.toString(),
                        methodeController.text,
                        designationController.text,
                      );
                      returnedItem = ItemRow.fromConfirmInvoice(
                        designation: widget.mesText[5],
                        methode: widget.mesText[4],
                        prix: double.parse(widget.mesText[1]),
                        quantite: int.parse(widget.mesText[2]),
                        totale: double.parse(widget.mesText[3]),
                        mtp_id: mtpID,
                        inStock: myItemRow.inStock,
                        id: mpcId,
                        isForModification: true,
                      );
                    },
                  ),
                } else ...{
                  CustomSearchableDropDownField(
                    items: items
                        .where(
                            (item) => item.designation == myItemRow.designation)
                        .map((item) => '${item.designation} (${item.methode})')
                        .toList(),
                    title: "Désignation du produit",
                    hintText: "",
                    dropdownSearchFieldController: designationController,
                    onSuggestionSelected: (value) {
                      String designationValue =
                          value.split(' (')[0]; // Récupère la designation
                      String methodValue = value.split('(')[1].split(
                          ')')[0]; // Récupère la méthode entre parenthèses

                      ItemRow suggestion = items.firstWhere(
                        (item) =>
                            item.designation == designationValue &&
                            item.methode == methodValue,
                      );

                      methodeController.text = suggestion.methode;
                      //quantiteController.text = suggestion.quantite.toString();
                      prixController.text = suggestion.prix.toString();
                      totaleController.text = suggestion.totale.toString();
                      designationController.text = suggestion.designation;

                      id = suggestion.mtp_id.toString();

                      maxQuantityAvailable = suggestion.quantityRestante;

                      _caluclateTotale();
                      widget.setMesText(
                        id,
                        prixController.text,
                        quantiteController.text,
                        totaleController.text,
                        methodeController.text,
                        designationController.text,
                      );
                      returnedItem = ItemRow.fromConfirmInvoice(
                        designation: widget.mesText[5],
                        methode: widget.mesText[4],
                        prix: double.parse(widget.mesText[1]),
                        quantite: int.parse(widget.mesText[2]),
                        totale: double.parse(widget.mesText[3]),
                        mtp_id: suggestion.mtp_id,
                        inStock: myItemRow.inStock,
                        isForModification: true,
                        id: mpcId,
                      );
                    },
                    onSuggestionsBoxToggle: (bool isSuggestionBoxOpen) {
                      if (!isSuggestionBoxOpen &&
                          isFirstTypeAhedSelected == true) {
                        setState(() {
                          isSecondTypeAheadReadOnly = true;
                        });
                      }
                    },
                  ),
                },
                if (!myItemRow.inStock) ...{
                  CustomSearchableDropDownField(
                    items: methodesItems.map((item) => item).toList(),
                    title: "Unité de distribution(U.D)",
                    hintText: "",
                    dropdownSearchFieldController: methodeController,
                    onSuggestionSelected: (value) {
                      methodeController.text = value;

                      widget.setMesText(
                        id,
                        prixController.text,
                        quantiteController.text,
                        totaleController.text,
                        methodeController.text,
                        designationController.text,
                        //produitId,
                      );
                      _caluclateTotale();
                      returnedItem = ItemRow.fromConfirmInvoice(
                        designation: widget.mesText[5],
                        methode: widget.mesText[4],
                        prix: double.parse(widget.mesText[1]),
                        quantite: int.parse(widget.mesText[2]),
                        totale: double.parse(widget.mesText[3]),
                        mtp_id: mtpID,
                        produit_id: int.parse(
                          widget.mesText[6],
                        ),
                        inStock: myItemRow.inStock,
                        isForModification: true,
                        id: mpcId,
                      );
                    },
                  ),
                } else ...{
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(left: 10),
                        child: Text(
                          "U.D",
                          style: TextStyle(
                            color: MyStyle.night,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: TextFormField(
                          readOnly: true,
                          controller: methodeController,
                          decoration: InputDecoration(
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: const BorderSide(
                                width: 1,
                                color: Colors.black,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                width: 1,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                },
                ChangeableCustomTextfieldColum(
                  title: "Prix",
                  hintText: "",
                  controller: prixController,
                  onChanged: (value) {
                    _caluclateTotale();
                    widget.setMesText(
                      id,
                      value.toString(),
                      quantiteController.text,
                      totaleController.text,
                      methodeController.text,
                      designationController.text,
                    );
                    returnedItem = ItemRow.fromConfirmInvoice(
                      designation: widget.mesText[5],
                      methode: widget.mesText[4],
                      prix: double.parse(widget.mesText[1]),
                      quantite: int.parse(widget.mesText[2]),
                      totale: double.parse(widget.mesText[3]),
                      mtp_id: mtpID,
                      inStock: myItemRow.inStock,
                      isForModification: true,
                      id: mpcId,
                    );
                  },
                ),
                ChangeableCustomTextfieldColum(
                  title: "Quantité",
                  hintText: "",
                  controller: quantiteController,
                  onChanged: (value) {
                    _caluclateTotale();
                    widget.setMesText(
                      id,
                      prixController.text,
                      value.toString(),
                      totaleController.text,
                      methodeController.text,
                      designationController.text,
                    );
                    returnedItem = ItemRow.fromConfirmInvoice(
                      designation: widget.mesText[5],
                      methode: widget.mesText[4],
                      prix: double.parse(widget.mesText[1]),
                      quantite: int.parse(widget.mesText[2]),
                      totale: double.parse(widget.mesText[3]),
                      mtp_id: mtpID,
                      inStock: myItemRow.inStock,
                      isForModification: true,
                      id: mpcId,
                    );
                  },
                ),
                ChangeableCustomTextfieldColum(
                  title: "Total",
                  hintText: "",
                  controller: totaleController,
                  onChanged: (value) {
                    widget.setMesText(
                      id,
                      prixController.text,
                      quantiteController.text,
                      value.toString(),
                      methodeController.text,
                      designationController.text,
                    );
                    returnedItem = ItemRow.fromConfirmInvoice(
                      designation: widget.mesText[5],
                      methode: widget.mesText[4],
                      prix: double.parse(widget.mesText[1]),
                      quantite: int.parse(widget.mesText[2]),
                      totale: double.parse(widget.mesText[3]),
                      mtp_id: mtpID,
                      inStock: myItemRow.inStock,
                      isForModification: true,
                      id: mpcId,
                    );
                  },
                ),
                const SizedBox(
                  height: 40,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          clearEntries();
                        },
                        child: Container(
                          height: 45,
                          width: 45,
                          decoration: BoxDecoration(
                            color: MyStyle.cambridgeBlue,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.cancel,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          insertItemRow(context);
                        },
                        child: Container(
                          height: 45,
                          width: 160,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: MyStyle.night,
                          ),
                          child: const Center(
                            child: Text(
                              "Valider",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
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
      case "tag_SELECTION_PRODUIT_METHODE_API":
        for (var element in responseData) {
          String designation = element["produit_designation"] ?? "";
          String methode = element["methode_fourniture"] ?? "";
          double prix =
              double.tryParse(element["methode_produit_prix"] ?? "0.0") ?? 0.0;

          int mtpId = int.tryParse(element["methode_produit_id"] ?? "0") ?? 0;
          int mfId =
              int.tryParse(element["methode_fournitures_id"] ?? "0") ?? 0;
          int produitId = int.tryParse(element["produit_id"] ?? "0") ?? 0;
          int quantityRestante =
              int.tryParse(element["quantity_restante"] ?? "0") ?? 0;

          ItemRow item = ItemRow.forUpdateBugs(
            designation: designation,
            methode: methode,
            prix: prix,
            mtp_id: mtpId,
            mf_id: mfId,
            produit_id: produitId,
            quantityRestante: quantityRestante,
          );
          items.add(item);
        }

        setState(() {});

        break;
      default:
        // Case non gérée
        break;
    }
  }
}
