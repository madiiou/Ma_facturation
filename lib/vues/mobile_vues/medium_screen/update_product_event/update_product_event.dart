import 'dart:io';

import 'package:custom_text_form_field_plus/custom_text_form_field_plus.dart';
import 'package:flutter/material.dart';

import 'package:image_picker/image_picker.dart';

import '../../../../engine/entite/Physical/devise.dart';
import '../../../../engine/entite/Physical/evenement.dart';
import '../../../../engine/entite/Physical/produit.dart';

import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../utils/custom_textfield_column.dart';
import '../../../../utils/my_style.dart';
import '../../../../utils/searchable_text_field.dart';
import '../product_for_event/widgets/event_item.dart';
import '../sign_up/widgets/signup_textfield.dart';

class UpdateProductForEvent extends StatefulWidget {
  const UpdateProductForEvent({super.key});

  static String routeName = "/update_product_for_event";

  @override
  State<UpdateProductForEvent> createState() => _UpdateProductForEventState();
}

class _UpdateProductForEventState extends State<UpdateProductForEvent>
    implements Observateur {
  File? selectImage;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  List<Devise> devises = [];
  List<EventItem> items = [];
  List<Produit> produits = [];
  String? date, titre;
  late Model _model;
  Evenement? evenement;

  TextEditingController designationController = TextEditingController();
  TextEditingController prixController = TextEditingController();
  TextEditingController quantiteController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController deviseController = TextEditingController();

  final List<int> _availableIndices =
      List.generate(10000, (index) => index + 1);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    Map<String, dynamic>? arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (arguments != null) {
      titre = arguments["titre"];
      date = arguments["date"];
      evenement = arguments["evenement"];
    }
  }

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    _model.selectionDevise(this);
    _model.selectionEventProduct(this, evenement!.id.toString());

    populateList();
  }

  populateList() {
    for (var produit in produits) {
      final newItemIndex = _availableIndices.removeLast();
      EventItem item = EventItem(
        key: UniqueKey(),
        produit: produit,
        index: newItemIndex,
        onDelete: (int index) {
          setState(() {
            items.removeWhere((item) {
              return item.index == index;
            });
          });
        },
      );

      setState(() {
        items.add(item);
      });
    }
  }

  Future pickImageFromGallery() async {
    final returnedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImage == null) return;
    setState(() {
      selectImage = File(returnedImage.path);
    });
  }

  void addProductToList() {
    if (formKey.currentState!.validate()) {
      String designation = designationController.text;
      double quantite = double.tryParse(quantiteController.text) ?? 0;
      double prix = double.tryParse(prixController.text) ?? 0.0;
      String description = descriptionController.text;
      String devise = deviseController.text;

      Produit nouveauProduit = Produit.forEvent(
        designation: designation,
        description: description,
        quantite: quantite,
        devise: devise,
        prix: prix,
      );
      final newItemIndex = _availableIndices.removeLast();
      EventItem item = EventItem(
        key: UniqueKey(),
        produit: nouveauProduit,
        index: newItemIndex,
        onDelete: (int index) {
          setState(() {
            items.removeWhere((item) {
              return item.index == index;
            });
          });
        },
      );

      setState(() {
        items.add(item);
      });

      designationController.clear();
      quantiteController.clear();
      prixController.clear();
      descriptionController.clear();
      deviseController.clear();

      Navigator.of(context).pop();
    }
  }

  void myDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Align(
              alignment: Alignment.topCenter,
              child: Text(
                "Ajouter un produit",
                style: TextStyle(color: MyStyle.night),
              )),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    children: [
                      Container(
                        height: 130,
                        width: 130,
                        decoration: BoxDecoration(
                          border: Border.all(width: 3, color: Colors.white),
                          boxShadow: [
                            BoxShadow(
                              spreadRadius: 2,
                              blurRadius: 10,
                              color: Colors.black.withOpacity(0.1),
                            )
                          ],
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: selectImage != null
                                ? FileImage(selectImage!)
                                    as ImageProvider<Object>
                                : const AssetImage(
                                    "assets/images/produits/ordinateur.jpg"),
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
                                border:
                                    Border.all(width: 2, color: Colors.white),
                                color: MyStyle.cambridgeBlue),
                            child: const Icon(
                              Icons.edit,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  CustomTextFieldColumn(
                    title: "Designation",
                    customtextfield: CustomTextFormField(
                      controller: designationController,
                      keyboardType: TextInputType.text,
                      hintText: 'Veuillez saisir la designation',
                      validator: (String? value) =>
                          Validations.emptyValidation(value),
                    ),
                  ),
                  CustomTextFieldColumn(
                    title: "Quantite",
                    customtextfield: CustomTextFormField(
                      controller: quantiteController,
                      keyboardType: TextInputType.number,
                      hintText: 'Veuillez saisir la quantite du produit',
                      validator: (String? value) =>
                          Validations.contactNumberValidation(value),
                    ),
                  ),
                  CustomTextFieldColumn(
                    title: "Prix estimatif",
                    customtextfield: CustomTextFormField(
                      controller: prixController,
                      keyboardType: TextInputType.number,
                      hintText: 'Veuillez saisir le prix estimatif du produit',
                      validator: (String? value) =>
                          Validations.contactNumberValidation(value),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: CustomSearchableDropDownField(
                      items: devises.map((type) => type.devise).toList(),
                      title: "Devise",
                      hintText: "Entrer la devise",
                      dropdownSearchFieldController: deviseController,
                      onSuggestionSelected: (value) {
                        deviseController.text = value;
                      },
                    ),
                  ),
                  SignupTextField(
                    inputType: TextInputType.name,
                    obscur: false,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Veuillez saisir la description du produit';
                      }
                      return null;
                    },
                    controllerName: descriptionController,
                    inputName: "Description",
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      addProductToList();
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: MyStyle.cambridgeBlue),
                    child: const Text(
                      "Ajouter",
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Stack(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.9,
              width: MediaQuery.of(context).size.width,
              child: Column(
                children: [
                  const SizedBox(
                    height: 40,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(
                        width: 40,
                      ),
                      Text(
                        "Modification d'un evenement",
                        style: TextStyle(
                          color: MyStyle.night,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          myDialog();
                        },
                        child: Container(
                          height: 45,
                          width: 45,
                          decoration: BoxDecoration(
                            color: MyStyle.antiflashWhite,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.add,
                            size: 35,
                            color: MyStyle.night,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Expanded(
                    child: ListView.builder(
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          EventItem myItem = items[index];
                          return myItem;
                        }),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 10,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 70),
                child: SizedBox(
                  height: 40,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: MyStyle.cambridgeBlue),
                    onPressed: (() {}),
                    child: const Text("Modifier l'evenement"),
                  ),
                ),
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
      case "tag_SELECTION_EVENT_PRODUCT_API":
        setState(() {
          for (var element in responseData) {
            Produit prod = Produit.fromForEventMap(element);

            produits.add(prod);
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
      default:
        // Case non gérée
        break;
    }
  }
}
