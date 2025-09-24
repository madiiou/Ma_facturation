import 'package:flutter/material.dart';

import '../../../../../../engine/entite/Physical/client.dart';

import '../../../../../../engine/entite/Physical/item_row.dart';
import '../../../../../../engine/entite/Physical/user.dart';
import '../../../../../../engine/interface/Observateur.dart';

import '../../../../engine/entite/Physical/evenement.dart';

import '../details_facture/widgets/details_facture_client.dart';

import '../home/home.dart';
import '../../../../utils/my_style.dart';

class ShowFactureForEventDetails extends StatefulWidget {
  static String routeName = "/show_event_facture_details";

  const ShowFactureForEventDetails({super.key});

  @override
  _ShowFactureForEventDetailsState createState() =>
      _ShowFactureForEventDetailsState();
}

class _ShowFactureForEventDetailsState extends State<ShowFactureForEventDetails>
    implements Observateur {
  Evenement? evenement;
  String? fromEntreprise;
  double totaleFacture = 0;

  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";
  User? user = User.fromNullVallue();

  late DetailsFactureClient detailsFactureClient;
  List<ItemRow> items = [];
  Client client =
      Client(id: 0, nom: "", prenom: "", telephone: "", addresse: "");

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    evenement = args['evenement'];
    items = args['items'];
    client = args['client'];

    for (var item in items) {
      totaleFacture += item.totale;
    }
    _afterInit();
  }

  _afterInit() async {
    user = await User.loadFromPrefs();

    Client.fromCreateProduct(
        nom: user!.nom,
        prenom: user!.prenom,
        telephone: user!.telephone,
        addresse: user!.addresse);

    detailsFactureClient = DetailsFactureClient(client: client);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: MediaQuery.of(context).size.height >= 1000
            ? const EdgeInsets.symmetric(horizontal: 150, vertical: 40)
            : const EdgeInsets.only(top: 45, bottom: 10, left: 20, right: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 10,
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: MyStyle.antiflashWhite,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(1),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image(
                          image: evenement!.logo_entreprise == "Image"
                              ? const AssetImage(
                                      "assets/images/produits/ordinateur.jpg")
                                  as ImageProvider
                              : NetworkImage(
                                  "$basePah/${evenement!.logo_entreprise}"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    evenement!.nom,
                    style: TextStyle(
                      color: MyStyle.night,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 15,
              ),
              DetailsFactureClient(
                client: client,
              ),
              const SizedBox(
                height: 40,
              ),
              Text(
                "Contenu de la facture",
                style: TextStyle(
                  color: MyStyle.onyx,
                  fontSize: 16,
                ),
              ),
              Divider(
                color: MyStyle.night,
                height: 5,
              ),
              const SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    flex: 2,
                    child: SizedBox(
                      child: Text(
                        "Produit",
                        style: MyStyle.myDetailsFactureContentTitle,
                      ),
                    ),
                  ),
                  Flexible(
                    flex: 2,
                    child: SizedBox(
                      child: Text(
                        "Methode",
                        style: MyStyle.myDetailsFactureContentTitle,
                      ),
                    ),
                  ),
                  Flexible(
                    flex: 1,
                    child: SizedBox(
                      child: Text(
                        "Quantite",
                        style: MyStyle.myDetailsFactureContentTitle,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 5,
              ),
              Divider(
                color: MyStyle.night,
                height: 5,
              ),
              const SizedBox(
                height: 10,
              ),
              for (int index = 0; index < items.length; index++)
                Container(
                  height: 45,
                  width: double.infinity,
                  decoration: const BoxDecoration(),
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child:
                              FittedBox(child: Text(items[index].designation)),
                        ),
                        Flexible(
                          child: Text(items[index].methode),
                        ),
                        Flexible(
                            child: FittedBox(
                                child: Text(items[index].quantite.toString()))),
                      ],
                    ),
                  ),
                ),
              const SizedBox(
                height: 25,
              ),
              Divider(
                height: 5,
                color: MyStyle.night,
              ),
              const SizedBox(
                height: 15,
              ),
              Row(
                children: [
                  Text(
                    "Totale",
                    style: MyStyle.myDetailsFactureBottomContent,
                  ),
                  const Spacer(),
                  Text(
                    totaleFacture.toString(),
                    style: MyStyle.myDetailsFactureBottomContent,
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              const SizedBox(
                height: 10,
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: MyStyle.night),
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                      context, Home.routeName, (route) => false);
                },
                child: const Text(
                  "Quitter",
                  style: TextStyle(color: Colors.white),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  void update(var responseData, String tag) {}
}
