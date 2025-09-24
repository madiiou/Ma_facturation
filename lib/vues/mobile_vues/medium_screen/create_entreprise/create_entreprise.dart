import 'dart:io';
import 'package:custom_text_form_field_plus/custom_text_form_field_plus.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:winnastock/utils/searchable_text_field.dart';

import '../../../../engine/entite/Physical/type_entreprise.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';

import '../../../../providers/user_provider.dart';
import '../../../../utils/custom_textfield_column.dart';
import '../../widgets/basic/BuildImage.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';
import '../new_sign_up/new_sign_up.dart';

class CreateEntreprise extends StatefulWidget {
  const CreateEntreprise({super.key});

  static String routeName = "/create_entreprise";

  @override
  State<CreateEntreprise> createState() => _CreateEntrepriseState();
}

class _CreateEntrepriseState extends State<CreateEntreprise>
    implements Observateur {
  TextEditingController nomController = TextEditingController();
  TextEditingController addresseController = TextEditingController();
  TextEditingController contactController = TextEditingController();
  TextEditingController typeController = TextEditingController();

  String imageName = "Image";
  File? selectImage;
  late Model _model;

  User? user;
  int? typeEntrepriseID;
  List<TypeEntreprise> typeEntreprises = [];

  bool isCharging = true;
  bool isImageCliked = false;

  String? entrepriseID;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future pickImageFromGallery() async {
    final returnedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImage == null) return;

    final imagePath = returnedImage.path;
    final imageFile = File(imagePath);

    setState(() {
      selectImage = imageFile;
      isImageCliked = true; // Start loading when image is picked
    });

    // Send the image and wait for the response
    BuildImage.sendImageFromFile(
        _model, "Produits", "tag_ADD_IMAGE_PRODUCT_API", imageFile);
  }

  @override
  void dispose() {
    super.dispose();
    nomController.dispose();
    typeController.dispose();
  }

  @override
  void initState() {
    super.initState();
    afterInit();
  }

  afterInit() async {
    user = await User.loadFromPrefs();
    setState(() {});
    _model = Model();
    _model.addObservateur(this);
    _model.selectionTypeEntreprise(this);
  }

  createEntreprise(BuildContext context) async {
    String nom = nomController.text;
    String addresse = addresseController.text;
    String contact = contactController.text;

    if (formKey.currentState!.validate()) {
      if (typeEntrepriseID != null) {
        bool reponse = await _model.createEntreprise(this, user!.id.toString(),
            nom, typeEntrepriseID.toString(), addresse, contact, imageName);

        if (reponse == true) {
          showScaffoldMessage(
            context,
            "Entreprise créée avec succès",
            const Icon(
              Icons.check,
              color: Colors.white,
            ),
            MyStyle.cambridgeBlue,
          );
          FocusScope.of(context).unfocus();
          final userProvider =
              Provider.of<UserProvider>(context, listen: false);

          userProvider.logout();

          Navigator.pushNamedAndRemoveUntil(
            context,
            NewSignUp.routeName,
            (route) => false,
          );
        } else {
          showScaffoldMessage(
            // ignore: use_build_context_synchronously
            context,
            "Erreur",
            const Icon(
              Icons.close,
              color: Colors.white,
            ),
            Colors.red.withAlpha((0.9 * 255).toInt()),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Vous n'avez pas sélectionné de type d'entreprise"),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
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
          "Création de compte business",
          style: TextStyle(
            color: MyStyle.night,
            fontWeight: FontWeight.w800,
            fontSize: MediaQuery.of(context).size.width * 0.04,
          ),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height >= 1000 ? 150 : 30,
              vertical: 25),
          child: Form(
            key: formKey,
            child: SizedBox(
              height: MediaQuery.of(context).size.height,
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: isImageCliked && isCharging
                        ? CircularProgressIndicator(
                            color: MyStyle.cambridgeBlue,
                          )
                        : Stack(
                            children: [
                              Container(
                                height: 130,
                                width: 130,
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(width: 3, color: Colors.white),
                                  boxShadow: [
                                    BoxShadow(
                                      spreadRadius: 2,
                                      blurRadius: 10,
                                      color: Colors.black
                                          .withAlpha((0.1 * 255).toInt()),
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
                    height: 40,
                  ),
                  CustomTextFieldColumn(
                    title: "Nom de l'entreprise",
                    customtextfield: CustomTextFormField(
                      controller: nomController,
                      keyboardType: TextInputType.text,
                      hintText: "Entrer le nom de l'entreprise ",
                      validator: (String? value) =>
                          Validations.emptyValidation(value),
                    ),
                  ),
                  CustomTextFieldColumn(
                    title: "Adresse de l'entreprise",
                    customtextfield: CustomTextFormField(
                      controller: addresseController,
                      keyboardType: TextInputType.text,
                      hintText: "Entrer l'adresse l'adresse ",
                      validator: (String? value) =>
                          Validations.emptyValidation(value),
                    ),
                  ),
                  CustomTextFieldColumn(
                    title: "Contact de l'entreprise",
                    customtextfield: CustomTextFormField(
                      controller: contactController,
                      keyboardType: TextInputType.number,
                      hintText: "Entrer le contact de l'entreprise",
                      validator: (String? value) =>
                          Validations.contactNumberValidation(value),
                    ),
                  ),
                  CustomSearchableDropDownField(
                    items: typeEntreprises.map((type) => type.type).toList(),
                    title: "Type d'entreprises",
                    hintText: "Selectionner le type d'entreprises",
                    dropdownSearchFieldController: typeController,
                    onSuggestionSelected: (value) {
                      TypeEntreprise suggestion = typeEntreprises
                          .firstWhere((item) => item.type == value);
                      typeController.text = suggestion.type;
                      typeEntrepriseID = suggestion.id;
                    },
                  ),
                  const SizedBox(
                    height: 40,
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
                        onPressed: isCharging && isImageCliked
                            ? null
                            : () => createEntreprise(context),
                        child: const Text(
                          "Créer le compte",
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
        ),
      ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_TYPE_ENTREPRISE_API":
        for (var element in responseData) {
          int id = int.tryParse(element["id"] ?? "0") ?? 0;
          String type = element["type"] ?? "";

          TypeEntreprise te = TypeEntreprise(id: id, type: type);
          typeEntreprises.add(te);
        }
        setState(() {});
        break;
      case "tag_ADD_IMAGE_PRODUCT_API":
        if (responseData == "ERREURSIZE" ||
            responseData == "TYPEMIPYERROR" ||
            responseData == "ERRORDATA") {
          imageName = "Image";
        } else {
          imageName = responseData[0];
        }
        setState(() {
          isCharging = false; // Image loaded, button becomes active
        });
        break;
      default:
        // Case non gérée
        break;
    }
  }
}
