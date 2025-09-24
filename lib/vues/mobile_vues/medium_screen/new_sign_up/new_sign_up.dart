import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';

import '../../../../utils/my_style.dart';
import '../../../../utils/second_app_message.dart';
import '../sign_up/widgets/signup_textfield.dart';
import 'widgets/confirm_code.dart';

class NewSignUp extends StatefulWidget {
  const NewSignUp({super.key});

  static String routeName = "/new_sign_up";

  @override
  State<NewSignUp> createState() => _NewSignUpState();
}

class _NewSignUpState extends State<NewSignUp> implements Observateur {
  TextEditingController telephoneController = TextEditingController();

  late Completer<void> completer;

  bool isNotEntrepriseNumber = false;

  File? selectImage;
  late Model _model;
  bool verification = false, circular = true, clickbutton = false;

  User? user;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    telephoneController.dispose();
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

  newSignUp(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      completer = Completer<void>();
      setState(() {
        clickbutton = true;
      });

      await _model.checkIsEntrepriseNumber(
        this,
        telephoneController.text,
      );
      await completer.future;

      if (!isNotEntrepriseNumber) {
        secondShowScaffoldMessage(
          // ignore: use_build_context_synchronously
          context: context,
          message: "Ce numéro est dejà associé à une entreprise",
          title: "Numéro d'entreprise",
          icondata: Icons.info,
          textColor: Colors.white,
          backColor: MyStyle.night,
        );
        setState(() {
          clickbutton = false;
        });
        return;
      }

      await _model.newLoginUser(
        this,
        telephoneController.text,
      );

      if (verification == true) {
        FocusScope.of(context).unfocus();
        Navigator.pushNamed(context, ConfirmCode.routeName, arguments: {
          'user': user,
        });
      } else {
        await _model.addUserIfAcountDelete(
          this,
          telephoneController.text,
        );

        FocusScope.of(context).unfocus();
        Navigator.pushNamed(
          // ignore: use_build_context_synchronously
          context,
          ConfirmCode.routeName,
          arguments: {
            'user': user,
          },
        );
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
            child: SizedBox(
              height: MediaQuery.of(context).size.height,
              child: Column(
                children: [
                  const SizedBox(
                    height: 100,
                  ),
                  Container(
                    height: MediaQuery.of(context).size.height >= 1 ? 200 : 100,
                    width:
                        MediaQuery.of(context).size.height >= 1000 ? 200 : 100,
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        flex: 3,
                        child: Container(
                          height: 60,
                          decoration: BoxDecoration(
                            border: Border.all(color: MyStyle.night, width: 1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Center(
                            child: Text(
                              "+224",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                      const Flexible(
                        flex: 1,
                        child: SizedBox(),
                      ),
                      Flexible(
                        flex: 10,
                        child: SignupTextField(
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
                      ),
                    ],
                  ),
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
                          onTap: (clickbutton && circular)
                              ? null
                              : () => newSignUp(context),
                          child: (clickbutton && circular)
                              ? const CircularProgressIndicator(
                                  color: Colors.black,
                                )
                              : Container(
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
                                    size: MediaQuery.of(context).size.height >=
                                            1000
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
          ),
        ),
      ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_CHECK_IS_ENTREPRISE_NUMBER":
        setState(() {
          isNotEntrepriseNumber = responseData[0]["resultat_login"] == "passer";
        });

        completer.complete();

        break;

      case "tag_NEW_LOGIN_USER_API":
        if (responseData.isNotEmpty) {
          var element = responseData[0];
          String telephone = element["telephone"] ?? "";
          String password = element["password"] ?? "";

          user = User.fromFristStepLogin(
            telephone: telephone,
            password: password,
          );

          verification = true;
        } else {
          verification = false;
        }

        break;

      case "tag_ADD_USER_IF_ACCOUNT_DELETE":
        var element = responseData[0];
        String telephone = element["telephone"] ?? "";
        String password = element["password"] ?? "";

        user = User.fromFristStepLogin(
          telephone: telephone,
          password: password,
        );

        break;

      default:
        // Case non gérée
        break;
    }

    setState(() {
      circular = false;
    });
  }
}
