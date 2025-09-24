import 'package:flutter/material.dart';
import '../../../../engine/entite/Physical/evenement.dart';
import '../../../../engine/entite/Physical/item_row.dart';
import '../../../../engine/entite/Physical/produit.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';
import '../confirm_event_facture/confirm_event_facture.dart';
import 'widgets/show_item.dart';

class ShowEventItem extends StatefulWidget {
  const ShowEventItem({super.key});

  static String routeName = "/show_event_item";

  @override
  State<ShowEventItem> createState() => _ShowEventItemState();
}

class _ShowEventItemState extends State<ShowEventItem> implements Observateur {
  Evenement? evenement;
  late Model _model;
  List<String> values = [];
  List<Produit> produits = [];
  List<ItemRow> params = [];
  List<ItemRow> itemsRows = [];
  String? fromHome;
  bool isLoading = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    params.clear();
    itemsRows.clear();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    Map<String, dynamic>? arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (arguments != null) {
      evenement = arguments["evenement"];
      fromHome = arguments["fromHome"];
    }

    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    _model.selectionEventProduct(this, evenement!.id.toString());
  }

  List<ItemRow> filterAndAdjustItemsByQuantity() {
    return params.where((item) => item.quantite > 0).toList();
  }

  void initItemsRows() {
    itemsRows = produits.map((produit) {
      String initialMethod = produit.methodesFournitures[0];

      return ItemRow.fromConfirmInvoice(
        designation: produit.designation,
        methode: initialMethod,
        prix: produit.methodePrices[0],
        quantite: 0,
        totale: 0,
        mtp_id: produit.methodesProduitIds[0],
      );
    }).toList();
  }

  void initValues() {
    for (var item in produits) {
      values.add(item.methodesFournitures[0]);
    }
  }

  void addQuantity(int index) {
    setState(() {});
    Produit prod = produits[index];

    int existingIndex =
        params.indexWhere((itemRow) => itemRow.designation == prod.designation);

    if (existingIndex != -1) {
      itemsRows[index].quantite++;
      params[existingIndex].quantite++;

      params[existingIndex].totale =
          params[existingIndex].quantite * params[existingIndex].prix;
    } else {
      itemsRows[index].quantite++;

      params.add(itemsRows[index]);
    }
  }

  void removeQuantity(int index) {
    setState(() {});
    Produit prod = produits[index];

    int existingIndex =
        params.indexWhere((itemRow) => itemRow.designation == prod.designation);

    if (existingIndex != -1) {
      if (itemsRows[index].quantite > 0) {
        --itemsRows[index].quantite;
        --params[existingIndex].quantite;
        params[existingIndex].totale =
            params[existingIndex].quantite * params[existingIndex].prix;
      }
    } else {
      itemsRows[index].quantite = 1;
      params.add(itemsRows[index]);
    }

    setState(() {});
  }

  void updateItemRow(int index, String selectedValue) {
    int selectedIndex =
        produits[index].methodesFournitures.indexOf(selectedValue);
    Produit prod = produits[index];

    double price =
        selectedIndex != -1 ? prod.methodePrices[selectedIndex] : prod.prix;
    setState(() {
      itemsRows[index] = ItemRow.fromConfirmInvoice(
        designation: prod.designation,
        methode: selectedValue,
        prix: price,
        quantite: 0,
        totale: price * 0,
        mtp_id: prod.methodesProduitIds[selectedIndex],
      );

      int existingIndex = params
          .indexWhere((itemRow) => itemRow.designation == prod.designation);

      if (existingIndex != -1) {
        params[existingIndex] = itemsRows[index];
      } else {
        params.add(itemsRows[index]);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Padding(
          padding: MediaQuery.of(context).size.height >= 1000
              ? const EdgeInsets.symmetric(horizontal: 50, vertical: 35)
              : const EdgeInsets.all(15),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back, size: 36),
                  ),
                  Text(
                    "Détails d'un événement",
                    style: TextStyle(
                      color: MyStyle.night,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(),
                ],
              ),
              Expanded(
                child: isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                            color: MyStyle.cambridgeBlue),
                      )
                    : ListView.builder(
                        itemCount: produits.length,
                        itemBuilder: (context, index) {
                          return ShowItem(
                            produit: produits[index],
                            onAdd: () => addQuantity(index),
                            onRemove: () => removeQuantity(index),
                            options: produits[index].methodesFournitures,
                            selectedMethod:
                                produits[index].methodesFournitures[0],
                            onMethodChanged: (value) {
                              values[index] = value!;
                              updateItemRow(index, value);
                            },
                          );
                        },
                      ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: SizedBox(
                    width: double.infinity,
                    child: fromHome != null
                        ? SizedBox(
                            width: double.infinity,
                            height: 40,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: MyStyle.cambridgeBlue),
                              onPressed: () {
                                if (filterAndAdjustItemsByQuantity()
                                    .isNotEmpty) {
                                  Navigator.pushNamed(
                                    context,
                                    ConfrimEventFacture.routeName,
                                    arguments: {
                                      'params':
                                          filterAndAdjustItemsByQuantity(),
                                      'evenement': evenement,
                                    },
                                  );
                                } else {
                                  showScaffoldMessage(
                                    context,
                                    "Aucun produit sélectionné",
                                    const Icon(
                                      Icons.info,
                                      color: Colors.white,
                                    ),
                                    MyStyle.night,
                                  );
                                }
                              },
                              child: const Text(
                                "Précommander",
                                style: TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_EVENT_PRODUCT_API":
        List<Produit> produitsAvecMethodes = [];
        Set<int> produitsAjoutes = {};

        for (var element in responseData) {
          int id = int.tryParse(element["id"].toString()) ?? 0;

          int methodeCoefficient =
              int.tryParse(element["methode_produit_coefficient"].toString()) ??
                  0;
          String methodeFourniture = element["methode_fourniture"].toString();
          int methodeProduitId =
              int.tryParse(element["methode_produit_id"].toString()) ?? 0;
          double methodePrice =
              double.tryParse(element["methode_produit_prix"].toString()) ??
                  0.0;

          if (!produitsAjoutes.contains(id)) {
            String designation = element["designation"] ?? "";
            double prix = double.tryParse(element["prix"].toString()) ?? 0.0;
            int categorieID =
                int.tryParse(element["categorie_id"].toString()) ?? 0;
            int stockID = int.tryParse(element["stock_id"].toString()) ?? 0;
            double quantite =
                double.tryParse(element["quantite"].toString()) ?? 0;
            String description = element["description"] ?? "";
            String devise = element["devise"] ?? "";
            String image = element["image"] ?? "";

            Produit prod = Produit.avecMethodes(
              designation: designation,
              prix: prix,
              id: id,
              categorieID: categorieID,
              stockID: stockID,
              quantite: quantite,
              description: description,
              devise: devise,
              image: image,
              methodeCoefficient: [methodeCoefficient],
              methodesFournitures: [methodeFourniture],
              methodesProduitIds: [methodeProduitId],
              methodePrices: [methodePrice],
            );

            produitsAvecMethodes.add(prod);
            produitsAjoutes.add(id);
          } else {
            int indexProduit =
                produitsAvecMethodes.indexWhere((produit) => produit.id == id);
            if (indexProduit != -1) {
              produitsAvecMethodes[indexProduit]
                  .methodeCoefficient
                  .add(methodeCoefficient);
              produitsAvecMethodes[indexProduit]
                  .methodesFournitures
                  .add(methodeFourniture);
              produitsAvecMethodes[indexProduit]
                  .methodesProduitIds
                  .add(methodeProduitId);
              produitsAvecMethodes[indexProduit]
                  .methodePrices
                  .add(methodePrice);
            }
          }
        }

        setState(() {
          produits.clear();
          produits.addAll(produitsAvecMethodes);
          initItemsRows();
          initValues();

          isLoading = false;
        });

        break;
    }
  }
}
