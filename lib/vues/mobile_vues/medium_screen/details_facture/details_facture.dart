import 'dart:io';
import 'dart:math';

import 'package:custom_text_form_field_plus/custom_text_form_field_plus.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/material.dart';

import 'package:flutter/foundation.dart';

import '../../../../engine/entite/Physical/client.dart';
import '../../../../engine/entite/Physical/commentaire_model.dart';
import '../../../../engine/entite/Physical/entreprise_header_footer_model.dart';
import '../../../../engine/entite/Physical/facture.dart';
import '../../../../engine/entite/Physical/historisation.dart';
import '../../../../engine/entite/Physical/item_row.dart';
import '../../../../engine/entite/Physical/paiement_model.dart';
import '../../../../engine/entite/Physical/transporteur_model.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';

import '../../../../providers/data_provider.dart';

import '../../../../utils/app_message.dart';

import '../../../../utils/custom_textfield_column.dart';
import '../../../../utils/global_functions.dart';
import '../../../../utils/my_style.dart';

import '../edit_facture/edit_facture.dart';

import 'widgets/beneficeAndAddPaiementWidget.dart';

import 'widgets/commentaireWidget.dart';
import 'widgets/customBottomSheetCreateLivreur.dart';
import 'widgets/details_facture_client.dart';
import 'widgets/facture_contents.dart';
import 'widgets/facture_header.dart';
import 'widgets/facture_titles.dart';
import 'widgets/handlePdfWidget.dart';
import 'widgets/historiqueAndListPaiementWidget.dart';

import 'widgets/total_widget.dart';

class DetailsFacture extends StatefulWidget {
  static String routeName = "/details_facture";

  const DetailsFacture({super.key});

  @override
  _DetailsFactureState createState() => _DetailsFactureState();
}

