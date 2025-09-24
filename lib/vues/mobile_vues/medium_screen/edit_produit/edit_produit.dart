import 'dart:io';

import 'package:custom_text_form_field_plus/custom_text_form_field_plus.dart';
import 'package:flutter/material.dart';

import 'package:image_picker/image_picker.dart';

import '../../../../engine/entite/Physical/categorie.dart';
import '../../../../engine/entite/Physical/devise.dart';
import '../../../../engine/entite/Physical/produit.dart';
import '../../../../engine/entite/Physical/stock.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';

import '../../../../utils/custom_textfield_column.dart';
import '../../../../utils/searchable_text_field.dart';
import '../../widgets/basic/BuildImage.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';

import '../home/home.dart';

class EditProduit extends StatefulWidget {
  static String routeName = "/edit_product";

  const EditProduit({super.key});
  @override
  State<EditProduit> createState() => _EditProduitState();
}

class _EditProduitState extends State<EditProduit> implements Observateur {
  TextEditingController designationController = TextEditingController();
  TextEditingController categorieController = TextEditingController();
  TextEditingController prixController = TextEditingController();
  TextEditingController quantiteController = TextEditingController();

  TextEditingController descriptionController = TextEditingController();
  TextEditingController stockController = TextEditingController();
  TextEditingController deviseController = TextEditingController();
  TextEditingController quantiteParCartonController = TextEditingController();
  TextEditingController prixAchatController = TextEditingController();

  File? selectImage;
  late Model _model;
  List<Categorie> categories = [];
  List<Stock> stocks = [];
  List<Devise> devises = [];

  bool isImageCliked = false;
  bool isImageCharged = false;
  bool _isButtonEnabled = true;
  bool isDataCharging = true;

  bool isPopulated = false;

  Produit? produit;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  User? user;

  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";
  String? imageName;
  int stockId = 0, categorieID = 0, deviseID = 0;

  String ancienneQuantite = "0";

  Future pickImageFromGallery() async {
    final returnedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImage == null) return;

    final imagePath = returnedImage.path;
    final imageFile = File(imagePath);

