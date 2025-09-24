import 'dart:io';

import 'package:custom_text_form_field_plus/custom_text_form_field_plus.dart';
import 'package:flutter/material.dart';

import 'package:image_picker/image_picker.dart';

import '../../../../engine/entite/Physical/categorie.dart';
import '../../../../engine/entite/Physical/devise.dart';
import '../../../../engine/entite/Physical/stock.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';

import '../../../../utils/changeableCustomTextfieldColumn.dart';
import '../../../../utils/custom_textfield_column.dart';
import '../../../../utils/global_functions.dart';
import '../../../../utils/searchable_text_field.dart';
import '../../widgets/basic/BuildImage.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';

class CreateProduct extends StatefulWidget {
  static String routeName = "/create_product";

  const CreateProduct({super.key});
  @override
  State<CreateProduct> createState() => _CreateProductState();
}

class _CreateProductState extends State<CreateProduct> implements Observateur {
  TextEditingController designationController = TextEditingController();
  TextEditingController categorieController = TextEditingController();
  TextEditingController prixController = TextEditingController();
  TextEditingController quantiteController = TextEditingController();
  TextEditingController quantiteParCarton = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController stockController = TextEditingController();
  TextEditingController deviseController = TextEditingController();
  TextEditingController prixAchatController = TextEditingController();

  File? selectImage;
  late Model _model;
  List<Categorie> categories = [];
  List<Stock> stocks = [];
  List<Devise> devises = [];
  String categorieID = "";
  String stockId = "";
  String myDevise = "";
  bool isImageCharged = false;
  bool isTakeImageCliked = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  User? user;
  bool _isButtonEnabled = true;
  String imageName = "Image";

  bool enableButton() {
    return _isButtonEnabled;
    /* if (isTakeImageCliked && !isImageCharged) {
      return false;
    } else if (isTakeImageCliked && isImageCharged) {
      return true;
    } else {
      return _isButtonEnabled;
    }*/
  }

  Future pickImageFromGallery() async {
    final returnedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImage == null) return;

    final imagePath = returnedImage.path;
    final imageFile = File(imagePath);