class _DetailsFactureState extends State<DetailsFacture>
    implements Observateur {
  List<ItemRow> generateItemRowList() {
    final random = Random();
    final List<ItemRow> itemRows = [];

    for (int i = 0; i < 36; i++) {
      itemRows.add(ItemRow(
        designation: 'Produit $i',
        methode: "Unité",
        prix: 1200000,
        quantite: random.nextInt(50) + 1,
        mtp_id: random.nextInt(100),
        mf_id: random.nextInt(100),
        produit_id: random.nextInt(1000),
      ));
    }

    return itemRows;
  }

  Facture? facture;
  String? fromEntreprise;
  Historisation historisation = Historisation.fromNothing();
  late DataProvider _dataProvider;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TransporteurModel transporteur = TransporteurModel.init();

  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";
  late Model _model;
  User? user = User.fromNullVallue();
  bool isDataCharging = true;
  String fileName = "";

  String deviseValue = "GNF";

  TextEditingController nomController = TextEditingController();
  TextEditingController prenomController = TextEditingController();
  TextEditingController contactController = TextEditingController();
  TextEditingController adresseCOntroller = TextEditingController();

  late DetailsFactureClient detailsFactureClient;
  List<ItemRow> items = [];
  List<ItemRow> onStockItems = [];
  List<ItemRow> notInStockItems = [];
  List<PaiementModel> paiements = [];
  List<CommentaireModel> commentaires = [];
  Client client =
      Client(id: 0, nom: "", prenom: "", telephone: "", addresse: "");
  late EntrepriseHeaderFooterModel entrepriseHeaderFooterModel;

  @override
  void initState() {
    super.initState();
    client = Client(id: 0, nom: "", prenom: "", telephone: "", addresse: "");
    detailsFactureClient = DetailsFactureClient(client: client);
    _dataProvider = Provider.of<DataProvider>(context, listen: false);
  }

  onClick(Historisation hist) {
    showOptionsBottomSheet(
      context: context,
      historisation: hist,
      facture: facture!,
    );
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
    _model.selectionFactureDetailsForProductNotInStock(
        this, facture!.commande_id.toString());
    _model.selectionFactureLastHistorisation(this, facture!.id.toString());
    _model.selectHistoriquePaiements(
      this,
      facture!.id.toString(),
    );

    _model.selectFactureTransporteur(
      this,
      facture!.id.toString(),
    );

    _model.selectFactureCommentaires(
      this,
      facture!.id.toString(),
    );

    _afterInit();
  }

  _afterInit() async {
    user = await User.loadFromPrefs();

    _model.selectEntrepriseHeaderFooter(this, facture!.entrepriseId.toString());
    entrepriseHeaderFooterModel = EntrepriseHeaderFooterModel(
      entrepriseId: user!.entreprise_id,
      id: 0,
      header: "Image",
      footer: "Image",
    );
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

    // Définir le chemin du fichier PDF
    String pdfPath = '$path/$fileName';

    // Vérifier si le fichier existe
    final file = File(pdfPath);
    if (await file.exists()) {
      try {
        // Créer une instance de `XFile` avec le chemin du fichier
        final xfile = XFile(pdfPath);

        // Utiliser `share_plus` pour partager le fichier
        await Share.shareXFiles([xfile]);
      } catch (e) {
        // Gérer les erreurs potentielles
        // print('Erreur lors du partage : $e');
      }
    } else {
      // Afficher un message si le fichier n'existe pas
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

  _deliverOneFacture() async {
    bool? isConfirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmation'),
          content: const Text(
              'Êtes-vous sûr de vouloir livrer cette facture ? Cette action est irréversible.'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(true);
              },
              child: const Text('Confirmer'),
            ),
          ],
        );
      },
    );

    if (isConfirmed ?? false) {
      bool response = await _model.deliverFacture(
        this,
        facture!.id.toString(),
        user!.id.toString(),
      );

      if (response) {
        setState(() {
          facture!.isDelivred = true;
        });
        showScaffoldMessage(
          context,
          "Facture livrée",
          const Icon(Icons.check),
          MyStyle.cambridgeBlue,
        );
      }
    }
  }

  onConfirmUpdateBon() async {
    if (formKey.currentState!.validate()) {
      if (transporteur.id == 0) {
        showScaffoldMessage(
          // ignore: use_build_context_synchronously
          context,
          "Réactualiser la page des factures pour pouvoir modifier",
          const Icon(
            Icons.check,
            color: Colors.white,
          ),
          MyStyle.night,
        );

        return;
      }
      String dateCreation = transporteur.dateCreation;
      int id = transporteur.id;

      bool confirmResponse = await _model.updateFactureLivreur(
        this,
        transporteur.id.toString(),
        prenomController.text,
        nomController.text,
        contactController.text,
        adresseCOntroller.text,
      );

      if (confirmResponse) {
        transporteur = TransporteurModel(
          id: id,
          factureId: facture!.id,
          nom: nomController.text,
          adresse: adresseCOntroller.text,
          contact: contactController.text,
          prenom: prenomController.text,
          dateCreation: dateCreation,
        );
        showScaffoldMessage(
          // ignore: use_build_context_synchronously
          context,
          "Bon de livraison modifié",
          const Icon(
            Icons.check,
            color: Colors.white,
          ),
          MyStyle.cambridgeBlue,
        );

        Navigator.pop(context);
        setState(() {});
      } else {
        showScaffoldMessage(
          // ignore: use_build_context_synchronously
          context,
          "Erreur lors de la modification",
          const Icon(
            Icons.close,
            color: Colors.white,
          ),
          Colors.redAccent,
        );
      }
    }
  }

  onConfirmBonLivraison() async {
    if (formKey.currentState!.validate()) {
      bool confirmResponse = await _model.addFactureLivreur(
        this,
        facture!.id.toString(),
        prenomController.text,
        nomController.text,
        contactController.text,
        adresseCOntroller.text,
      );

      if (confirmResponse) {
        String dateCreation = DateFormat('yyyy-MM-dd').format(DateTime.now());

        transporteur = TransporteurModel(
          id: 0,
          factureId: facture!.id,
          nom: nomController.text,
          adresse: adresseCOntroller.text,
          contact: contactController.text,
          prenom: prenomController.text,
          dateCreation: formatDate(dateCreation),
        );
        showScaffoldMessage(
          // ignore: use_build_context_synchronously
          context,
          "Bon de livraison généré",
          const Icon(
            Icons.check,
            color: Colors.white,
          ),
          MyStyle.cambridgeBlue,
        );

        // ignore: use_build_context_synchronously
        Navigator.pop(context);
        setState(() {});
      } else {
        showScaffoldMessage(
          // ignore: use_build_context_synchronously
          context,
          "Erreur lors de la génération",
          const Icon(
            Icons.close,
            color: Colors.white,
          ),
          Colors.redAccent,
        );
      }
    }
  }

  _cancelFacture() async {
    // Contrôleur pour gérer la saisie du commentaire
    TextEditingController commentController = TextEditingController();

    bool? isConfirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Annulation'),
          content: Column(
            mainAxisSize: MainAxisSize
                .min, // Pour éviter que la boîte de dialogue ne prenne trop de place
            children: [
              const Text(
                'Êtes-vous sûr de vouloir annuler cette facture ? Cette action est irréversible.',
              ),
              const SizedBox(height: 10), // Espacement
              CustomTextFieldColumn(
                title: "Commentaire(Facultatif)",
                customtextfield: CustomTextFormField(
                  controller: commentController,
                  keyboardType: TextInputType.name,
                  maxLines: 3,
                  minLines: 3,
                  hintText: 'Ecrivez un commentaire',
                  validator: (String? value) =>
                      Validations.emptyValidation(value),
                ),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false); // Annuler l'action
              },
              child: Text(
                'Annuler',
                style: TextStyle(
                  color: MyStyle.night,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(true); // Confirmer l'action
              },
              child: const Text(
                'Confirmer',
                style: TextStyle(
                  color: Colors.redAccent,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (isConfirmed ?? false) {
      bool response = await _model.cancelFacture(
        this,
        facture!.id.toString(),
        user!.id.toString(),
      );

      if (commentController.text.isNotEmpty) {
        await _model.addCommentaireForFacture(
          this,
          facture!.id.toString(),
          "2",
          commentController.text,
          user!.id.toString(),
        );
      }

      if (response) {
        for (var item in onStockItems) {
          await _model.updateProduitQuantityAfterCancel(
            this,
            item.produit_id.toString(),
            item.quantite.toString(),
            item.coefficient.toString(),
          );
        }
        setState(() {
          facture!.isCanceled = true;
        });
        showScaffoldMessage(
          context,
          "Facture annulée",
          const Icon(Icons.check),
          MyStyle.cambridgeBlue,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            FontAwesomeIcons.arrowLeft,
            color: MyStyle.night,
          ),
        ),
        centerTitle: true,
        title: facture!.isDelivred
            ? Container(
                clipBehavior: Clip.antiAliasWithSaveLayer,
                decoration: BoxDecoration(
                  color: MyStyle.cambridgeBlue,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Text(
                        "Facture livrée", // Texte pour "livrée"
                        style: TextStyle(
                          color: MyStyle.night,
                          fontSize: 16,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : facture!.isCanceled // Vérifiez si la facture est annulée
                ? Container(
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: Text(
                            "Facture annulée",
                            style: TextStyle(
                              color: MyStyle.night,
                              fontSize: 16,
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : null,
        actions: [
          if (facture!.total == facture!.reste_payer &&
              !facture!.isCanceled &&
              !facture!.isDelivred &&
              !facture!.isDeleted) ...{
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: MyStyle.cambridgeBlue,
                ),
                onPressed: () {
                  _dataProvider.setItems(items);
                  _dataProvider.setCommandId(facture!.commande_id);
                  _dataProvider.setEditedFacture(facture!);

                  Navigator.pushNamed(
                    context,
                    EditFacture.routeName,
                  );
                },
                child: const Text(
                  "Editer",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          }
        ],
      ),
      body: isDataCharging
          ? Center(
              child: CircularProgressIndicator(
                color: MyStyle.cambridgeBlue,
              ),
            )
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FactureHeader(
                      facture: facture!,
                      basePah: basePah,
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    detailsFactureClient,
                    const SizedBox(
                      height: 40,
                    ),
                    const FactureTitles(),
                    FactureContents(
                      items: items,
                      fromEntreprise: fromEntreprise,
                      user: user!,
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    TotalWidget(
                      facture: facture!,
                      deviseValue: deviseValue,
                    ),
                    SizedBox(
                      height: !facture!.isCanceled ? 35 : 0,
                    ),
                    Beneficeandaddpaiementwidget(
                      facture: facture!,
                      user: user!,
                      fromEntreprise: fromEntreprise,
                    ),
                    SizedBox(height: !facture!.isCanceled ? 50 : 0),
                    Handlepdfwidget(
                      items: generateItemRowList(),
                      facture: facture!,
                      client: client,
                      paiements: paiements,
                      fileName: fileName,
                      entrepriseHeaderFooterModel: entrepriseHeaderFooterModel,
                      transporteur: transporteur,
                      deviseValue: deviseValue,
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    Historiqueandlistpaiementwidget(
                      facture: facture!,
                      fromEntreprise: fromEntreprise,
                      paiements: paiements,
                      user: user!,
                      historisation: historisation,
                      isPaiementEditable: (historisation.montant > 0 &&
                          historisation.userID == user!.id),
                    ),
                    CommentaireWidget(
                      fromEntreprise: fromEntreprise,
                      user: user!,
                      facture: facture!,
                      commentaires: commentaires,
                    ),
                    if (fromEntreprise != null &&
                        user!.type_user_id != 1 &&
                        !facture!.isCanceled &&
                        !facture!.isDelivred &&
                        !facture!.isDeleted) ...{
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          GestureDetector(
                            onTap: () {
                              _deliverOneFacture();
                            },
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.4,
                              height: MediaQuery.of(context).size.height * 0.06,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                gradient: LinearGradient(
                                  colors: [
                                    MyStyle.antiflashWhite,
                                    MyStyle.cambridgeBlue,
                                  ],
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  "Livrer la facture",
                                  style: TextStyle(
                                    color: MyStyle.night,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          if (facture!.total == facture!.reste_payer &&
                              !facture!.isDeleted) ...{
                            GestureDetector(
                              onTap: () {
                                _cancelFacture();
                              },
                              child: Container(
                                width: MediaQuery.of(context).size.width * 0.4,
                                height:
                                    MediaQuery.of(context).size.height * 0.06,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: Colors.redAccent,
                                ),
                                child: const Center(
                                  child: Text(
                                    "Annuler la facture",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          }
                        ],
                      )
                    },
                    if (facture!.isDelivred &&
                        transporteur.nom.isEmpty &&
                        !facture!.isDeleted) ...{
                      Align(
                        alignment: Alignment.center,
                        child: ElevatedButton(
                          onPressed: () {
                            customBottomSheetCreateLivreur(
                              context: context,
                              title: "Générer un bon de livraison",
                              message:
                                  "Entrez les informations du transporteur",
                              prenomController: prenomController,
                              nomController: nomController,
                              contactController: contactController,
                              adresseCOntroller: adresseCOntroller,
                              formKey: formKey,
                              onConfirm: onConfirmBonLivraison,
                            );
                          },
                          child: Text(
                            "Générer un bon de livraison",
                            style: TextStyle(
                                color: MyStyle.night,
                                fontWeight: FontWeight.w700,
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.033),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                    },
                    if (facture!.isDelivred &&
                        transporteur.nom.isNotEmpty &&
                        !facture!.isDeleted) ...{
                      Align(
                        alignment: Alignment.center,
                        child: ElevatedButton(
                          onPressed: () {
                            prenomController.text = transporteur.prenom;
                            nomController.text = transporteur.nom;
                            contactController.text = transporteur.contact;
                            adresseCOntroller.text = transporteur.adresse;

                            customBottomSheetCreateLivreur(
                              context: context,
                              title: "Modifier le bon de livraison",
                              message:
                                  "Modifier les informations du transporteur",
                              prenomController: prenomController,
                              nomController: nomController,
                              contactController: contactController,
                              adresseCOntroller: adresseCOntroller,
                              formKey: formKey,
                              onConfirm: onConfirmUpdateBon,
                            );
                          },
                          child: Text(
                            "Modifier le bon de livraison",
                            style: TextStyle(
                                color: MyStyle.night,
                                fontWeight: FontWeight.w700,
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.033),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                    },
                    if (transporteur.nom.isNotEmpty && !facture!.isDeleted) ...{
                      Handlepdfwidget(
                        items: items,
                        facture: facture!,
                        client: client,
                        paiements: paiements,
                        fileName: fileName,
                        entrepriseHeaderFooterModel:
                            entrepriseHeaderFooterModel,
                        isBonDeLivraison: true,
                        transporteur: transporteur,
                        voirText: "Voir le bon",
                        partagerText: "Partager le bon",
                        deviseValue: deviseValue,
                      ),
                    },
                    const SizedBox(
                      height: 15,
                    ),
                    if (facture!.isCanceled && !facture!.isDeleted) ...{
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: TextButton(
                          onPressed: () {
                            showDialogToDeleteFacture(
                              context: context,
                              onClick: () {
                                deleteOneFacture(
                                  context: context,
                                  model: _model,
                                  facture: facture!,
                                  obs: this,
                                );
                                Navigator.of(context, rootNavigator: true)
                                    .pop();
                              },
                            );
                          },
                          child: Text(
                            "Supprimer la facture",
                            style: TextStyle(
                              color: Colors.redAccent,
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.04,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    },
                    if (!facture!.isDeleted &&
                        facture!.reste_payer != facture!.total &&
                        !facture!.isCanceled &&
                        !facture!.isDelivred) ...{
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: TextButton(
                          onPressed: () {
                            showDialogToDeleteFacture(
                              context: context,
                              title: "Mise en corbeille",
                              message:
                                  "Êtes-vous sûr de vouloir mettre cette facture dans la corbeille ? Vous pourrez la restaurer dans les 6 prochains mois avant sa suppression définitive.",
                              onClick: () {
                                putFactureOnCorbeille(
                                  context: context,
                                  model: _model,
                                  facture: facture!,
                                  obs: this,
                                );
                                Navigator.of(context, rootNavigator: true)
                                    .pop();
                              },
                            );
                          },
                          child: Text(
                            "Mettre dans la corbeille",
                            style: TextStyle(
                              color: Colors.redAccent,
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.04,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      )
                    },
                  ],
                ),
              ),
            ),
    );
  }

  @override
  void update(var responseData, String tag) {
    items.clear();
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
        detailsFactureClient = DetailsFactureClient(client: client);

        break;

      case "tag_SELECT_HISTORIQUE_PAIEMENT":
        print("************");
        print(responseData);
        print("************");

        paiements.clear();
        for (var element in responseData) {
          PaiementModel paiementModel = PaiementModel.fromJson(element);
          paiements.add(paiementModel);
        }

        setState(() {});
        break;

      case "tag_SELECT_FACTURE_COMMENTAIRE":
        paiements.clear();
        for (var element in responseData) {
          CommentaireModel com = CommentaireModel.fromMap(element);
          commentaires.add(com);
        }

        break;

      case "tag_SELECTION_FACTURE_DETAILS_PRODUCT_NOT_IN_STOCK_API":
        notInStockItems.clear();
        for (var element in responseData) {
          String designation = element["designation"] ?? "";
          String devise = element["devise"] ?? "";
          String methode = element["methode"] ?? "";
          double prix = double.tryParse(element["prix"] ?? "0.0") ?? 0.0;

          int quantite = int.tryParse(element["quantite"] ?? "0") ?? 0;
          int id = int.tryParse(element["id"] ?? "0") ?? 0;
          double totale = double.tryParse(element["totale"] ?? "0.0") ?? 0.0;

          ItemRow item = ItemRow.fromFactureListForProductNotInStock(
            designation: designation,
            methode: methode,
            prix: prix,
            quantite: quantite,
            totale: totale,
            id: id,
            isForModification: true,
            devise: devise,
          );

          notInStockItems.add(item);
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

      case "tag_SELECT_FACTURE_TRANSPORTEUR":
        if (responseData.isEmpty) {
          transporteur = TransporteurModel.init();
        } else {
          var element = responseData[0];
          transporteur = TransporteurModel.fromMap(element);
        }

        break;

      case "tag_SELECTION_FACTURE_DETAILS_API":
        onStockItems.clear();
        for (var element in responseData) {
          String designation = element["designation_produit"] ?? "";
          String devise = element["produit_devise"] ?? "";
          String methode = element["methode_fourniture"] ?? "";
          double prix = double.tryParse(element["prix"] ?? "0.0") ?? 0.0;

          int quantite = int.tryParse(element["quantite"] ?? "0") ?? 0;
          int coefficient = int.tryParse(element["coefficient"] ?? "0") ?? 0;
          int produitId = int.tryParse(element["produit_id"] ?? "0") ?? 0;
          int id = int.tryParse(element["id"] ?? "0") ?? 0;
          int mtpId = int.tryParse(element["methode_produit_id"] ?? "0") ?? 0;

          double totale = double.tryParse(element["totale"] ?? "0.0") ?? 0.0;

          ItemRow item = ItemRow.fromFactureList(
              designation: designation,
              methode: methode,
              prix: prix,
              quantite: quantite,
              totale: totale,
              id: id,
              coefficient: coefficient,
              produit_id: produitId,
              isForModification: true,
              mtp_id: mtpId,
              devise: devise);

          onStockItems.add(item);
        }

        break;

      case "tag_SELECTION_FACTURE_LAST_HISTORISATION_API":
        var element = responseData[0];
        historisation = Historisation.fromMap(element);

        break;

      default:
        // Case non gérée
        break;
    }

    items.addAll(onStockItems);
    items.addAll(notInStockItems);

    if (onStockItems.isEmpty && notInStockItems.isNotEmpty) {
      deviseValue = notInStockItems[0].devise;
    } else {
      deviseValue = onStockItems[0].devise;
    }

    setState(() {
      isDataCharging = false;
    });
  }
}
