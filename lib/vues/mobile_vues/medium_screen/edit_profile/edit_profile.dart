import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../widgets/basic/BuildImage.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';
import '../home/home.dart';
import '../sign_up/widgets/signup_textfield.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  static String routeName = "/edit_profile";

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> implements Observateur {
  TextEditingController nomController = TextEditingController();
  TextEditingController prenomController = TextEditingController();
  TextEditingController telephoneController = TextEditingController();
  TextEditingController addresseController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();
  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";
  String? imageName;

  File? selectImage;
  late Model _model;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  User? user;
  bool _isButtonEnabled = true;
  bool _isLoading = false;
  bool _isButtonImageClicked = false;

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

      _isButtonImageClicked = true;
      _isLoading = true;
      _isButtonEnabled = false;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    user = args["user"];
    imageName = user!.image;
    populateFieldsWithExistingData();
  }

  void populateFieldsWithExistingData() {
    String existingPrenom = user!.prenom;
    String existingNom = user!.nom;
    String existingAddresse = user!.addresse;

    prenomController.text = existingPrenom;
    nomController.text = existingNom;
    addresseController.text = existingAddresse;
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

  updateUserInfo(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      setState(() {
        _isButtonEnabled = false; // Désactiver le bouton lors de la mise à jour
      });

      String prenom = prenomController.text;
      String nom = nomController.text;
      String addresse = addresseController.text;

      bool response = await _model.updateUser(this, user!.id.toString(), prenom,
          nom, addresse, imageName!.toString());

      if (response == true) {
        user!.updateUserFromPrefs(
            newNom: nom,
            newPrenom: prenom,
            newAdresse: addresse,
            newImage: imageName!.toString());

        showScaffoldMessage(
          context,
          "Modification réussie ",
          const Icon(
            Icons.check,
            color: Colors.white,
          ),
          MyStyle.cambridgeBlue,
        );
        FocusScope.of(context).unfocus();
        Navigator.pushNamedAndRemoveUntil(
          context,
          Home.routeName,
          (route) => false,
        );
      } else {
        showScaffoldMessage(
          context,
          "Erreur",
          const Icon(
            Icons.close,
            color: Colors.white,
          ),
          Colors.red.withOpacity(0.9),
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
      backgroundColor: MyStyle.cambridgeBlue,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.3,
                  child: Container(),
                ),
                Container(
                  height: MediaQuery.of(context).size.height * 0.7,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20)),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: MediaQuery.of(context).size.height >= 1000
                            ? 150
                            : 15),
                    child: Form(
                      key: formKey,
                      child: Column(
                        children: [
                          const SizedBox(height: 100),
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
                            inputType: TextInputType.name,
                            obscur: false,
                            controllerName: nomController,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Veuillez saisir votre prenom';
                              }
                              return null;
                            },
                            inputName: "Nom",
                          ),
                          SignupTextField(
                            inputType: TextInputType.name,
                            obscur: false,
                            controllerName: addresseController,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Veuillez saisir votre addresse';
                              }
                              return null;
                            },
                            inputName: "Adresse",
                          ),
                          const SizedBox(
                            height: 40,
                          ),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 30),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: MyStyle.cambridgeBlue,
                                    shape: ContinuousRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(20))),
                                onPressed: _isButtonEnabled
                                    ? () => updateUserInfo(context)
                                    : null,
                                child: const Text(
                                  "Mettre à Jour",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              top: MediaQuery.of(context).size.height / 4,
              child: Align(
                alignment: Alignment.topCenter,
                child: _isButtonImageClicked && _isLoading
                    ? SizedBox(
                        height: 40,
                        width: 40,
                        child: CircularProgressIndicator(
                          color: MyStyle.antiflashWhite,
                        ),
                      )
                    : Stack(
                        children: [
                          Container(
                            height: MediaQuery.of(context).size.height >= 1000
                                ? 140
                                : 110,
                            width: MediaQuery.of(context).size.height >= 1000
                                ? 140
                                : 110,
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
                                    : user!.image == "Image"
                                        ? const AssetImage(
                                                "assets/images/portrait.jpg")
                                            as ImageProvider
                                        : NetworkImage(
                                            "$basePah/${user!.image}"),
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
                          ),
                        ],
                      ),
              ),
            ),
            Positioned(
              left: 10,
              top: 40,
              child: IconButton(
                icon: const Icon(
                  Icons.arrow_back,
                  size: 36,
                  color: Colors.white,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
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
      case "tag_ADD_IMAGE_PRODUCT_API":
        if (responseData == "ERREURSIZE" ||
            responseData == "TYPEMIPYERROR" ||
            responseData == "ERRORDATA") {
          imageName = "Image";
          setState(() {});
        } else {
          imageName = responseData[0];
        }

        setState(() {
          _isButtonEnabled = true;
          _isLoading = false;
        });

        break;
      default:
        // Case non gérée
        break;
    }
  }
}
