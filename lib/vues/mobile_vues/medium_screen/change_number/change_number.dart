import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:winnastock/vues/mobile_vues/medium_screen/new_sign_up/new_sign_up.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../providers/user_provider.dart';
import '../../../../utils/my_style.dart';

import '../sign_up/widgets/signup_textfield.dart';

class ChangeNumber extends StatefulWidget {
  const ChangeNumber({super.key});

  static String routeName = "/change_number";

  @override
  State<ChangeNumber> createState() => _ChangeNumberState();
}

class _ChangeNumberState extends State<ChangeNumber> implements Observateur {
  TextEditingController numberController = TextEditingController();

  late Model _model;
  User? user;
  User? changedUSer;
  String? changing;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool _isButtonEnabled = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    Map<String, dynamic>? arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (arguments != null) {
      changedUSer = arguments["user"];
      changing = arguments["changing"];
    }
    populateFieldsWithExistingData();
  }

  @override
  void dispose() {
    super.dispose();
    numberController.dispose();
  }

  populateFieldsWithExistingData() {
    String numero = changedUSer!.telephone;
    numberController.text = numero;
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

  updateUserNUmber(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      setState(() {
        _isButtonEnabled = false; // Désactiver le bouton pendant la mise à jour
      });
      String number = numberController.text;

      bool result = await _model.changeNumber(
        this,
        user!.id.toString(),
        number,
      );

      if (result == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Changements de numero réussi"),
            backgroundColor: Colors.green,
          ),
        );
        FocusScope.of(context).unfocus();
        final userProvider = Provider.of<UserProvider>(context, listen: false);

        userProvider.logout();

        Navigator.pushReplacementNamed(context, NewSignUp.routeName);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Erreur"),
            backgroundColor: Colors.red,
          ),
        );
        setState(() {
          _isButtonEnabled = true; // Réactiver le bouton après la mise à jour
        });
      }
    }
  }

  updateEmployeNumber(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      setState(() {
        _isButtonEnabled = false; // Réactiver le bouton après la mise à jour
      });
      String number = numberController.text;

      bool result = await _model.changeNumber(
        this,
        changedUSer!.id.toString(),
        number,
      );

      if (result == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Changements de numero de l'employe réussi"),
            backgroundColor: Colors.green,
          ),
        );

        Navigator.pop(context, true);
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Erreur "),
            backgroundColor: Colors.red,
          ),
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
                          icon: const Icon(
                            Icons.arrow_back,
                            size: 40,
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: Container(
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
                            color: MyStyle.cambridgeBlue,
                            shape: BoxShape.circle,
                            image: const DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage("assets/images/logo.png"),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 35,
                      ),
                      SignupTextField(
                        inputType: TextInputType.number,
                        obscur: false,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Le numero de téléphone est obligatoire';
                          }
                          return null;
                        },
                        controllerName: numberController,
                        inputName: "Téléphone",
                      ),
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
                                    changing == null
                                        ? updateEmployeNumber(context)
                                        : updateUserNUmber(context);
                                  }
                                : null,
                            child: changing == null
                                ? const Text("Modifier le numero de l'employe")
                                : const Text(
                                    "Changer de numero",
                                    style: TextStyle(color: Colors.white),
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
  void update(var responseData, String tag) {}
}
