import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../engine/interface/Observateur.dart';
import '../../../../../model/Model.dart';
import '../../../../../providers/user_provider.dart';
import '../../../widgets/basic/BuildImage.dart';
import '../../../../../utils/app_message.dart';
import '../../../../../utils/my_style.dart';
import '../../home/home.dart';

import '../../sign_up/widgets/signup_textfield.dart';

class LastStepSign extends StatefulWidget {
  const LastStepSign({super.key});

  static String routeName = "/last_step_sign";

  @override
  State<LastStepSign> createState() => _LastStepSignState();
}

class _LastStepSignState extends State<LastStepSign> implements Observateur {
  TextEditingController nomController = TextEditingController();
  TextEditingController prenomController = TextEditingController();

  TextEditingController addresseController = TextEditingController();

  File? selectImage;
  late Model _model;
  String imageName = "Image";
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool _isButtonEnabled = true;
  User? loginedUser;
  User? user;
  bool verification = false;

  bool isImageCliked = false;
  bool isImageCharging = true;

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
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    nomController.dispose();
    prenomController.dispose();

    addresseController.dispose();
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

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    loginedUser = args['user'];

    _model = Model();
    _model.addObservateur(this);
  }

  insertUser(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      setState(() {
        _isButtonEnabled = false;
      });

      String prenom = prenomController.text;
      String nom = nomController.text;
      String addresse = addresseController.text;

      await _model.lastStepLogin(
          this, prenom, nom, loginedUser!.telephone, addresse, imageName);

      if (verification == true) {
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
        addresseController.clear();
        FocusScope.of(context).unfocus();
        Navigator.pushNamedAndRemoveUntil(
          // ignore: use_build_context_synchronously
          context,
          Home.routeName,
          (route) => false,
        );
      } else {
        showScaffoldMessage(
            // ignore: use_build_context_synchronously
            context,
            "Erreur d'inscripition réessayez",
            const Icon(
              Icons.close,
              color: Colors.white,
            ),
            Colors.redAccent);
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
      appBar: AppBar(
        backgroundColor: MyStyle.antiflashWhite,
        leading: const SizedBox(),
        title: Text(
          "Rejoignez WinnaStock pour la gestion de votre entreprise!",
          maxLines: 3,
          style: TextStyle(
              color: MyStyle.night,
              fontWeight: FontWeight.bold,
              fontSize: MediaQuery.of(context).size.width * 0.04),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height >= 1000 ? 180 : 30,
              vertical: MediaQuery.of(context).size.height >= 1000 ? 50 : 25),
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: MyStyle.antiflashWhite,
                      boxShadow: [
                        BoxShadow(
                          color: MyStyle.night,
                          spreadRadius: 0,
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Veuillez renseignez vos informations personnelles dans les champs ci-dessous pour créer votre compte. Vous pourrez par la suite ajouter votre entreprise! C'est rapide et simple!",
                        style: TextStyle(
                          color: MyStyle.night,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: isImageCharging && isImageCliked
                        ? CircularProgressIndicator(
                            color: MyStyle.night,
                          )
                        : Stack(
                            children: [
                              Container(
                                height:
                                    MediaQuery.of(context).size.height >= 1000
                                        ? 200
                                        : 130,
                                width:
                                    MediaQuery.of(context).size.height >= 1000
                                        ? 200
                                        : 130,
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(width: 3, color: Colors.white),
                                  boxShadow: [
                                    BoxShadow(
                                      spreadRadius: 2,
                                      blurRadius: 10,
                                      color: Colors.black
                                          .withAlpha((0.5 * 255).toInt()),
                                    )
                                  ],
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: selectImage != null
                                        ? FileImage(selectImage!)
                                            as ImageProvider<Object>
                                        : const AssetImage(
                                            "assets/images/portrait.jpg",
                                          ),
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
                  const SizedBox(
                    height: 70,
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: MediaQuery.of(context).size.height >= 1000
                              ? 80
                              : 30),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MyStyle.cambridgeBlue,
                          shape: ContinuousRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed:
                            _isButtonEnabled ? () => insertUser(context) : null,
                        child: Text(
                          "S'inscrire",
                          style: TextStyle(
                            fontSize: MediaQuery.of(context).size.height >= 1000
                                ? 26
                                : 16,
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
        ),
      ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_LAST_STEP_LOGIN":
        if (responseData.isNotEmpty) {
          var element = responseData[0];

          int id = int.tryParse(element["id"] ?? "0") ?? 0;
          String nom = element["nom"] ?? "";
          String prenom = element["prenom"] ?? "";
          String telephone = element["telephone"] ?? "";
          String addresse = element["addresse"] ?? "";
          String image = element["image"] ?? "";
          int typeUserId = int.tryParse(element["type_user_id"] ?? "0") ?? 0;
          String password = element["password"] ?? "";

          int entrepriseId = int.tryParse(element["entreprise_id"] ?? "0") ?? 0;
          String entrepriseNom = element["entreprise_nom"] ?? "";
          String entrepriseLogo = element["entreprise_logo"] ?? "";
          String entrepriseContact = element["entreprise_contact"] ?? "";

          user = User(
            id: id,
            nom: nom,
            prenom: prenom,
            telephone: telephone,
            addresse: addresse,
            image: image,
            type_user_id: typeUserId,
            password: password,
            entreprise_id: entrepriseId,
            entreprise_nom: entrepriseNom,
            entreprise_logo: entrepriseLogo,
            entrepriseContact: entrepriseContact,
          );

          Provider.of<UserProvider>(context, listen: false).setUser(user!);
          verification = true;
        } else {
          verification = false;
        }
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
        break;
    }
  }
}
