import 'dart:io';
import 'package:timer_count_down/timer_controller.dart';
import 'package:timer_count_down/timer_count_down.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../engine/interface/Observateur.dart';
import '../../../../../model/Model.dart';
import '../../../../../providers/user_provider.dart';
import '../../../../../utils/app_message.dart';
import '../../../../../utils/my_style.dart';
import '../../home/home.dart';
import '../../sign_up/widgets/signup_textfield.dart';
import 'last_step_sign.dart';

class ConfirmCode extends StatefulWidget {
  const ConfirmCode({super.key});

  static String routeName = "/confirm_code";

  @override
  State<ConfirmCode> createState() => _ConfirmCodeState();
}

class _ConfirmCodeState extends State<ConfirmCode> implements Observateur {
  TextEditingController codeController = TextEditingController();

  final CountdownController _controller = CountdownController(autoStart: true);

  File? selectImage;
  late Model _model;
  bool verification = false;
  bool validation = false;

  bool isCounting = true;

  User? loginedUser;
  User? user;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    codeController.dispose();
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

  verificationCode(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      await _model.secondStepLoginUser(
          this, loginedUser!.telephone, codeController.text);

      if (verification == true) {
        if (validation == true) {
          showScaffoldMessage(
            // ignore: use_build_context_synchronously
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
            // ignore: use_build_context_synchronously
            context,
            Home.routeName,
            (route) => false,
          );
        } else {
          Navigator.pushNamed(context, LastStepSign.routeName, arguments: {
            'user': loginedUser,
          });
        }
      } else {
        showScaffoldMessage(
          // ignore: use_build_context_synchronously
          context,
          "Code incorrect ou pas d'accès à internet",
          const Icon(
            Icons.close,
            color: Colors.white,
          ),
          Colors.red.withAlpha(
            (0.9 * 255).toInt(),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyStyle.antiflashWhite,
      appBar: AppBar(
        backgroundColor: MyStyle.antiflashWhite,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            FontAwesomeIcons.arrowLeft,
            color: MyStyle.night,
          ),
        ),
        title: Text(
          "Code de Connexion",
          style: TextStyle(
              color: MyStyle.night,
              fontWeight: FontWeight.bold,
              fontSize: MediaQuery.of(context).size.width * 0.05),
        ),
      ),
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
                  const SizedBox(height: 100),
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
                  const SizedBox(height: 30),
                  Text(
                    "Votre code de connexion est en cours d'envoi. Veuillez patienter quelques instants.",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: MyStyle.night,
                      fontSize:
                          MediaQuery.of(context).size.height >= 1000 ? 16 : 14,
                    ),
                  ),
                  const SizedBox(height: 30),
                  SignupTextField(
                      inputType: TextInputType.number,
                      obscur: false,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Veuillez saisir votre code ';
                        }
                        return null;
                      },
                      controllerName: codeController,
                      inputName: "Code"),
                  const SizedBox(height: 40),
                  Text(
                    "Si vous ne recevez pas votre code, veuillez vérifier votre connexion internet ou demander un nouvel envoi après quelques minutes.",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: MyStyle.night,
                      fontSize:
                          MediaQuery.of(context).size.height >= 1000 ? 16 : 14,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      if (isCounting) ...{
                        Countdown(
                          controller: _controller,
                          seconds: 30,
                          build: (_, double time) => Container(
                            decoration: BoxDecoration(
                                color: MyStyle.cambridgeBlue,
                                borderRadius: BorderRadius.circular(20)),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 30,
                                vertical: 8,
                              ),
                              child: Text(
                                time.toInt().toString(),
                                style: TextStyle(
                                  fontSize:
                                      MediaQuery.of(context).size.width * 0.035,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          interval: const Duration(
                            seconds: 1,
                          ),
                          onFinished: () {
                            setState(() {
                              isCounting = false;
                            });
                          },
                        ),
                      } else ...{
                        TextButton(
                          onPressed: () async {
                            await _model.newLoginUser(
                              this,
                              loginedUser!.telephone,
                            );

                            _controller.restart();
                            setState(() {
                              isCounting = true;
                            });
                          },
                          child: Text(
                            "Renvoyer le code",
                            style: TextStyle(
                              color: MyStyle.cambridgeBlue,
                              fontWeight: FontWeight.bold,
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.035,
                            ),
                          ),
                        )
                      },
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: MyStyle.cambridgeBlue),
                        onPressed: () {
                          verificationCode(context);
                        },
                        child: const Text(
                          "Connexion",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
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
      case "tag_SECOND_STEP_LOGIN_USER_API":
        if (responseData.isNotEmpty) {
          var element = responseData[0];

          user = User(
            id: int.tryParse(element["id"] ?? "0") ?? 0,
            nom: element["nom"] ?? "",
            prenom: element["prenom"] ?? "",
            telephone: element["telephone"] ?? "",
            addresse: element["addresse"] ?? "",
            image: element["image"] ?? "",
            type_user_id: int.tryParse(element["type_user_id"] ?? "0") ?? 0,
            password: element["password"] ?? "",
            entreprise_id: int.tryParse(element["entreprise_id"] ?? "0") ?? 0,
            entreprise_nom: element["entreprise_nom"] ?? "",
            entreprise_logo: element["entreprise_contact"] ?? "",
            entrepriseContact: element["entreprise_contact"] ?? "",
            
          );

          if (user!.prenom.isNotEmpty) {
            Provider.of<UserProvider>(context, listen: false).setUser(user!);
            validation = true;
          } else {
            validation = false;
          }

          verification = true;
        } else {
          verification = false;
        }
        break;

      default:
        break;
    }
  }
}
