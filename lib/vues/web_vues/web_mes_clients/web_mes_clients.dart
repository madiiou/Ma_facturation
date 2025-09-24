import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../engine/entite/Physical/client.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../providers/data_provider.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';
import '../../mobile_vues/medium_screen/client_factures/client_factures.dart';
import 'widgets/web_mes_client_item.dart';

class WebMesClients extends StatefulWidget {
  const WebMesClients({super.key});
  static String routeName = "/web_mes_clients";

  @override
  State<WebMesClients> createState() => _WebMesClientsState();
}

class _WebMesClientsState extends State<WebMesClients> implements Observateur {
  User? user = User.fromNullVallue();
  late Model _model;
  late DataProvider _dataProvider;

  bool isLoading = true;
  TextEditingController searchController = TextEditingController();
  List<Client> filteredClients = [];

  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

  @override
  void initState() {
    _afterInit();
    super.initState();
  }

  _afterInit() async {
    _model = Model();
    _dataProvider = Provider.of<DataProvider>(context, listen: false);
    user = await User.loadFromPrefs();

    _model.addObservateur(this);
    _refreshClients();
  }

  _refreshClients() {
    _model.selectionClientEntreprise(this, user!.entreprise_id.toString());
  }

  _deleteOneClient(BuildContext context, int id) async {
    bool confirmed = await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Confirmation"),
          content: const Text("Voulez-vous vraiment supprimer ce client ?"),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: const Text("Annuler"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(true);
              },
              child: const Text("Supprimer"),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      bool result = await _model.deletingClientForEntreprise(
        this,
        id.toString(),
      );

      if (result == true) {
        showScaffoldMessage(
          context,
          "Suppression effectuée",
          const Icon(
            Icons.check,
            color: Colors.white,
          ),
          MyStyle.cambridgeBlue,
        );
        _refreshClients();
      } else {
        showScaffoldMessage(
            context,
            "Erreur",
            const Icon(
              Icons.close,
              color: Colors.white,
            ),
            Colors.redAccent);
      }
    }
  }

  void filterClients(String searchText) {
    setState(() {
      filteredClients = _dataProvider.clientEntreprises
          .where(
            (client) =>
                client.prenom
                    .toLowerCase()
                    .contains(searchText.toLowerCase()) ||
                client.nom.toLowerCase().contains(searchText.toLowerCase()) ||
                client.telephone.toLowerCase().contains(
                      searchText.toLowerCase(),
                    ),
          )
          .toList();
    });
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
          icon: Icon(
            Icons.arrow_back,
            size: MediaQuery.of(context).size.height * 0.07,
            color: MyStyle.night,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          "Liste Des Clients",
          style: TextStyle(
            color: MyStyle.night,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: isLoading
          ? Center(
              child: CircularProgressIndicator(color: MyStyle.cambridgeBlue),
            )
          : _dataProvider.clientEntreprises.isEmpty
              ? Center(
                  child: Text(
                    "Aucun client pour le moment",
                    style: MyStyle.isEmptyList,
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 80,
                  ),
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
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: TextFormField(
                          onChanged: (text) {
                            filterClients(text);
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
                              borderSide:
                                  const BorderSide(width: 1, color: Colors.red),
                            ),
                            labelStyle: TextStyle(color: MyStyle.night),
                            focusColor: MyStyle.cambridgeBlue,
                            hintText: "prénom,nom,téléphone",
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
                        height: 15,
                      ),
                      Expanded(
                        child: ListView.builder(
                          itemCount: filteredClients.length,
                          itemBuilder: (context, index) {
                            Client cl = filteredClients[index];
                            return WebMesClientItem(
                              client: cl,
                              refreshClient: _refreshClients,
                              onClick: () {
                                Navigator.pushNamed(
                                    context, ClientFactures.routeName,
                                    arguments: {
                                      "client": cl,
                                    });
                              },
                              deleteOneClient: () {
                                _deleteOneClient(
                                  context,
                                  cl.entreprise_client_id,
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_CLIENT_ENTREPRISE_API":
        List<Client> clients = [];
        setState(() {
          for (var element in responseData) {
            int id = int.tryParse(element["id"] ?? "0") ?? 0;
            int montantDu = int.tryParse(element["montant_du"] ?? "0") ?? 0;
            int entrepriseClientId =
                int.tryParse(element["entreprise_client_id"] ?? "0") ?? 0;
            String nom = element["nom"] ?? "";
            String prenom = element["prenom"] ?? "";
            String telephone = element["telephone"] ?? "";
            String addresse = element["addresse"] ?? "";

            Client client = Client.forEntreprise(
                id: id,
                nom: nom,
                prenom: prenom,
                telephone: telephone,
                addresse: addresse,
                entreprise_client_id: entrepriseClientId,
                montantDu: montantDu);
            clients.add(client);
          }
          _dataProvider.setClientEntreprises(clients);
          filteredClients = _dataProvider.clientEntreprises;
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
