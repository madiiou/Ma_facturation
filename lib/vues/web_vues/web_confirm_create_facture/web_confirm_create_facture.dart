import 'package:flutter/material.dart';


import '../../../../engine/entite/Physical/client.dart';
import '../../../../engine/entite/Physical/item_row.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';


import '../../../../utils/my_style.dart';
import '../../mobile_vues/medium_screen/confirm_create_facture/widgets/confirm_facture_title.dart';
import '../../mobile_vues/medium_screen/confirm_create_facture/widgets/confirm_item_row.dart';
import '../../mobile_vues/medium_screen/details_facture/widgets/details_facture_client.dart';
import '../web_paiement_page/web_paiement_page.dart';


class WebConfirmCreateFacture extends StatefulWidget {
  static String routeName = "/web_confirm-create-facture";
  const WebConfirmCreateFacture({super.key});

  @override
  State<WebConfirmCreateFacture> createState() => _WebConfirmCreateFactureState();
}

class _WebConfirmCreateFactureState extends State<WebConfirmCreateFacture>
    implements Observateur {
  List<ItemRow> params = [];
  Client? client;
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

    if (confirmItems.isEmpty || confirmItems.length != params.length) {
      setupConfirmItems();
      setState(() {});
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
                    onPressed: () {
                      if (params.isNotEmpty) {
                        Navigator.pushNamed(
                          context,
                          WebPaiementPage.routeName,
                          arguments: {
                            'params': params,
                            'client': client,
                          },
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: MyStyle.night),
                    child: const Text(
                      "Suivant",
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
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_INSERTION_FACTURE_API":
        break;

      default:
        // Case non gérée
        break;
    }
  }
}
