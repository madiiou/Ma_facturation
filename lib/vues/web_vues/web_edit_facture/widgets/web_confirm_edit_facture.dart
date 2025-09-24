import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../model/Model.dart';
import '../../../../../utils/app_message.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../providers/data_provider.dart';
import '../../../../utils/my_style.dart';
import '../../../mobile_vues/medium_screen/home/home.dart';
import 'web_edit_facture_item.dart';

class WebConfirmEditFacture extends StatefulWidget {
  const WebConfirmEditFacture({super.key});

  static String routeName = "/web_confirm_edit_facture";

  @override
  _WebConfirmEditFactureState createState() => _WebConfirmEditFactureState();
}

class _WebConfirmEditFactureState extends State<WebConfirmEditFacture>
    implements Observateur {
  late Model _model;
  late DataProvider _dataProvider;

  double calculateTotale() {
    double t = 0;
    for (var item in _dataProvider.items) {
      double totale = item.totale;
      setState(() {
        t += totale;
      });
    }
    return t;
  }

  bool isLoading = true;
  bool isUpdating = false; // Variable pour gérer l'état de la mise à jour
  User? user = User.fromNullVallue();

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
    calculateTotale();
  }

  _updateFacture() async {
    setState(() {
      isUpdating = true; // Début de la mise à jour
    });

    bool insertionProduitNotInStockResponse = true;
    bool insertionProduitMethodeResponse = true;
    for (var item in _dataProvider.items) {
      // Ici, les produits ajoutés à la facture
      if (!item.isForModification) {
        // Pour les produits hors stock
        if (item.mtp_id == 0) {
          insertionProduitNotInStockResponse =
              await _model.insertionMehodeProduitNotInStock(
                  this,
                  item.designation.toString(),
                  item.methode.toString(),
                  item.prix.toString(),
                  item.quantite.toString(),
                  item.totale.toString(),
                  _dataProvider.commandId.toString(),
                  //Must_MYDIFY_THIS
                  "GNF");
        }
        // Pour les produits en stock
        else {
          insertionProduitMethodeResponse =
              await _model.insertionMethodeCommande(
            this,
            item.mtp_id.toString(),
            item.prix.toString(),
            item.quantite.toString(),
            item.totale.toString(),
            _dataProvider.commandId.toString(),
          );
        }
      }
      // Ici, les produits qui existent déjà dans la facture
      else {
        if (!item.inStock) {
          insertionProduitNotInStockResponse =
              await _model.updateMehodeProduitNotInStock(
            this,
            item.designation.toString(),
            item.methode.toString(),
            item.prix.toString(),
            item.quantite.toString(),
            item.totale.toString(),
            _dataProvider.commandId.toString(),
            item.id.toString(),
          );
        } else {
          insertionProduitMethodeResponse = await _model.updateMethodeCommande(
            this,
            item.mtp_id.toString(),
            item.prix.toString(),
            item.quantite.toString(),
            item.totale.toString(),
            _dataProvider.commandId.toString(),
            item.id.toString(),
          );
        }
      }
    }

    bool updateResponse = await _model.updateFacture(
      this,
      calculateTotale().toString(),
      _dataProvider.editedFacture!.reste_payer.toString(),
      "Espèce",
      "{}",
      _dataProvider.editedFacture!.id.toString(),
      user!.id.toString(),
      (_dataProvider.editedFacture!.total -
              _dataProvider.editedFacture!.reste_payer)
          .toString(),
    );

    setState(() {
      isUpdating = false; // Fin de la mise à jour
    });

    if (insertionProduitMethodeResponse &&
        insertionProduitNotInStockResponse &&
        updateResponse) {
      showScaffoldMessage(
        context,
        "Facture modifiée avec succès",
        const Icon(
          Icons.check,
          color: Colors.white,
        ),
        MyStyle.cambridgeBlue,
      );

      FocusScope.of(context).unfocus();
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const Home(initialIndex: 2),
        ),
      );
    } else {
      showScaffoldMessage(
        context,
        "Erreur lors de la modification de la facture",
        const Icon(
          Icons.close,
          color: Colors.white,
        ),
        Colors.redAccent,
      );

      setState(() {
        isUpdating = false; // Début de la mise à jour
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            FontAwesomeIcons.arrowLeft,
            color: MyStyle.night,
          ),
        ),
        title: Text(
          "Confirmer l'édition d'une facture",
          style: TextStyle(
            color: MyStyle.night,
            fontWeight: FontWeight.w700,
            fontSize: MediaQuery.of(context).size.height * 0.04,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 45, vertical: 5),
        child: Column(
          children: [
            Expanded(
              child: Consumer<DataProvider>(
                builder: (context, dataProvider, child) {
                  return ListView.builder(
                    itemCount: dataProvider.items.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(4),
                        child: GestureDetector(
                          onTap: () {
                            // Vous pouvez ajouter une logique ici pour gérer les interactions
                          },
                          child: WebEditFactureItem(
                            item: dataProvider.items[index],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        elevation: 0,
        child: Center(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: MyStyle.night,
            ),
            onPressed: isUpdating
                ? null
                : _updateFacture, // Désactive le bouton pendant la mise à jour
            child: isUpdating
                ? CircularProgressIndicator(
                    color: MyStyle.night,
                  ) // Affiche un indicateur de progression
                : Text(
                    "Confirmer",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: MediaQuery.of(context).size.height * 0.04,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_EVENEMENTS_API":
        break;

      default:
        // Case non gérée
        break;
    }
  }
}
