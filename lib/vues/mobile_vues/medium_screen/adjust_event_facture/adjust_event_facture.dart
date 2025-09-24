import 'package:flutter/material.dart';

import '../../../../engine/entite/Physical/client.dart';
import '../../../../engine/entite/Physical/item_row.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../utils/my_style.dart';

import '../create_facture/widgets/create_facture_title.dart';

import 'widgets/adjust_item_row.dart';
import 'widgets/confirm_adjust_facture.dart';

class AdjustEventFacture extends StatefulWidget {
  static const String routeName = "/adjust_event_facture";

  const AdjustEventFacture({super.key});
  @override
  State<AdjustEventFacture> createState() => _AdjustEventFactureState();
}

class _AdjustEventFactureState extends State<AdjustEventFacture>
    implements Observateur {
  List<AdjustItemRow> _invoiceItems = [];
  List<ItemRow> params = [];
  Client? client;

  late Model _model;
  int? commandeID;
  int? factureId;
  List<ItemRow> items = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    commandeID = args['commandeID'];
    client = args['client'];
    factureId = args['factureId'];

    _model = Model();
    _model.addObservateur(this);

    _model.selectionFactureDetails(this, commandeID.toString());
  }

  void redirect() {
    for (var myItem in _invoiceItems) {
      params.add(myItem.item);
    }

    Navigator.pushNamed(context, ConfirmAdjutFacture.routeName, arguments: {
      "params": params,
      "client": client,
      "commandeID": commandeID,
      "factureId": factureId
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: MediaQuery.of(context).size.height >= 1000
            ? const EdgeInsets.symmetric(horizontal: 100, vertical: 40)
            : const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
        child: SingleChildScrollView(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SizedBox(
              height: 30,
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                margin: const EdgeInsets.only(left: 10),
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
            const SizedBox(
              height: 40,
            ),
            const Text("Contenue de la facture"),
            Divider(
              color: MyStyle.night,
              height: 5,
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 1.5,
                child: CreateFactureTitle(),
              ),
            ),
            const SizedBox(
              height: 50,
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 1.5,
                child: Column(
                  children: _invoiceItems,
                ),
              ),
            ),
            const SizedBox(
              height: 35,
            ),
            const SizedBox(
              height: 30,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 70),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(backgroundColor: MyStyle.night),
                  onPressed: () {
                    redirect();
                  },
                  child: const Text(
                    "Suivant",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_FACTURE_DETAILS_API":
        setState(() {
          items = responseData.map((element) {
            String designation = element["designation_produit"] ?? "";
            String methode = element["methode_fourniture"] ?? "";
            double prix = double.tryParse(element["prix"] ?? "0.0") ?? 0.0;
            int quantite = int.tryParse(element["quantite"] ?? "0") ?? 0;
            int id = int.tryParse(element["id"] ?? "0") ?? 0;
            double totale = double.tryParse(element["totale"] ?? "0.0") ?? 0.0;

            String devise = element["produit_devise"] ?? "";
            return ItemRow.fromFactureList(
              designation: designation,
              methode: methode,
              prix: prix,
              quantite: quantite,
              totale: totale,
              id: id,
              devise: devise,
            );
          }).toList();

          _invoiceItems = items.map((item) {
            return AdjustItemRow(
              key: ValueKey<String>(item.designation),
              item: item,
            );
          }).toList();
        });
        break;

      default:
        // Case non gérée
        break;
    }
  }
}
