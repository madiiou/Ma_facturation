import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/client.dart';
import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../engine/interface/Observateur.dart';
import '../../../../../model/Model.dart';

import '../../../../../utils/app_message.dart';
import '../../../../../utils/my_style.dart';
import '../../sign_up/widgets/signup_textfield.dart';

class UpdateClient extends StatefulWidget {
  const UpdateClient({super.key});

  static String routeName = "/update_client";

  @override
  State<UpdateClient> createState() => _UpdateClientState();
}

class _UpdateClientState extends State<UpdateClient> implements Observateur {
  TextEditingController nomController = TextEditingController();
  TextEditingController prenomController = TextEditingController();
  TextEditingController telephoneController = TextEditingController();
  TextEditingController addresseController = TextEditingController();

  File? selectImage;
  late Model _model;
  User? user;
  Client? client;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    client = args['client'];
    populateData();
  }

  populateData() {
    nomController.text = client!.nom;
    prenomController.text = client!.prenom;
    addresseController.text = client!.addresse;
    telephoneController.text = client!.telephone;
  }

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String imageName = "Image";

  // Nouvelle variable pour contrôler l'état du bouton
  bool _isButtonEnabled = true;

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

  updateClient(BuildContext context) async {
    // Désactiver le bouton
    _disableButton();

    String nom = nomController.text;
    String prenom = prenomController.text;
    String telephone = telephoneController.text;
    String addresse = addresseController.text;

    if (formKey.currentState!.validate()) {
      bool result = await _model.updateOneClient(
        this,
        nom,
        prenom,
        telephone,
        addresse,
        client!.id.toString(),
      );

      if (result == true) {
        showScaffoldMessage(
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
            context,
            "Erreur d'enregistrement de l'employé",
            const Icon(
              Icons.close,
              color: Colors.white,
            ),
            Colors.red.withOpacity(0.9));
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
                                    updateClient(context);
                                  }
                                : null, // Désactive le bouton si _isButtonEnabled est faux
                            child: const Text(
                              "Modifier",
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
      default:
        // Case non gérée
        break;
    }
  }
}
