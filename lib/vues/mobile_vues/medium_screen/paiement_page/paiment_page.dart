import 'dart:async';

import 'package:custom_text_form_field_plus/custom_text_form_field_plus.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:winnastock/engine/entite/Physical/souscription_model.dart';
import 'package:winnastock/utils/my_style.dart';

import '../../../../engine/entite/Physical/client.dart';
import '../../../../engine/entite/Physical/devise.dart';
import '../../../../engine/entite/Physical/item_row.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/custom_textfield_column.dart';
import '../../../../utils/global_functions.dart';
import '../../../../utils/searchable_text_field.dart';
import '../confirm_create_facture/widgets/confirm_item_row.dart';
import '../home/home.dart';
import 'widgets/mode_paiement_item.dart';

class PaimentPage extends StatefulWidget {
  const PaimentPage({super.key});

  static String routeName = "/paiement_page";

  @override
  State<PaimentPage> createState() => _PaimentPageState();
}

class _PaimentPageState extends State<PaimentPage> implements Observateur {
  TextEditingController montantController = TextEditingController();
  TextEditingController numeroEmetteurController = TextEditingController();
  TextEditingController numeroRecepteurController = TextEditingController();
  TextEditingController numeroChequeController = TextEditingController();
  TextEditingController emetteurChequeController = TextEditingController();
  TextEditingController compteEmetteurController = TextEditingController();
  TextEditingController compteRecepteurController = TextEditingController();
  TextEditingController commentaireController = TextEditingController();
  TextEditingController deviseController = TextEditingController();

  Completer<void>? _completer;
  Completer<void>? _secondCompletr;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  int activeIndex = 1;
  String type = "Espèce";
  String myDevise = "GNF";

  bool isDeviseSelected = false;

  bool allIsHorStock = false;
  List<Devise> devises = [];

  int commandeId = -13;

  List<ItemRow> params = [];
  Client? client;
  User? user = User.fromNullVallue();

  late int nombreFactureJour;
  late String dateDujour;
  SouscriptionModel souscription = SouscriptionModel(
    id: 0,
    nom: '',
    montant: 0,
    offres: [],
  );

  List<ConfirmItemRow> confirmItems = [];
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
    _model.selectionDevise(this);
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
    montantController.dispose();
    numeroEmetteurController.dispose();
    numeroRecepteurController.dispose();
    numeroChequeController.dispose();
    emetteurChequeController.dispose();
    compteEmetteurController.dispose();
    compteRecepteurController.dispose();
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

    allIsHorStock = params.every((item) => item.mtp_id == 0);

