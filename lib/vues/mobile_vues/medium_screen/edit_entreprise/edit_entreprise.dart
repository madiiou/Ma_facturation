import 'dart:io';
import 'package:custom_text_form_field_plus/custom_text_form_field_plus.dart';
import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:winnastock/engine/entite/Physical/entreprise.dart';

import '../../../../engine/entite/Physical/type_entreprise.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';

import '../../../../providers/user_provider.dart';
import '../../../../utils/custom_textfield_column.dart';
import '../../../../utils/searchable_text_field.dart';
import '../../widgets/basic/BuildImage.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';
import '../new_sign_up/new_sign_up.dart';

class EditEntreprise extends StatefulWidget {
  const EditEntreprise({super.key});

  static String routeName = "/edit_entreprise";

  @override
  State<EditEntreprise> createState() => _EditEntrepriseState();
}

class _EditEntrepriseState extends State<EditEntreprise>
    implements Observateur {
  TextEditingController nomController = TextEditingController();
  TextEditingController addresseController = TextEditingController();
  TextEditingController contactController = TextEditingController();
  TextEditingController typeController = TextEditingController();

  String imageName = "Image";
  File? selectImage;
  late Model _model;
  int? entrepriseId;

  late Entreprise entreprise;

  User? user;
  int? typeEntrepriseID;
  List<TypeEntreprise> typeEntreprises = [];

  bool isCharging = true;
  bool isImageCliked = false;
  bool isInitialized = false;
  bool isDataCharging = true;

  int? entrepriseID;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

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
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    entrepriseId = args['entrepriseId'];

    afterInit();
  }

  afterInit() async {
    user = await User.loadFromPrefs();
    setState(() {});
    _model = Model();
    _model.addObservateur(this);
    _model.selectionTypeEntreprise(this);
    _model.selectionEntreprise(
      this,
      entrepriseId!.toString(),
    );
  }

  fillTextForm() {
    if (!isInitialized) {
      nomController.text = entreprise.nom;
      addresseController.text = entreprise.adresse;
      contactController.text = entreprise.contact;

      typeController.text = typeEntreprises
          .firstWhere((type) => type.id == entreprise.typeEntrepriseId)
          .type;

      typeEntrepriseID = typeEntreprises
          .firstWhere((type) => type.id == entreprise.typeEntrepriseId)
          .id;

      imageName = entreprise.logo;
    }
  }

  editEntreprise(BuildContext context) async {
    String nom = nomController.text;
    String adresse = addresseController.text;
    String contact = contactController.text;

    if (formKey.currentState!.validate()) {
      if (typeEntrepriseID != null) {
        bool reponse = await _model.editEntreprise(
          this,
          nom,
          adresse,
          contact,
          typeEntrepriseID.toString(),
          imageName,
          entreprise.id.toString(),
        );

        if (reponse == true) {
          showScaffoldMessage(
            context,
            "Entreprise modifiée avec succès",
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
            context,
            "Erreur",
            const Icon(
              Icons.close,
              color: Colors.white,
            ),
            Colors.red.withOpacity(0.9),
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
          "Mise à jour de votre entreprise",
          style: TextStyle(
              color: MyStyle.night,
              fontWeight: FontWeight.w800,
              fontSize: MediaQuery.of(context).size.width * 0.04),
        ),
      ),
      body: isDataCharging
          ? Center(
              child: CircularProgressIndicator(
                color: MyStyle.night,
              ),
            )
          : SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal:
                        MediaQuery.of(context).size.height >= 1000 ? 150 : 10,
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
                                  color: MyStyle.night,
                                )
                              : Stack(
                                  children: [
                                    Container(
                                      height: 130,
                                      width: 130,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            width: 3, color: Colors.white),
                                        boxShadow: [
                                          BoxShadow(
                                            spreadRadius: 2,
                                            blurRadius: 10,
                                            color:
                                                Colors.black.withOpacity(0.1),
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
                                                      "$basePah/${entreprise.logo}"),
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
                                                  width: 2,
                                                  color: Colors.white),
                                              color: MyStyle.night),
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
                            hintText: "Entrer le contact l'adresse ",
                            validator: (String? value) =>
                                Validations.emptyValidation(value),
                          ),
                        ),
                        CustomTextFieldColumn(
                          title: "Contact de l'entreprise",
                          customtextfield: CustomTextFormField(
                            controller: contactController,
                            keyboardType: TextInputType.number,
                            hintText: 'Entrer le contact',
                            validator: (String? value) =>
                                Validations.contactNumberValidation(value),
                          ),
                        ),
                        CustomSearchableDropDownField(
                          items:
                              typeEntreprises.map((type) => type.type).toList(),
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
                                  backgroundColor: MyStyle.night,
                                  shape: ContinuousRectangleBorder(
                                      borderRadius: BorderRadius.circular(20))),
                              onPressed: isCharging && isImageCliked
                                  ? null
                                  : () => editEntreprise(context),
                              child: const Text(
                                "Enregistrer les modifications",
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

      case "tag_SELECTION_ENTREPRISE_API":
        entreprise = Entreprise.fromMap(responseData[0]);
        setState(() {
          isDataCharging = false;
          fillTextForm();
          setState(() {
            isInitialized = true;
          });
        });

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
          isCharging = false;
        });
        break;
      default:
        // Case non gérée
        break;
    }
  }
}
