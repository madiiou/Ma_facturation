// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/client.dart';
import '../../../../../engine/entite/Physical/item_row.dart';
import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../engine/interface/Observateur.dart';
import '../../../../../model/Model.dart';
import '../../../../../utils/app_message.dart';
import '../../../../../utils/my_style.dart';
import '../../confirm_create_facture/widgets/confirm_facture_title.dart';
import '../../confirm_create_facture/widgets/confirm_item_row.dart';
import '../../details_facture/widgets/details_facture_client.dart';

class ConfirmAdjutFacture extends StatefulWidget {
  static String routeName = "/confirm-adjut-facture";
  const ConfirmAdjutFacture({super.key});

  @override
  State<ConfirmAdjutFacture> createState() => _ConfirmAdjutFactureState();
}

class _ConfirmAdjutFactureState extends State<ConfirmAdjutFacture>
    implements Observateur {
  List<ItemRow> params = [];

  List<int> removedItemId = [];
  Client? client;
  int? commandeId;
  int? factureId;
  User? user = User.fromNullVallue();
  TextEditingController paiementController = TextEditingController();

  List<ConfirmItemRow> confirmItems = [];
  late Model _model;
  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    user = await User.loadFromPrefs();
  }

  void removeItem(ItemRow item) {
    removedItemId.add(item.id);
    setState(() {
      confirmItems.removeWhere((confirmItem) {
        return confirmItem.itemRow == item;
      });
      params.removeWhere((paramItem) {
        return paramItem == item;
      });
      calculateTotale();
    });
  }

  double calculateTotale() {
    double t = 0;
    for (var item in params) {
      double totale = item.totale;
      setState(() {
        t += totale;
      });
    }
    return t;
  }

  @override
  void dispose() {
    super.dispose();
    confirmItems.clear();
    params.clear();
    client = null;
    paiementController.dispose();
  }

  void setupConfirmItems() {
    confirmItems.clear();

    for (var item in params.toSet().toList()) {
      confirmItems.add(
        ConfirmItemRow(
          key: UniqueKey(),
          itemRow: item,
          onDelete: () {
            removeItem(item);
          },
        ),
      );
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    params = args['params'];
    client = args['client'];
    commandeId = args['commandeID'];
    factureId = args['factureId'];

    if (confirmItems.isEmpty || confirmItems.length != params.length) {
      setupConfirmItems();
      setState(() {});
    }
  }

  confirmAdjustElement(BuildContext context) async {
    bool verif = true;
    for (var item in confirmItems) {
      bool response = await _model.updateProduitListForEventFacture(
        this,
        item.itemRow.id.toString(),
        item.itemRow.prix.toString(),
        item.itemRow.totale.toString(),
        item.itemRow.quantite.toString(),
      );

      if (response == false) {
        verif = false;
      }
    }

    bool updatePaiement = await _model.updateTotaleForFactureEvent(
      obs: this,
      factureID: factureId.toString(),
      total: calculateTotale().toString(),
      userID: user!.id.toString(),
    );

    bool adjust = await _model.adjusteFactureOnly(
      this,
      factureId.toString(),
      user!.id.toString(),
      calculateTotale().toString(),
    );

    if (verif == true && updatePaiement == true && adjust == true) {
      showScaffoldMessage(
        context,
        "Modification réussi",
        const Icon(
          Icons.check,
          color: Colors.white,
        ),
        MyStyle.cambridgeBlue,
      );
      Navigator.pop(context, true);
      Navigator.pop(context, true);
      Navigator.pop(context, true);
    } else {
      showScaffoldMessage(
        context,
        "Erreur",
        const Icon(
          Icons.close,
          color: Colors.white,
        ),
        Colors.red.withOpacity(0.9),
      );
    }
  }

  confirmAdjustAndValidateElementAndFacture(BuildContext context) async {
    bool verif = true;
    for (var item in confirmItems) {
      bool response = await _model.updateProduitListForEventFacture(
        this,
        item.itemRow.id.toString(),
        item.itemRow.prix.toString(),
        item.itemRow.totale.toString(),
        item.itemRow.quantite.toString(),
      );

      if (response == false) {
        verif = false;
      }
    }

    bool updatePaiement = await _model.updateTotaleForFactureEvent(
      obs: this,
      factureID: factureId.toString(),
      total: calculateTotale().toString(),
      userID: user!.id.toString(),
      useHistorisation: "1",
    );

    bool adjustAndValidate = await _model.validateAdjustedFacture(
      this,
      factureId.toString(),
      user!.id.toString(),
      calculateTotale().toString(),
    );

    if (verif == true && updatePaiement == true && adjustAndValidate == true) {
      showScaffoldMessage(
        context,
        "Modification réussi",
        const Icon(
          Icons.check,
          color: Colors.white,
        ),
        MyStyle.cambridgeBlue,
      );
      Navigator.pop(context, true);
      Navigator.pop(context, true);
      Navigator.pop(context, true);
    } else {
      showScaffoldMessage(
        context,
        "Erreur",
        const Icon(
          Icons.close,
          color: Colors.white,
        ),
        Colors.red.withOpacity(0.9),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: MediaQuery.of(context).size.height >= 1000
              ? const EdgeInsets.symmetric(horizontal: 150, vertical: 40)
              : const EdgeInsets.all(10),
          child: Column(
            children: [
              const SizedBox(
                height: 35,
              ),
              Align(
                alignment: Alignment.topLeft,
                child: Container(
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(
                      Icons.arrow_back,
                      size: 35,
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Column(
                children: [
                  DetailsFactureClient(client: client!),
                  const SizedBox(
                    height: 20,
                  ),
                  const ConfirmFactureTitle(),
                  Column(
                    children: confirmItems,
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Totale De la facture",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: MyStyle.night,
                              fontSize: 16),
                        ),
                        Text(
                          calculateTotale().toString(),
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: MyStyle.night,
                              fontSize: 16),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              const SizedBox(
                height: 30,
              ),
              SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          confirmAdjustAndValidateElementAndFacture(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MyStyle.cambridgeBlue,
                        ),
                        child: const Text(
                          "Ajuster et valider",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          confirmAdjustElement(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MyStyle.night,
                        ),
                        child: const Text(
                          "Ajuster",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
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
  void update(List liste, String type) {
    // TODO: implement update
  }
}
