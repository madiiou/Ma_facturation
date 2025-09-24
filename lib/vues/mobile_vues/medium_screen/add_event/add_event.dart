import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../engine/entite/Physical/evenement.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../utils/my_style.dart';

import '../product_for_event/product_for_event.dart';
import '../sign_up/widgets/signup_textfield.dart';
import '../update_product_event/update_product_event.dart';

class AddEvent extends StatefulWidget {
  const AddEvent({super.key});

  static String routeName = "/add_event";

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> implements Observateur {
  TextEditingController titreController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  File? selectImage;
  late Model _model;
  User? user;
  Evenement? evenement;

  DateTime? pickedDate;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  pickDate() async {
    pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(
        const Duration(
          days: 730,
        ),
      ),
    );

    if (pickedDate != null) {
      setState(() {
        dateController.text = DateFormat("yyyy-MM-dd").format(pickedDate!);
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    Map<String, dynamic>? arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (arguments != null) {
      evenement = arguments["evenement"];
    }
    populateFieldsWithExistingData();
  }

  @override
  void dispose() {
    super.dispose();
    titreController.dispose();
    dateController.dispose();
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

  void populateFieldsWithExistingData() {
    if (evenement != null) {
      String title = evenement!.title;
      String date = evenement!.orignalDate;

      titreController.text = title;
      dateController.text = date;
    }
  }

  addEvent(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      String titre = titreController.text;
      String date = dateController.text;

      Navigator.pushNamed(context, ProductForEvent.routeName, arguments: {
        "titre": titre,
        "date": date,
      });
    }
  }

  updateEvent(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      String titre = titreController.text;
      String date = dateController.text;

      Navigator.pushNamed(context, UpdateProductForEvent.routeName, arguments: {
        "evenement": evenement,
        "date": date,
        "titre": titre,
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
                        inputType: TextInputType.name,
                        obscur: false,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Veuillez saisir le titre de l\'evenements';
                          }
                          return null;
                        },
                        controllerName: titreController,
                        inputName: "Titre de l'l'événement",
                      ),
                      TextFormField(
                        readOnly: true,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'l\'evenemnts doit avoir une date';
                          }
                          return null;
                        },
                        controller: dateController,
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(width: 0),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(width: 0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide:
                                const BorderSide(width: 0, color: Colors.red),
                          ),
                          labelText: "Date",
                          labelStyle: TextStyle(color: MyStyle.night),
                          focusColor: MyStyle.cambridgeBlue,
                        ),
                        onTap: () {
                          pickDate();
                        },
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
                            onPressed: () {
                              evenement == null
                                  ? addEvent(context)
                                  : updateEvent(context);
                            },
                            child: evenement == null
                                ? const Text(
                                    "Ajouter L'evenements",
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text(
                                    "Modifier L'evenements",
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
  void update(var responseData, String tag) {}
}
