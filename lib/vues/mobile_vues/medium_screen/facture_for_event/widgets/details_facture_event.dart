import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../engine/entite/Physical/client.dart';
import '../../../../../engine/entite/Physical/entreprise_header_footer_model.dart';
import '../../../../../engine/entite/Physical/facture.dart';
import '../../../../../engine/entite/Physical/item_row.dart';
import '../../../../../engine/entite/Physical/paiement_model.dart';
import '../../../../../engine/entite/Physical/transporteur_model.dart';
import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../engine/interface/Observateur.dart';
import '../../../../../model/Model.dart';
import '../../../../../utils/pdf_code/generate_pdf.dart';
import '../../../../../utils/app_message.dart';

import '../../../../../utils/my_style.dart';
import '../../adjust_event_facture/adjust_event_facture.dart';
import '../../details_facture/widgets/details_facture_client.dart';
//import '../../show_product_quantity_for_event/show_product_quantity_for_event.dart';

List<PaiementModel> paiements = [];

class DetailsFactureEvent extends StatefulWidget {
  static String routeName = "/details_facture_event";

  const DetailsFactureEvent({super.key});

  @override
  _DetailsFactureEventState createState() => _DetailsFactureEventState();
}

class _DetailsFactureEventState extends State<DetailsFactureEvent>
    implements Observateur {
  Facture? facture;
  String? fromEntreprise;

  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";
  late Model _model;
  User? user = User.fromNullVallue();
  bool isDataCharging = true;
  String fileName = "";

  late EntrepriseHeaderFooterModel entrepriseHeaderFooterModel;
  TransporteurModel transporteur = TransporteurModel.init();
  late DetailsFactureClient detailsFactureClient;
  List<ItemRow> items = [];
  Client client =
      Client(id: 0, nom: "", prenom: "", telephone: "", addresse: "");

  @override
  void initState() {
    super.initState();
    client = Client(id: 0, nom: "", prenom: "", telephone: "", addresse: "");
    detailsFactureClient = DetailsFactureClient(client: client);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    facture = args['facture'];
    fileName = "${facture!.nom_entreprise} ${facture!.date_creation}.pdf";
    fromEntreprise = args['fromEntreprise'];

    _model = Model();
    _model.addObservateur(this);
    _model.selectionFactureClient(this, facture!.client_id.toString());
    _model.selectionFactureDetails(this, facture!.commande_id.toString());
    _model.selectHistoriquePaiements(
      this,
      facture!.id.toString(),
    );

    _model.selectEntrepriseHeaderFooter(this, facture!.entrepriseId.toString());
    _afterInit();
  }

  _afterInit() async {
    user = await User.loadFromPrefs();
    setState(() {});
  }

  Future<void> share() async {
    String? path;

    // Obtenir le répertoire où le fichier est stocké
    if (defaultTargetPlatform == TargetPlatform.android) {
      final directory = await getExternalStorageDirectory();
      if (directory != null) {
        path = directory.path;
      }
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      final directory = await getApplicationDocumentsDirectory();
      path = directory.path;
    }

    String pdfPath = '$path/$fileName';

    final file = File(pdfPath);
    if (await file.exists()) {
      try {
        final xfile = XFile(pdfPath);

        await Share.shareXFiles([xfile]);
      } catch (e) {
        // print('Erreur lors du partage : $e');
      }
    } else {
      showScaffoldMessage(
        context,
        "Le fichier n'existe pas",
        const Icon(
          Icons.close,
          color: Colors.white,
        ),
        Colors.redAccent,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: isDataCharging
          ? Center(
              child: CircularProgressIndicator(
                color: MyStyle.cambridgeBlue,
              ),
            )
          : Padding(
              padding: const EdgeInsets.only(
                  top: 45, bottom: 10, left: 10, right: 10),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                      height: 10,
                    ),
                    Row(
                      children: [
                        Text(
                          "Facture N°",
                          style: TextStyle(
                            color: MyStyle.night,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Text(
                          facture!.numero.toString(),
                          style: TextStyle(
                            color: MyStyle.cambridgeBlue,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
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
                                image: facture!.entreprise_logo == "Image"
                                    ? const AssetImage(
                                            "assets/images/produits/ordinateur.jpg")
                                        as ImageProvider
                                    : NetworkImage(
                                        "$basePah/${facture!.entreprise_logo}"),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Text(
                          facture!.nom_entreprise,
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
                    detailsFactureClient,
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
                              "Désignation",
                              style: MyStyle.myDetailsFactureContentTitle,
                            ),
                          ),
                        ),
                        Flexible(
                          flex: 2,
                          child: SizedBox(
                            child: Text(
                              "U.D",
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
                        margin: const EdgeInsets.only(bottom: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(3),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: FittedBox(
                                  child: Text(items[index].designation),
                                ),
                              ),
                              Flexible(
                                child: Text(
                                  items[index].methode,
                                ),
                              ),
                              Flexible(
                                child: FittedBox(
                                  child: Text(
                                    items[index].quantite.toString(),
                                  ),
                                ),
                              ),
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
                          facture!.total.toString(),
                          style: MyStyle.myDetailsFactureBottomContent,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Text(
                          "Reste à Payer",
                          style: MyStyle.myDetailsFactureBottomContent,
                        ),
                        const Spacer(),
                        Text(
                          facture!.reste_payer.toString(),
                          style: MyStyle.myDetailsFactureBottomContent,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    fromEntreprise != null
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              /*facture!.etat == 0 &&
                                      fromEntreprise != null &&
                                      user!.type_user_id != 1
                                  ? Flexible(
                                      flex: 2,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              MyStyle.cambridgeBlue,
                                        ),
                                        onPressed: () {
                                          Navigator.pushNamed(
                                              context,
                                              ShowProductQuantityForEvent
                                                  .routeName,
                                              arguments: {
                                                "event_id": facture!.onEvent
                                              });
                                        },
                                        child: const Text(
                                          "Quantités commandées",
                                          style: TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    )
                                  : const SizedBox(
                                      height: 40,
                                    ),*/
                              const SizedBox(),
                              facture!.etat == 0 &&
                                      fromEntreprise != null &&
                                      user!.type_user_id != 1
                                  ? Flexible(
                                      flex: 1,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: MyStyle.night,
                                        ),
                                        onPressed: () {
                                          Navigator.pushNamed(context,
                                              AdjustEventFacture.routeName,
                                              arguments: {
                                                "commandeID":
                                                    facture!.commande_id,
                                                "factureId": facture!.id,
                                                "client": client
                                              });
                                        },
                                        child: const Text(
                                          "Ajuster",
                                          style: TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    )
                                  : const SizedBox(
                                      height: 40,
                                    ),
                            ],
                          )
                        : const SizedBox.shrink(),
                    const SizedBox(
                      height: 50,
                    ),
                    if (facture!.commentaire != null &&
                        user!.type_user_id > 1 &&
                        fromEntreprise != null) ...{
                      Align(
                        alignment: Alignment.topCenter,
                        child: Text(
                          "Commentaire",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: MyStyle.night,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border(
                              left: BorderSide(color: MyStyle.night, width: 4),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: MyStyle.night,
                                spreadRadius: 0,
                                blurRadius: 5,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                child: Text(
                                  facture!.commentaire!,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: MyStyle.night,
                                    fontWeight: FontWeight.w600,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.03,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                    },
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 90,
                          decoration: BoxDecoration(
                            color: MyStyle.cambridgeBlue,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: InkWell(
                              onTap: () async {
                                generateInvoiceSecond(
                                    numeroFacture: facture!.numero.toString(),
                                    client: client,
                                    items: items,
                                    restePayer: facture!.reste_payer.toString(),
                                    entrepriseNom: facture!.nom_entreprise,
                                    contact: facture!.entreprise_contact,
                                    adresse: facture!.entreprise_addresse,
                                    date: facture!.date_creation,
                                    entrepriseLogo: facture!.entreprise_logo,
                                    totale: facture!.total,
                                    isForEvent: true,
                                    paiements: paiements,
                                    fileName: fileName,
                                    entrepriseModel:
                                        entrepriseHeaderFooterModel,
                                    transporteur: transporteur,
                                    deviseValue: "GNF");

                                String? path;
                                if (Platform.isAndroid) {
                                  final directory =
                                      await getExternalStorageDirectory();
                                  if (directory != null) {
                                    path = directory.path;
                                  }
                                } else if (Platform.isIOS) {
                                  final directory =
                                      await getApplicationDocumentsDirectory();
                                  path = directory.path;
                                }

                                OpenFile.open('$path/$fileName');
                              },
                              child: const Row(
                                children: [
                                  SizedBox(
                                    width: 12,
                                  ),
                                  Icon(
                                    Icons.remove_red_eye,
                                    color: Colors.white,
                                  ),
                                  SizedBox(
                                    width: 3,
                                  ),
                                  Text(
                                    "Voir",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Container(
                          height: 35,
                          width: 120,
                          decoration: BoxDecoration(
                              color: MyStyle.night,
                              borderRadius: BorderRadius.circular(20)),
                          child: Align(
                            alignment: Alignment.center,
                            child: InkWell(
                              onTap: () async {
                                generateInvoiceSecond(
                                    numeroFacture: facture!.numero.toString(),
                                    client: client,
                                    items: items,
                                    restePayer: facture!.reste_payer.toString(),
                                    entrepriseNom: facture!.nom_entreprise,
                                    contact: facture!.entreprise_contact,
                                    adresse: facture!.entreprise_addresse,
                                    date: facture!.date_creation,
                                    entrepriseLogo: facture!.entreprise_logo,
                                    totale: facture!.total,
                                    isForEvent: true,
                                    paiements: paiements,
                                    fileName: fileName,
                                    entrepriseModel:
                                        entrepriseHeaderFooterModel,
                                    transporteur: transporteur,
                                    deviseValue: "GNF");

                                share();
                              },
                              child: const Row(
                                children: [
                                  SizedBox(
                                    width: 12,
                                  ),
                                  Icon(
                                    Icons.share,
                                    color: Colors.white,
                                  ),
                                  SizedBox(
                                    width: 3,
                                  ),
                                  Text(
                                    "Partager",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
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
      case "tag_SELECTION_FACTURE_CLIENT_API":
        int id = int.tryParse(responseData[0]["id"] ?? "0") ?? 0;
        String nom = responseData[0]["nom"] ?? "";
        String prenom = responseData[0]["prenom"] ?? "";
        String telephone = responseData[0]["telephone"] ?? "";
        String addresse = responseData[0]["addresse"] ?? "";
        client = Client(
            id: id,
            nom: nom,
            prenom: prenom,
            telephone: telephone,
            addresse: addresse);
        setState(() {
          detailsFactureClient = DetailsFactureClient(client: client);
        });

        break;
      case "tag_SELECTION_FACTURE_DETAILS_API":
        items.clear();

        for (var element in responseData) {
          String designation = element["designation_produit"] ?? "";
          String methode = element["methode_fourniture"] ?? "";
          double prix = double.tryParse(element["prix"] ?? "0.0") ?? 0.0;

          int quantite = int.tryParse(element["quantite"] ?? "0") ?? 0;
          int id = int.tryParse(element["id"] ?? "0") ?? 0;
          double totale = double.tryParse(element["totale"] ?? "0.0") ?? 0.0;
          String devise = element["produit_devise"] ?? "";

          ItemRow item = ItemRow.fromFactureList(
            designation: designation,
            methode: methode,
            prix: prix,
            quantite: quantite,
            totale: totale,
            id: id,
            devise: devise,
          );

          setState(() {
            items.add(item);
          });
        }

        break;

      case "tag_SELECT_HISTORIQUE_PAIEMENT":
        paiements.clear();
        for (var element in responseData) {
          PaiementModel paiementModel = PaiementModel.fromJson(element);
          paiements.add(paiementModel);
        }

        break;

      case "tag_SELECT_ENTREPRISE_HEADER_FOOTER":
        if (responseData.isEmpty) {
          entrepriseHeaderFooterModel = EntrepriseHeaderFooterModel(
            entrepriseId: user!.entreprise_id,
            id: 0,
            header: "Image",
            footer: "Image",
          );
        } else {
          var element = responseData[0];
          entrepriseHeaderFooterModel =
              EntrepriseHeaderFooterModel.fromMap(element);
        }

        break;

      default:
        // Case non gérée
        break;
    }

    setState(() {
      isDataCharging = false;
    });
  }
}
