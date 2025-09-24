import 'package:flutter/material.dart';

import '../../../../engine/entite/Physical/client.dart';
import '../../../../engine/entite/Physical/item_row.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';

import '../../mobile_vues/medium_screen/confirm_create_facture/widgets/confirm_item_row.dart';
import '../../mobile_vues/medium_screen/create_facture/widgets/add_item_row.dart';
import '../../mobile_vues/medium_screen/create_facture/widgets/create_facture_client_form.dart';
import '../../mobile_vues/medium_screen/create_facture/widgets/create_facture_title.dart';
import '../web_confirm_create_facture/web_confirm_create_facture.dart';

class WebCreateFacture extends StatefulWidget {
  static const String routeName = "/web_create_facture";

  const WebCreateFacture({super.key});
  @override
  State<WebCreateFacture> createState() => _WebCreateFactureState();
}

class _WebCreateFactureState extends State<WebCreateFacture>
    implements Observateur {
  List<ItemRow> params = [];
  List<Client> clients = [];
  Client? client;
  User? user = User.fromNullVallue();

  List<ConfirmItemRow> confirmItems = [];

  late Model _model;
  final CreateFactureClientForm _clientForm = CreateFactureClientForm();

  double totale = 0;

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
    });
  }

  void insertFacture(BuildContext context) async {
    if (_clientForm.formKey.currentState!.validate()) {
      if (confirmItems.isNotEmpty) {
        client = Client.fromCreateProduct(
          prenom: _clientForm.mesText[0],
          nom: _clientForm.mesText[1],
          telephone: _clientForm.mesText[2],
          addresse: _clientForm.mesText[3],
        );

        for (var item in confirmItems) {
          params.add(item.itemRow);
        }
        Navigator.pushNamed(
          context,
          WebConfirmCreateFacture.routeName,
          arguments: {
            'params': params,
            'client': client,
          },
        );
      } else {
        showScaffoldMessage(
          context,
          "Vous devez choisir au moins un produit",
          const Icon(
            Icons.error,
            color: Colors.white,
          ),
          MyStyle.onyx,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(
            vertical: 20,
            horizontal: MediaQuery.of(context).size.height >= 1000 ? 150 : 15),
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
            _clientForm,
            const SizedBox(
              height: 40,
            ),
            const Text("Contenu de la facture"),
            Divider(
              color: MyStyle.night,
              height: 5,
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: CreateFactureTitle(),
            ),
            const SizedBox(
              height: 50,
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Column(
                children: confirmItems,
              ),
            ),
            const SizedBox(
              height: 35,
            ),
            Row(
              children: [
                Flexible(
                  flex: 5,
                  child: InkWell(
                    onTap: () async {
                      final result = await Navigator.pushNamed(
                        context,
                        AddItemRow.routeName,
                      );
                      if (result != null && result is Map<String, dynamic>) {
                        ItemRow newItemRow = result['returnedItem'] ?? "";
                        setState(() {
                          confirmItems.add(
                            ConfirmItemRow(
                              key: UniqueKey(),
                              itemRow: newItemRow,
                              onDelete: () {
                                removeItem(newItemRow);
                              },
                            ),
                          );
                        });
                      }
                    },
                    child: Flex(
                      direction: Axis.horizontal,
                      children: [
                        Icon(
                          Icons.add,
                          color: MyStyle.cambridgeBlue,
                        ),
                        Text(
                          "Ajouter",
                          style: TextStyle(
                            color: MyStyle.cambridgeBlue,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 30,
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(backgroundColor: MyStyle.night),
                  onPressed: () {
                    insertFacture(context);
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
  void update(var responseData, String tag) {}
}
