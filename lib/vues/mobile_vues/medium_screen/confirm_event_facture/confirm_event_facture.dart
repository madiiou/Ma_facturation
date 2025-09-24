import 'package:flutter/material.dart';

import '../../../../engine/entite/Physical/client.dart';
import '../../../../engine/entite/Physical/evenement.dart';
import '../../../../engine/entite/Physical/item_row.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';

import '../show_facture_for_event_details/show_facture_for_event_details.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';

import '../details_facture/widgets/details_facture_client.dart';
import 'widgets/confirm_event_item_row.dart';
import 'widgets/confirm_event_title.dart';

class ConfrimEventFacture extends StatefulWidget {
  static String routeName = "/confirm-event-facture";
  const ConfrimEventFacture({super.key});

  @override
  State<ConfrimEventFacture> createState() => _ConfrimEventFactureState();
}

class _ConfrimEventFactureState extends State<ConfrimEventFacture>
    implements Observateur {
  List<ItemRow> params = [];
  Client client = Client.fromNulleValues();
  User? user = User.fromNullVallue();
  TextEditingController paiementController = TextEditingController();

  List<ConfirmEventItemRow> confirmItems = [];
  Evenement? evenement;
  late Model _model;
  bool _isButtonEnabled = true;

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    user = await User.loadFromPrefs();
    client = Client.fromCreateProduct(
        nom: user!.nom,
        prenom: user!.prenom,
        telephone: user!.telephone,
        addresse: user!.addresse);
    setState(() {});
  }

  @override
  void dispose() {
    super.dispose();
    confirmItems.clear();
    params.clear();

    paiementController.dispose();
  }

  void setupConfirmItems() {
    confirmItems.clear();

    for (var item in params.toSet().toList()) {
      confirmItems.add(
        ConfirmEventItemRow(
          key: UniqueKey(),
          itemRow: item,
          onDelete: () {
            removeItem(item);
          },
        ),
      );
    }
  }

  void removeItem(ItemRow item) {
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

  calculateItemsTotale() {
    for (var item in params) {
      item.totale = item.quantite * item.prix;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    params = args['params'];
    evenement = args['evenement'];

    if (confirmItems.isEmpty || confirmItems.length != params.length) {
      setupConfirmItems();
      calculateItemsTotale();
      setState(() {});
    }
  }

  void insertFacture(BuildContext context) async {
    if (confirmItems.isNotEmpty) {
      setState(() {
        _isButtonEnabled = false;
      });
      double totalFacture = calculateTotale();

      bool factureInsertiton = await _model.insertionFactureEvent(
        this,
        totalFacture.toString(),
        user!.prenom,
        user!.nom,
        user!.telephone,
        user!.addresse,
        paiementController.text.isEmpty ? "none" : paiementController.text,
        evenement!.entreprise_id.toString(),
        evenement!.id.toString(),
      );

      bool tested = true;
      for (var item in params) {
        bool insertionProduitMethode =
            await _model.insertionMethodeCommandeEvent(
          this,
          item.mtp_id.toString(),
          item.prix.toString(),
          item.quantite.toString(),
          item.totale.toString(),
        );
        if (insertionProduitMethode == false) {
          tested = false;
        }
      }

      if (factureInsertiton == true && tested == true) {
        showScaffoldMessage(
          context,
          "Facture Créée avec succès",
          const Icon(
            Icons.check,
            color: Colors.white,
          ),
          MyStyle.cambridgeBlue,
        );
        FocusScope.of(context).unfocus();
        //Navigator.pop(context);
        //Navigator.pop(context);
        Navigator.pushNamed(context, ShowFactureForEventDetails.routeName,
            arguments: {
              "client": client,
              "items": params,
              "evenement": evenement
            });
      } else {
        showScaffoldMessage(
          // ignore: use_build_context_synchronously
          context,
          "Erreur",
          const Icon(
            Icons.close,
            color: Colors.white,
          ),
          Colors.red.withOpacity(0.9),
        );
        setState(() {
          _isButtonEnabled = true; // Réactiver le bouton après l'insertion
        });
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Il faut au moins un produit dans la facture"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: MediaQuery.of(context).size.height >= 1000
              ? const EdgeInsets.symmetric(horizontal: 100, vertical: 20)
              : const EdgeInsets.all(10),
          child: Column(
            children: [
              const SizedBox(
                height: 35,
              ),
              Align(
                alignment: Alignment.topLeft,
                child: SizedBox(
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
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
                  DetailsFactureClient(client: client),
                  const SizedBox(
                    height: 20,
                  ),
                  const ConfirmEventTitle(),
                  Column(
                    children: confirmItems,
                  ),
                  const SizedBox(
                    height: 30,
                  ),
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
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: ElevatedButton(
                    onPressed: _isButtonEnabled
                        ? () {
                            insertFacture(context);
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: MyStyle.night),
                    child: const Text(
                      "Valider",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              )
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