    if (confirmItems.isEmpty || confirmItems.length != params.length) {
      setupConfirmItems();
      setState(() {});
    }
  }

  dynamic fillDetails() {
    switch (activeIndex) {
      case 1:
        return {};

      case 2:
        return {
          "numero_emetteur": numeroEmetteurController.text,
          "numero_recepteur": numeroRecepteurController.text,
        };

      case 3:
        return {
          "emetteur_cheque": emetteurChequeController.text,
          "numero_cheque": numeroChequeController.text,
        };

      case 4:
        return {
          "compte_emetteur": compteEmetteurController.text,
          "compte_recepteur": compteRecepteurController.text,
        };

      default:
        return {};
    }
  }

  void insertFacture(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      if (confirmItems.isNotEmpty) {
        double totalFacture = calculateTotale();
        double montantPaye = montantController.text.isEmpty
            ? 0
            : double.parse(montantController.text);

        if (montantPaye <= totalFacture) {
          setState(() {
            _isButtonEnabled = false;
          });

          if (allIsHorStock && !isDeviseSelected) {
            showAlertIntoCreateProduct(
              context: context,
              message:
                  "Tous les produits de cette facture sont hors stock. Vous devez donc obligatoirement choisir une devise pour cette facture.",
            );
            setState(() {
              _isButtonEnabled = true;
            });

            return;
          }

          _completer = Completer<void>();
          _secondCompletr = Completer<void>();

          _model.nombreFactureJour(
            this,
            user!.entreprise_id.toString(),
          );

          _model.selectEntrepriseLastSouscription(
            this,
            user!.entreprise_id.toString(),
          );

          await _completer!.future;
          await _secondCompletr!.future;

          if (souscription.nom.isNotEmpty && souscription.status == 0) {
            showAlertIntoCreateProduct(
              context: context,
              message:
                  "Votre souscription n'est pas encore active. Veuillez contacter l'équipe WiseAndWinner pour effectuer le paiement et activer votre souscription.",
            );

            setState(() {
              _isButtonEnabled = true;
            });

            return;
          }

          if (souscription.nom.isNotEmpty) {
            if (nombreFactureJour < souscription.nbFactureJour!) {
              bool factureInsertiton = await _model.insertionFacture(
                this,
                totalFacture.toString(),
                client!.prenom,
                client!.nom,
                client!.telephone,
                client!.addresse,
                montantController.text.isEmpty
                    ? "none"
                    : montantController.text,
                user!.entreprise_id.toString(),
                user!.id.toString(),
                fillDetails().toString(),
                type,
                commentaireController.text,
              );

              bool tested = true;
              for (var item in params) {
                if (item.mtp_id == 0) {
                  bool insertionProduitNotInStock =
                      await _model.insertionMehodeProduitNotInStock(
                    this,
                    item.designation.toString(),
                    item.methode.toString(),
                    item.prix.toString(),
                    item.quantite.toString(),
                    item.totale.toString(),
                    commandeId.toString(),
                    myDevise,
                  );

                  bool historiqueStockResponse =
                      await _model.addHistoriqueStock(
                    obs: this,
                    realisateurId: user!.id.toString(),
                    quantite: item.quantite.toString(),
                    nouvelleQuantite: "",
                    prix: item.prix.toString(),
                    stock: "",
                    stockMigration: "",
                    numeroAction: "4",
                    produitId: "",
                  );

                  if (!insertionProduitNotInStock && !historiqueStockResponse) {
                    tested = false;
                  }
                } else {
                  bool insertionProduitMethode =
                      await _model.insertionMethodeCommande(
                    this,
                    item.mtp_id.toString(),
                    item.prix.toString(),
                    item.quantite.toString(),
                    item.totale.toString(),
                    commandeId.toString(),
                  );

                  bool historiqueStockResponse =
                      await _model.addHistoriqueStock(
                    obs: this,
                    realisateurId: user!.id.toString(),
                    quantite: item.quantite.toString(),
                    nouvelleQuantite: "",
                    prix: item.prix.toString(),
                    stock: "",
                    stockMigration: "",
                    numeroAction: "4",
                    produitId: item.produit_id.toString(),
                  );
                  if (!insertionProduitMethode && historiqueStockResponse) {
                    tested = false;
                  }
                }
              }

              if (commentaireController.text.isNotEmpty) {
                await _model.addCommentaireForFacture(
                  this,
                  "0",
                  "1",
                  commentaireController.text,
                  user!.id.toString(),
                );
              }

              if (factureInsertiton == true && tested == true) {
                showScaffoldMessage(
                  // ignore: use_build_context_synchronously
                  context,
                  "Facture Créée avec succès",
                  const Icon(
                    Icons.check,
                    color: Colors.white,
                  ),
                  MyStyle.cambridgeBlue,
                );

                FocusScope.of(context).unfocus();
                Navigator.push(
                  // ignore: use_build_context_synchronously
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Home(initialIndex: 2),
                  ),
                );
              } else {
                showScaffoldMessage(
                    // ignore: use_build_context_synchronously
                    context,
                    "erreur",
                    const Icon(
                      Icons.close,
                      color: Colors.white,
                    ),
                    Colors.redAccent);
                setState(() {
                  _isButtonEnabled = true;
                });
              }
            } else {
              showAlertIntoCreateProduct(
                context: context,
                message:
                    "Votre entreprise a atteint le nombre maximum de factures créables par jour."
                    "Pour augmenter cette limite, veuillez passer à une offre supérieure.",
              );

              setState(() {
                _isButtonEnabled = true;
              });
            }
          } else {
            showAlertIntoCreateProduct(
                context: context,
                message:
                    "Votre entreprise n’a pas encore souscrit à une offre. Veuillez choisir une offre pour profiter de nos services");

            setState(() {
              _isButtonEnabled = true;
            });
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                  "Le montant payé ne peut pas être supérieur au total de la facture"),
            ),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Il faut au moins un produit dans la facture"),
          ),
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
          "Paiement",
          style: TextStyle(
            color: MyStyle.night,
            fontWeight: FontWeight.w700,
            fontSize: MediaQuery.of(context).size.width * 0.045,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  "Totale du montant : ${calculateTotale()}",
                  style: TextStyle(
                    color: MyStyle.night,
                    fontWeight: FontWeight.w800,
                    fontSize: MediaQuery.of(context).size.width * 0.035,
                  ),
                ),
                CustomTextFieldColumn(
                  title: "Montant",
                  customtextfield: CustomTextFormField(
                    controller: montantController,
                    keyboardType: TextInputType.number,
                    hintText: 'Entrer le montant du paiement',
                    /*validator: (String? value) =>
                        Validations.contactNumberValidation(value),*/
                  ),
                ),
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text(
                      "Mode de paiement",
                      style: TextStyle(
                        color: MyStyle.night,
                        fontWeight: FontWeight.w800,
                        fontSize: MediaQuery.of(context).size.width * 0.035,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ModePaiementItem(
                      title: "Espèce",
                      iconData: FontAwesomeIcons.moneyBills,
                      isActive: activeIndex == 1,
                      onClick: () {
                        setState(() {
                          activeIndex = 1;
                          type = "Espèce";
                        });
                      },
                    ),
                    ModePaiementItem(
                      title: "OM",
                      iconData: FontAwesomeIcons.rightLeft,
                      isActive: activeIndex == 2,
                      onClick: () {
                        setState(() {
                          activeIndex = 2;
                          type = "OM";
                        });
                      },
                    ),
                    ModePaiementItem(
                      title: "Chèque",
                      iconData: FontAwesomeIcons.moneyCheckDollar,
                      isActive: activeIndex == 3,
                      onClick: () {
                        setState(() {
                          activeIndex = 3;
                          type = "Chèque";
                        });
                      },
                    ),
                    ModePaiementItem(
                      title: "Virement",
                      iconData: FontAwesomeIcons.buildingColumns,
                      isActive: activeIndex == 4,
                      onClick: () {
                        setState(() {
                          activeIndex = 4;
                          type = "Virement";
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                if (activeIndex == 2) ...{
                  CustomTextFieldColumn(
                    title: "Numéro émetteur",
                    customtextfield: CustomTextFormField(
                      controller: numeroEmetteurController,
                      keyboardType: TextInputType.number,
                      hintText: "numéro de téléphone de l'émetteur",
                      validator: (String? value) =>
                          Validations.contactNumberValidation(value),
                    ),
                  ),
                  CustomTextFieldColumn(
                    title: "Numéro récepteur",
                    customtextfield: CustomTextFormField(
                      controller: numeroRecepteurController,
                      keyboardType: TextInputType.number,
                      hintText: "numéro de téléphone du récepteur",
                      validator: (String? value) =>
                          Validations.contactNumberValidation(value),
                    ),
                  ),
                },
                if (activeIndex == 3) ...{
                  CustomTextFieldColumn(
                    title: "Emetteur",
                    customtextfield: CustomTextFormField(
                      controller: emetteurChequeController,
                      keyboardType: TextInputType.text,
                      hintText: "prénom et nom de l'émetteur",
                      validator: (String? value) =>
                          Validations.emptyValidation(value),
                    ),
                  ),
                  CustomTextFieldColumn(
                    title: "Numéro du chèque",
                    customtextfield: CustomTextFormField(
                      controller: numeroChequeController,
                      keyboardType: TextInputType.text,
                      hintText: "Numéro du chèque",
                      validator: (String? value) =>
                          Validations.emptyValidation(value),
                    ),
                  ),
                },
                if (activeIndex == 4) ...{
                  CustomTextFieldColumn(
                    title: "Compte émetteur",
                    customtextfield: CustomTextFormField(
                      controller: compteEmetteurController,
                      keyboardType: TextInputType.text,
                      hintText: "Numéro de compte  de l'émetteur",
                      validator: (String? value) =>
                          Validations.emptyValidation(value),
                    ),
                  ),
                  CustomTextFieldColumn(
                    title: "Compte récepteur",
                    customtextfield: CustomTextFormField(
                      controller: compteRecepteurController,
                      keyboardType: TextInputType.text,
                      hintText: "Numéro de compte du récepteur",
                      validator: (String? value) =>
                          Validations.emptyValidation(value),
                    ),
                  ),
                },
                const SizedBox(
                  height: 20,
                ),
                CustomTextFieldColumn(
                  title: "Commentaire (Facultatif)",
                  customtextfield: CustomTextFormField(
                    controller: commentaireController,
                    keyboardType: TextInputType.text,
                    hintText: "Ajouter un commentaire à la facture",
                  ),
                ),
                if (allIsHorStock) ...{
                  CustomSearchableDropDownField(
                    items:
                        devises.map((categorie) => categorie.devise).toList(),
                    title: "Dévise",
                    hintText: "Selectionner la dévise la dévise",
                    dropdownSearchFieldController: deviseController,
                    onSuggestionSelected: (suggestion) {
                      deviseController.text = suggestion;
                      myDevise = suggestion;

                      setState(() {
                        isDeviseSelected = true;
                      });
                    },
                  ),
                },
                const SizedBox(
                  height: 20,
                ),
                GestureDetector(
                  onTap: _isButtonEnabled
                      ? () async {
                          insertFacture(context);
                        }
                      : null,
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.06,
                    width: MediaQuery.of(context).size.width * 0.6,
                    decoration: BoxDecoration(
                      color: _isButtonEnabled ? MyStyle.night : Colors.grey,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: Text(
                        _isButtonEnabled ? "Valider" : "Validation ...",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: MediaQuery.of(context).size.width * 0.05,
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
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

      case "tag_NOMBRE_FACTURE_JOUR":
        var element = responseData[0];
        nombreFactureJour = int.parse(element["nb_factures_aujourdhui"]);
        dateDujour = element["date_du_jour"];

        if (_completer != null && !_completer!.isCompleted) {
          _completer!.complete();
        }

        break;

      case "tag_SELECT_ENTREPRISE_LAST_SOUSCRIPTION":
        if (responseData.isNotEmpty) {
          var element = responseData[0];
          souscription = SouscriptionModel.withDateAndStatusFromJson(element);
          if (_secondCompletr != null && !_secondCompletr!.isCompleted) {
            _secondCompletr!.complete();
          }
        } else {
          if (_secondCompletr != null && !_secondCompletr!.isCompleted) {
            _secondCompletr!.complete();
          }
        }
        break;

      case "tag_SELECTION_DEVISE_API":
        setState(() {
          for (var element in responseData) {
            int id = int.tryParse(element["id"] ?? "0") ?? 0;
            String devise = element["devise"] ?? "";

            Devise dev = Devise(id: id, devise: devise);
            devises.add(dev);
          }
        });

        break;

      default:
        // Case non gérée
        break;
    }

    setState(() {});
  }
}
