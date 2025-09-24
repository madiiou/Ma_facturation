import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../widgets/basic/BuildImage.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';

import '../sign_in/sign_in.dart';
import 'widgets/signup_textfield.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  static String routeName = "/sign_up";

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> implements Observateur {
  TextEditingController nomController = TextEditingController();
  TextEditingController prenomController = TextEditingController();
  TextEditingController telephoneController = TextEditingController();
  TextEditingController addresseController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  File? selectImage;
  late Model _model;
  String imageName = "Image";
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool _isButtonEnabled = true;

  Future pickImageFromGallery() async {
    final returnedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImage == null) return;

    final imagePath = returnedImage.path;
    final imageFile = File(imagePath);

    setState(() {
      selectImage = imageFile;
      BuildImage.sendImageFromFile(
          _model, "Produits", "tag_ADD_IMAGE_PRODUCT_API", imageFile);
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    nomController.dispose();
    prenomController.dispose();
    telephoneController.dispose();
    addresseController.dispose();
    passwordController.dispose();
    confirmController.dispose();
  }

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() {
    _model = Model();
    _model.addObservateur(this);
  }

  insertUser(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      setState(() {
        _isButtonEnabled = false; // Désactiver le bouton lors de l'insertion
      });

      String prenom = prenomController.text;
      String nom = nomController.text;
      String telephone = telephoneController.text;
      String addresse = addresseController.text;
      String password = passwordController.text;

      bool inserted = await _model.insertionUser(
          this, prenom, nom, telephone, addresse, password, imageName);

      if (inserted == true) {
        showScaffoldMessage(
          context,
          "Inscription réussi",
          const Icon(
            Icons.check,
            color: Colors.white,
          ),
          MyStyle.cambridgeBlue,
        );

        prenomController.clear();
        nomController.clear();
        telephoneController.clear();
        addresseController.clear();
        passwordController.clear();
        confirmController.clear();
        FocusScope.of(context).unfocus();
        Navigator.pushNamed(context, SignIn.routeName);
      } else {
        showScaffoldMessage(
          context,
          "Erreur d'inscripition réessayez",
          const Icon(
            Icons.close,
            color: Colors.white,
          ),
          Colors.red.withOpacity(0.9),
        );
      }
      setState(() {
        _isButtonEnabled = true; // Réactiver le bouton après l'insertion
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyStyle.antiflashWhite,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height >= 1000 ? 180 : 30,
              vertical: MediaQuery.of(context).size.height >= 1000 ? 50 : 25),
          child: Stack(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 1.1,
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 30,
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: Stack(
                          children: [
                            Container(
                              height: MediaQuery.of(context).size.height >= 1000
                                  ? 200
                                  : 130,
                              width: MediaQuery.of(context).size.height >= 1000
                                  ? 200
                                  : 130,
                              decoration: BoxDecoration(
                                border:
                                    Border.all(width: 3, color: Colors.white),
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
                                          "assets/images/portrait.jpg"),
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
                            return 'Veuillez saisir votre prenom';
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
                              return 'Veuillez saisir votre numero de téléphone';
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
                              return 'Veuillez saisir votre addresse';
                            }
                            return null;
                          },
                          controllerName: addresseController,
                          inputName: "Adresse"),
                      SignupTextField(
                          inputType: TextInputType.number,
                          obscur: true,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Veuillez saisir votre mot de pass';
                            }
                            return null;
                          },
                          controllerName: passwordController,
                          inputName: "Mot de pass"),
                      SignupTextField(
                          inputType: TextInputType.number,
                          obscur: true,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Veuillez saisir votre prenom';
                            }
                            if (confirmController.text !=
                                passwordController.text) {
                              return "le mot de pass n'est pas le même ";
                            }
                            return null;
                          },
                          controllerName: confirmController,
                          inputName: "Confirmer"),
                      const SizedBox(
                        height: 70,
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal:
                                  MediaQuery.of(context).size.height >= 1000
                                      ? 80
                                      : 30),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: MyStyle.cambridgeBlue,
                              shape: ContinuousRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            onPressed: _isButtonEnabled
                                ? () => insertUser(context)
                                : null,
                            child: Text(
                              "S'inscrire",
                              style: TextStyle(
                                fontSize:
                                    MediaQuery.of(context).size.height >= 1000
                                        ? 26
                                        : 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: MediaQuery.of(context).size.height >= 1000 ? 150 : 20,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      flex: 1,
                      child: FittedBox(
                        child: Text(
                          "Deja Un Compte ? ",
                          style: TextStyle(
                              fontSize: 20,
                              color: MyStyle.night,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    Flexible(
                      flex: 1,
                      child: InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, SignIn.routeName);
                        },
                        child: FittedBox(
                          child: Text(
                            "Se Connecter",
                            style: TextStyle(
                              fontSize: 20,
                              color: MyStyle.cambridgeBlue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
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
      case "tag_ADD_IMAGE_PRODUCT_API":
        if (responseData == "ERREURSIZE" ||
            responseData == "TYPEMIPYERROR" ||
            responseData == "ERRORDATA") {
          imageName = "Image";
          setState(() {});
        } else {
          imageName = responseData[0];
        }

        break;
      default:
        // Case non gérée
        break;
    }
  }
}
