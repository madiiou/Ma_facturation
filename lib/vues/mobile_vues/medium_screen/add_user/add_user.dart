import 'dart:async';

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:winnastock/utils/second_app_message.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';

import '../../widgets/basic/BuildImage.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';
import '../sign_up/widgets/signup_textfield.dart';

class AddUser extends StatefulWidget {
  const AddUser({super.key});

  static String routeName = "/add_user";

  @override
  State<AddUser> createState() => _AddUserState();
}

class _AddUserState extends State<AddUser> implements Observateur {
  TextEditingController nomController = TextEditingController();
  TextEditingController prenomController = TextEditingController();
  TextEditingController telephoneController = TextEditingController();
  TextEditingController addresseController = TextEditingController();

  File? selectImage;
  late Model _model;
  User? user;

  bool isImageClicked = false;
  bool isImageCharging = true;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String imageName = "Image";
  late Completer<void> completer;

  // Nouvelle variable pour contrôler l'état du bouton
  bool _isButtonEnabled = true;
  bool isUserAvailable = false;
  Future pickImageFromGallery() async {
    final returnedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImage == null) return;

    final imagePath = returnedImage.path;
    final imageFile = File(imagePath);

    setState(() {
      selectImage = imageFile;
      isImageClicked = true;
      BuildImage.sendImageFromFile(
          _model, "Produits", "tag_ADD_IMAGE_PRODUCT_API", imageFile);
    });
  }

  @override
  void dispose() {
    super.dispose();
    nomController.dispose();
    prenomController.dispose();
    telephoneController.dispose();
    addresseController.dispose();
  }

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

  // Fonction pour désactiver le bouton
  void _disableButton() {
    setState(() {
      _isButtonEnabled = false;
    });
  }

  // Fonction pour activer le bouton
  void _enableButton() {
    setState(() {
      _isButtonEnabled = true;
    });
  }

  insertEmploye(BuildContext context) async {
    // Désactiver le bouton
    completer = Completer<void>();
    _disableButton();

    String nom = nomController.text;
    String prenom = prenomController.text;
    String telephone = telephoneController.text;
    String addresse = addresseController.text;

    if (formKey.currentState!.validate()) {
      await _model.checkIsUserExist(this, telephone);

      await completer.future;

      if (isUserAvailable) {
        bool result = await _model.addUser(this, nom, prenom, telephone,
            addresse, user!.entreprise_id.toString(), imageName);

        if (result == true) {
          showScaffoldMessage(
            // ignore: use_build_context_synchronously
            context,
            "Employé enregistré avec succès",
            const Icon(
              Icons.check,
              color: Colors.white,
            ),
            MyStyle.cambridgeBlue,
          );
          FocusScope.of(context).unfocus();
          Navigator.pop(context, true);
        } else {
          showScaffoldMessage(
              // ignore: use_build_context_synchronously
              context,
              "Erreur d'enregistrement de l'employé",
              const Icon(
                Icons.close,
                color: Colors.white,
              ),
              Colors.red.withOpacity(0.9));
        }
      } else {
        secondShowScaffoldMessage(
          // ignore: use_build_context_synchronously
          context: context,
          message: "Ce numéro est dejà associé à un autre utilisateur",
          title: "Compte Existant",
          icondata: Icons.info,
          textColor: Colors.white,
          backColor: MyStyle.night,
        );
      }
    }

    // Activer le bouton après l'exécution de la fonction
    _enableButton();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyStyle.antiflashWhite,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height >= 1000 ? 150 : 30,
              vertical: MediaQuery.of(context).size.height >= 1000 ? 45 : 15),
          child: Stack(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height,
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 20,
                      ),
                      Align(
                        alignment: Alignment.topLeft,
                        child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(
                            Icons.arrow_back,
                            size: 40,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: isImageCharging && isImageClicked
                            ? CircularProgressIndicator(
                                color: MyStyle.cambridgeBlue,
                              )
                            : Stack(
                                children: [
                                  Container(
                                    height: 130,
                                    width: 130,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          width: 3, color: Colors.white),
                                      boxShadow: [
                                        BoxShadow(
                                          spreadRadius: 2,
                                          blurRadius: 10,
                                          color: Colors.black.withAlpha(
                                            (0.1 * 255).toInt(),
                                          ),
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
                                            border: Border.all(
                                                width: 2, color: Colors.white),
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
                      ),
                      const SizedBox(
                        height: 35,
                      ),
                      SignupTextField(
                          inputType: TextInputType.name,
                          obscur: false,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Veuillez saisir votre nom';
                            }
                            return null;
                          },
                          controllerName: nomController,
                          inputName: "Nom"),
                      SignupTextField(
                        inputType: TextInputType.name,
                        obscur: false,
                        controllerName: prenomController,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Veuillez saisir votre prénom';
                          }
                          return null;
                        },
                        inputName: "Prénom",
                      ),
                      SignupTextField(
                          inputType: TextInputType.number,
                          obscur: false,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Veuillez saisir votre numéro de téléphone';
                            }
                            return null;
                          },
                          controllerName: telephoneController,
                          inputName: "Téléphone"),
                      SignupTextField(
                          inputType: TextInputType.text,
                          obscur: false,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Veuillez saisir votre adresse';
                            }
                            return null;
                          },
                          controllerName: addresseController,
                          inputName: "Adresse"),
                      const SizedBox(
                        height: 70,
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: MyStyle.cambridgeBlue,
                                shape: ContinuousRectangleBorder(
                                    borderRadius: BorderRadius.circular(20))),
                            onPressed: _isButtonEnabled
                                ? () {
                                    insertEmploye(context);
                                  }
                                : null, // Désactive le bouton si _isButtonEnabled est faux
                            child: const Text(
                              "Ajouter le vendeur",
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_CHECK_IS_USER_EXIST":
        setState(() {
          isUserAvailable = responseData.isEmpty;
        });

        completer.complete();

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
            isImageCharging = false;
          });
        }

        break;
      default:
        // Case non gérée
        break;
    }
  }
}
