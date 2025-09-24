import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../providers/user_provider.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';
import '../home/home.dart';
import '../sign_up/sing_up.dart';
import '../sign_up/widgets/signup_textfield.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  static String routeName = "/sign_in";

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> implements Observateur {
  TextEditingController telephoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  File? selectImage;
  late Model _model;
  bool verification = false;
  User? user;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    telephoneController.dispose();
    passwordController.dispose();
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

  sigIn(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      await _model.loginUser(
          this, telephoneController.text, passwordController.text);

      if (verification == true) {
        showScaffoldMessage(
          context,
          "Vous êtes connecté",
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
            "erreur",
            const Icon(
              Icons.close,
              color: Colors.white,
            ),
            Colors.red.withOpacity(0.9));
      }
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
          child: Form(
            key: formKey,
            child: Stack(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 70,
                      ),
                      Container(
                        height:
                            MediaQuery.of(context).size.height >= 1 ? 200 : 100,
                        width: MediaQuery.of(context).size.height >= 1000
                            ? 200
                            : 100,
                        decoration: BoxDecoration(
                          color: MyStyle.cambridgeBlue,
                          shape: BoxShape.circle,
                          image: const DecorationImage(
                            image: AssetImage("assets/images/logo.png"),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 30,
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
                      const SizedBox(
                        height: 40,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Connexion",
                              style: TextStyle(
                                  color: MyStyle.cambridgeBlue,
                                  fontSize:
                                      MediaQuery.of(context).size.height >= 1000
                                          ? 26
                                          : 18,
                                  fontWeight: FontWeight.bold),
                            ),
                            InkWell(
                              onTap: () {
                                sigIn(context);
                              },
                              child: Container(
                                width:
                                    MediaQuery.of(context).size.height >= 1000
                                        ? 80
                                        : 65,
                                height:
                                    MediaQuery.of(context).size.height >= 1000
                                        ? 80
                                        : 65,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(50),
                                    color: MyStyle.cambridgeBlue),
                                child: Icon(
                                  Icons.arrow_forward,
                                  size:
                                      MediaQuery.of(context).size.height >= 1000
                                          ? 40
                                          : 30,
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                Positioned(
                  bottom: MediaQuery.of(context).size.height >= 1000 ? 160 : 70,
                  right: 0,
                  left: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, SignUp.routeName);
                        },
                        child: Text(
                          "Inscription",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            color: MyStyle.cambridgeBlue,
                            fontSize: MediaQuery.of(context).size.height >= 1000
                                ? 24
                                : 18,
                          ),
                        ),
                      ),
                      Text(
                        "Mot de pass oublier ?",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: MyStyle.cambridgeBlue,
                          fontSize: MediaQuery.of(context).size.height >= 1000
                              ? 24
                              : 18,
                        ),
                      ),
                    ],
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
      case "tag_LOGIN_USER_API":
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

      default:
        // Case non gérée
        break;
    }
  }
}