    setState(() {
      selectImage = imageFile;

      isTakeImageCliked = true;
      BuildImage.sendImageFromFile(
          _model, "Produits", "tag_ADD_IMAGE_PRODUCT_API", imageFile);
    });
  }

  Future pickImageFromCamera() async {
    final returnedImage =
        await ImagePicker().pickImage(source: ImageSource.camera);
    if (returnedImage == null) return;

    final imagePath = returnedImage.path;
    final imageFile = File(imagePath);

    setState(() {
      selectImage = imageFile;
      isTakeImageCliked = true;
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

  insertProduct(BuildContext context) async {
    String designation = designationController.text;
    String prix = prixController.text;
    String quantite = quantiteController.text;
    String qpt = quantiteParCarton.text.isEmpty ? "0" : quantiteParCarton.text;
    String description =
        descriptionController.text.isEmpty ? "" : descriptionController.text;

    String prixAchat =
        prixAchatController.text.isEmpty ? "0" : prixAchatController.text;

    double achat = double.parse(prixAchat);
    double prixVente = double.parse(prix);

    if (_formKey.currentState!.validate()) {
      if (prixVente >= achat) {
        if (categorieID.isEmpty) {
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

        if (stockId.isEmpty) {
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

        if (myDevise.isEmpty) {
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
          _isButtonEnabled =
              false; // Désactiver le bouton lors de l'enregistrement
        });
        bool reponse = await _model.insertionProduct(
          this,
          categorieID,
          stockId,
          quantite,
          designation,
          description,
          prix,
          qpt,
          myDevise,
          imageName,
          prixAchat,
        );

        bool historiqueStockResponse = await _model.addHistoriqueStock(
          obs: this,
          realisateurId: user!.id.toString(),
          quantite: quantite,
          nouvelleQuantite: "",
          prix: prix,
          stock: stockId.toString(),
          stockMigration: "",
          numeroAction: "1",
          produitId: "",
        );

        setState(() {
          _isButtonEnabled = true; // Réactiver le bouton après l'enregistrement
        });

        if (reponse && historiqueStockResponse) {
          showScaffoldMessage(
            // ignore: use_build_context_synchronously
            context,
            "Produit Enregistré",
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
          quantiteParCarton.clear();
          descriptionController.clear();
          stockController.clear();
          Navigator.pop(context, true);
        } else {
          showScaffoldMessage(
            // ignore: use_build_context_synchronously
            context,
            "Erreur d'enregistrement",
            const Icon(
              Icons.close,
              color: Colors.white,
            ),
            Colors.redAccent,
          );
        }
      } else {
        showScaffoldMessage(
          context,
          "Le prix d'achat ne peut pas être supérieur au prix de vente",
          const Icon(
            Icons.error,
            color: Colors.white,
          ),
          MyStyle.night,
        );
      }
    }
  }

  @override
  void dispose() {
    designationController.dispose();
    categorieController.dispose();
    prixController.dispose();
    quantiteController.dispose();
    quantiteParCarton.dispose();
    descriptionController.dispose();
    stockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: MediaQuery.of(context).size.height >= 1000
            ? const EdgeInsets.symmetric(horizontal: 150, vertical: 40)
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
                  "Ajout d'un produit",
                  style: TextStyle(
                      fontSize: 18,
                      color: MyStyle.night,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 15,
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
                  items: categories.map((categorie) => categorie.nom).toList(),
                  title: "Catégorie",
                  hintText: "Selectionner une catégorie",
                  dropdownSearchFieldController: categorieController,
                  onSuggestionSelected: (suggestion) {
                    categorieID = categories
                        .firstWhere((category) => category.nom == suggestion)
                        .id
                        .toString();
                    categorieController.text = suggestion;
                  },
                ),
                CustomSearchableDropDownField(
                  items: stocks.map((categorie) => categorie.nom).toList(),
                  title: "Stock",
                  hintText: "Selectionner un stock",
                  dropdownSearchFieldController: stockController,
                  onSuggestionSelected: (suggestion) {
                    stockId = stocks
                        .firstWhere((stock) => stock.nom == suggestion)
                        .id
                        .toString();
                    stockController.text = suggestion;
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
                ChangeableCustomTextfieldColum(
                  trailingWidget: prixAchatController.text.isEmpty
                      ? IconButton(
                          onPressed: () {
                            showAlertIntoCreateProduct(
                              context: context,
                              message:
                                  "Sans le prix d'achat, les analyses financières, comme le calcul précis des bénéfices sur une facture, ne peuvent pas être garanties",
                            );
                          },
                          icon: Icon(
                            Icons.warning,
                            color: Colors.redAccent,
                            size: MediaQuery.of(context).size.width * 0.08,
                          ),
                        )
                      : null,
                  title: "Prix d'achat",
                  hintText: "Entrer le prix d'achat",
                  controller: prixAchatController,
                  onChanged: (value) {
                    setState(() {});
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
                ChangeableCustomTextfieldColum(
                  trailingWidget: (quantiteParCarton.text.isEmpty ||
                          int.parse(quantiteParCarton.text) <= 0)
                      ? IconButton(
                          onPressed: () {
                            showAlertIntoCreateProduct(
                              context: context,
                              message:
                                  "Le nombre de pièces par carton. Par exemple : 24 indique 24 pièces dans un carton. 0 signifie aucun carton, donc mettez toujours 0 pour un produit stocké en pièces ou unités",
                            );
                          },
                          icon: Icon(
                            Icons.info,
                            color: MyStyle.night,
                            size: MediaQuery.of(context).size.width * 0.08,
                          ),
                        )
                      : null,
                  title: "Nombre de pièce par carton",
                  hintText: "Entrer le nombre de pièce par carton",
                  controller: quantiteParCarton,
                  onChanged: (value) {
                    setState(() {});
                  },
                ),
                CustomSearchableDropDownField(
                  items: devises.map((categorie) => categorie.devise).toList(),
                  title: "Dévise",
                  hintText: "Selectionner la dévise la dévise",
                  dropdownSearchFieldController: deviseController,
                  onSuggestionSelected: (suggestion) {
                    deviseController.text = suggestion;
                    myDevise = suggestion;
                  },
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
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: pickImageFromCamera,
                      icon: const Icon(Icons.camera),
                      label: const Text("Camera"),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      onPressed: pickImageFromGallery,
                      icon: const Icon(Icons.image),
                      label: const Text("Galerie"),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                if (isTakeImageCliked && !isImageCharged) ...{
                  const CircularProgressIndicator(
                    color: Colors.black,
                  ),
                },
                if (selectImage != null &&
                    isTakeImageCliked &&
                    isImageCharged) ...{
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.8,
                    height: MediaQuery.of(context).size.height * 0.4,
                    child: Image.file(
                      selectImage!,
                      fit: BoxFit.cover,
                    ),
                  )
                },
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: enableButton()
                      ? () {
                          insertProduct(context);
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        enableButton() ? MyStyle.night : Colors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    enableButton() ? 'Enregistrer' : 'Enregistrement...',
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
                const SizedBox(height: 20),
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
  }
}