    setState(() {
      selectImage = imageFile;
      isImageCliked = true;
      BuildImage.sendImageFromFile(
          _model, "Produits", "tag_ADD_IMAGE_PRODUCT_API", imageFile);
    });
  }

  @override
  void initState() {
    super.initState();
    _afterInit();
    _getEnterpriseId();
  }

  bool enableButton() {
    return _isButtonEnabled;
    /* if (isImageCliked && !isImageCharged) {
      return false;
    } else if (isImageCliked && isImageCharged) {
      return true;
    } else {
      return _isButtonEnabled;
    }*/
  }

  _getEnterpriseId() async {
    int? enterpriseId = await User.getEnterpriseIdFromPrefs();
    if (enterpriseId != null) {
      _model.selectionStocs(this, enterpriseId.toString());
    }
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    _model.selectionCategorie(this);
    _model.selectionDevise(this);

    user = await User.loadFromPrefs();

    setState(() {});
  }

  @override
  void dispose() {
    super.dispose();
    designationController.dispose();
    categorieController.dispose();
    prixController.dispose();
    quantiteController.dispose();
    descriptionController.dispose();
    stockController.dispose();
    deviseController.dispose();
    quantiteParCartonController.dispose();
    prixAchatController.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    produit = args["produit"];
    imageName = produit!.image;
  }

  populateExistingValue() {
    if (!isPopulated) {
      double realQuantity = produit!.qtCarton != 0
          ? (produit!.quantite / produit!.qtCarton.toDouble()).toDouble()
          : produit!.quantite.toDouble();

      designationController.text = produit!.designation;
      prixController.text = produit!.prix.toString();
      quantiteController.text = realQuantity.toString();
      ancienneQuantite = realQuantity.toString();
      quantiteParCartonController.text = produit!.qtCarton.toString();
      prixAchatController.text = produit!.prixAchat.toString();
      descriptionController.text = produit!.description.toString();

      stockController.text =
          stocks.firstWhere((stock) => stock.id == produit!.stockID).nom;

      categorieController.text = categories
          .firstWhere((categorie) => categorie.id == produit!.categorieID)
          .nom;

      deviseController.text = produit!.devise;

      stockId = produit!.stockID;
      categorieID = produit!.categorieID;
      deviseID =
          devises.firstWhere((devise) => devise.devise == produit!.devise).id;
    }
  }

  updateProduit(BuildContext context) async {
    String designation = designationController.text;
    String prix = prixController.text;
    String quantite = quantiteController.text;
    String qpt = quantiteParCartonController.text;
    String description =
        descriptionController.text.isEmpty ? "" : descriptionController.text;
    String devise = deviseController.text;
    String prixAchat = prixAchatController.text;

    if (_formKey.currentState!.validate()) {
      if (categorieID == 0) {
        showScaffoldMessage(
          context,
          "Vous devez sélectionné une catégorie",
          const Icon(
            Icons.error,
            color: Colors.white,
          ),
          MyStyle.night,
        );
        return;
      }

      if (stockId == 0) {
        showScaffoldMessage(
          context,
          "Vous devez sélectionné un stock",
          const Icon(
            Icons.error,
            color: Colors.white,
          ),
          MyStyle.night,
        );
        return;
      }

      if (deviseID == 0) {
        showScaffoldMessage(
          context,
          "Vous devez sélectionné une dévise",
          const Icon(
            Icons.error,
            color: Colors.white,
          ),
          MyStyle.night,
        );
        return;
      }

      setState(() {
        _isButtonEnabled = false;
      });
      bool reponse = await _model.updateProduit(
          this,
          produit!.id.toString(),
          categorieID.toString(),
          stockId.toString(),
          quantite,
          designation,
          description,
          prix,
          qpt,
          devise,
          imageName!,
          prixAchat);

      bool historiqueStockResponse = await _model.addHistoriqueStock(
        obs: this,
        realisateurId: user!.id.toString(),
        quantite: ancienneQuantite,
        nouvelleQuantite: quantite,
        prix: prix,
        stock: stockId.toString(),
        stockMigration: "",
        numeroAction: "2",
        produitId: produit!.id.toString(),
      );

      if (reponse && historiqueStockResponse) {
        showScaffoldMessage(
          context,
          "Produit Modifier avec succés ",
          const Icon(
            Icons.check,
            color: Colors.white,
          ),
          MyStyle.cambridgeBlue,
        );
        designationController.clear();
        categorieController.clear();
        prixController.clear();
        quantiteController.clear();

        descriptionController.clear();
        stockController.clear();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const Home(initialIndex: 1),
          ),
        );
      } else {
        showScaffoldMessage(
          // ignore: use_build_context_synchronously
          context,
          "Erreur",
          const Icon(
            Icons.close,
            color: Colors.white,
          ),
          Colors.redAccent,
        );
        setState(() {
          _isButtonEnabled = true; // Réactiver le bouton après la mise à jour
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isDataCharging
          ? Center(
              child: CircularProgressIndicator(
                color: MyStyle.cambridgeBlue,
              ),
            )
          : Padding(
              padding: MediaQuery.of(context).size.height >= 1000
                  ? const EdgeInsets.symmetric(horizontal: 150)
                  : const EdgeInsets.all(10),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 40,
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
                      Text(
                        "Modifier un produit",
                        style: TextStyle(
                            fontSize: 18,
                            color: MyStyle.night,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      if (isImageCliked && !isImageCharged) ...{
                        const CircularProgressIndicator(
                          color: Colors.black,
                        ),
                      },
                      if ((isImageCliked && isImageCharged) ||
                          (!isImageCliked && !isImageCharged)) ...{
                        Align(
                          alignment: Alignment.center,
                          child: Stack(
                            children: [
                              Container(
                                height: 130,
                                width: 130,
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(width: 3, color: Colors.white),
                                  boxShadow: [
                                    BoxShadow(
                                      spreadRadius: 2,
                                      blurRadius: 10,
                                      color: Colors.black
                                          .withAlpha((0.1 * 255).toInt()),
                                    )
                                  ],
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: selectImage != null
                                        ? FileImage(selectImage!)
                                            as ImageProvider<Object>
                                        : produit!.image == "Image"
                                            ? const AssetImage(
                                                    "assets/images/produits/ordinateur.jpg")
                                                as ImageProvider
                                            : NetworkImage(
                                                "$basePah/${produit!.image}"),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: InkWell(
                                  onTap: () {
                                    pickImageFromGallery();
                                  },
                                  child: Container(
                                    height: 40,
                                    width: 40,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            width: 2, color: Colors.white),
                                        color: MyStyle.night),
                                    child: const Icon(
                                      Icons.edit,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      },
                      const SizedBox(
                        height: 40,
                      ),
                      CustomTextFieldColumn(
                        title: "Désignation",
                        customtextfield: CustomTextFormField(
                          controller: designationController,
                          keyboardType: TextInputType.name,
                          hintText: 'Entrer la désignation',
                          validator: (String? value) =>
                              Validations.emptyValidation(value),
                        ),
                      ),
                      CustomSearchableDropDownField(
                        items: categories
                            .map((categorie) => categorie.nom)
                            .toList(),
                        title: "Catégorie",
                        hintText: "Selectionner une catégorie",
                        dropdownSearchFieldController: categorieController,
                        onSuggestionSelected: (suggestion) {
                          categorieID = categories
                              .firstWhere(
                                  (category) => category.nom == suggestion)
                              .id;
                          categorieController.text = suggestion;
                        },
                        onChanged: (value) {
                          if (categories.every((item) => item.nom != value)) {
                            categorieID = 0;
                          }
                        },
                      ),
                      CustomSearchableDropDownField(
                        items:
                            stocks.map((categorie) => categorie.nom).toList(),
                        title: "Stock",
                        hintText: "Selectionner un stock",
                        dropdownSearchFieldController: stockController,
                        onSuggestionSelected: (suggestion) {
                          stockId = stocks
                              .firstWhere((stock) => stock.nom == suggestion)
                              .id;
                          stockController.text = suggestion;
                        },
                        onChanged: (value) {
                          if (stocks.every((item) => item.nom != value)) {
                            stockId = 0;
                          }
                        },
                      ),
                      CustomTextFieldColumn(
                        title: "Prix de vente",
                        customtextfield: CustomTextFormField(
                          controller: prixController,
                          keyboardType: TextInputType.number,
                          hintText: 'Entrer le prix de vente',
                          validator: (String? value) =>
                              Validations.emptyValidation(value),
                        ),
                      ),
                      CustomTextFieldColumn(
                        title: "Prix  d'achat",
                        customtextfield: CustomTextFormField(
                          controller: prixAchatController,
                          keyboardType: TextInputType.number,
                          hintText: "Entrer le prix d'achat",
                          validator: (String? value) =>
                              Validations.emptyValidation(value),
                        ),
                      ),
                      CustomSearchableDropDownField(
                        items: devises
                            .map((categorie) => categorie.devise)
                            .toList(),
                        title: "Dévise",
                        hintText: "Selectionner la dévise la dévise",
                        dropdownSearchFieldController: deviseController,
                        onSuggestionSelected: (suggestion) {
                          deviseController.text = suggestion;
                          deviseID = 1;
                        },
                        onChanged: (value) {
                          if (devises.every((item) => item.devise != value)) {
                            deviseID = 0;
                          }
                        },
                      ),
                      CustomTextFieldColumn(
                        title: "Quantité",
                        customtextfield: CustomTextFormField(
                          controller: quantiteController,
                          keyboardType: TextInputType.number,
                          hintText: 'Entrer la quantité',
                          validator: (String? value) =>
                              Validations.emptyValidation(value),
                        ),
                      ),
                      CustomTextFieldColumn(
                        title: "Nombre de pièce par carton",
                        customtextfield: CustomTextFormField(
                          controller: quantiteParCartonController,
                          keyboardType: TextInputType.number,
                          hintText: 'Entrer le nombre de pièce par carton',
                          validator: (String? value) =>
                              Validations.emptyValidation(value),
                        ),
                      ),
                      CustomTextFieldColumn(
                        title: "Description",
                        customtextfield: CustomTextFormField(
                          minLines: 3,
                          maxLines: 3,
                          controller: descriptionController,
                          keyboardType: TextInputType.text,
                          hintText: 'Entrer la description',
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 50),
                        child: SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: MyStyle.night,
                            ),
                            onPressed: enableButton()
                                ? () => updateProduit(context)
                                : null,
                            child: const Text(
                              "Modifier le produit ",
                              style: TextStyle(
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
            ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_CATEGORIE_API":
        setState(() {
          for (var element in responseData) {
            int id = int.tryParse(element["id"] ?? "0") ?? 0;
            String nom = element["nom"] ?? "";

            Categorie cat = Categorie(id: id, nom: nom);
            categories.add(cat);
          }
        });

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

      case "tag_SELECTION_STOCKS_API":
        setState(() {
          for (var element in responseData) {
            int id = int.tryParse(element["id"] ?? "0") ?? 0;
            int entrepriseId =
                int.tryParse(element["entreprise_id"] ?? "0") ?? 0;
            String nom = element["nom"] ?? "";

            Stock stock = Stock(id: id, nom: nom, entreprise_id: entrepriseId);
            stocks.add(stock);
          }
        });

        break;
      case "tag_ADD_IMAGE_PRODUCT_API":
        if (responseData == "ERREURSIZE" ||
            responseData == "TYPEMIPYERROR" ||
            responseData == "ERRORDATA") {
          imageName = "Image";
          setState(() {});
        } else {
          imageName = responseData[0];

          setState(() {
            isImageCharged = true;
          });
        }

        break;
      default:
        // Case non gérée
        break;
    }
    populateExistingValue();
    setState(() {
      isPopulated = true;
      isDataCharging = false;
    });
  }
}
