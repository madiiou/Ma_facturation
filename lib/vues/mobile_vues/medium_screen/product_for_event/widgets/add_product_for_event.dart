import 'dart:io';

import 'package:flutter/material.dart';

import 'package:image_picker/image_picker.dart';

import '../../../../../engine/entite/Physical/produit.dart';

import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../engine/interface/Observateur.dart';
import '../../../../../model/Model.dart';
import '../../../../../utils/searchable_text_field.dart';
import '../../../widgets/basic/BuildImage.dart';
import '../../../../../utils/app_message.dart';
import '../../../../../utils/my_style.dart';

class AddProductForEvent extends StatefulWidget {
  static String routeName = "/add_product_for_event";

  const AddProductForEvent({super.key});
  @override
  State<AddProductForEvent> createState() => _AddProductForEventState();
}

class _AddProductForEventState extends State<AddProductForEvent>
    implements Observateur {
  TextEditingController designationController = TextEditingController();

  File? selectImage;
  late Model _model;
  List<Produit> produits = [];

  Produit? produit;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  User? user;

  String imageName = "Image";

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
    });
  }

  Future pickImageFromCamera() async {
    final returnedImage =
        await ImagePicker().pickImage(source: ImageSource.camera);
    if (returnedImage == null) return;

    final imagePath = returnedImage.path;
    final imageFile = File(imagePath);

    setState(() {
      selectImage = imageFile;
      BuildImage.sendImageFromFile(
          _model, "Produits", "tag_ADD_IMAGE_PRODUCT_API", imageFile);
    });
  }

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    user = await User.loadFromPrefs();
    _model.addObservateur(this);
    _model.selectionProduct(this, user!.entreprise_id.toString());
  }

  insertProduct(BuildContext context) async {
    if (produit != null) {
      Navigator.pop(context, {
        'produit': produit,
      });
    } else {
      showScaffoldMessage(
        context,
        "Vous devez remplir tout les champs",
        const Icon(
          Icons.error,
          color: Colors.white,
        ),
        MyStyle.onyx,
      );
    }
  }

  @override
  void dispose() {
    designationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: MediaQuery.of(context).size.height >= 1000
            ? const EdgeInsets.symmetric(horizontal: 150, vertical: 45)
            : const EdgeInsets.all(10),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(
                  height: 40,
                ),
                Align(
                  alignment: Alignment.topLeft,
                  child: Container(
                    margin: const EdgeInsets.only(left: 10),
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Icons.arrow_back,
                        size: 35,
                      ),
                    ),
                  ),
                ),
                Text(
                  "Ajout d'un produit à l'evenement",
                  style: TextStyle(
                      fontSize: 18,
                      color: MyStyle.night,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 30,
                ),
                Container(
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
                const SizedBox(
                  height: 25,
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: CustomSearchableDropDownField(
                    items: produits.map((prod) => prod.designation).toList(),
                    title: "Produit",
                    hintText: "Selectionner un produit",
                    dropdownSearchFieldController: designationController,
                    onSuggestionSelected: (value) {
                      Produit suggestion = produits.firstWhere(
                          (produit) => produit.designation == value);

                      produit = suggestion;
                      designationController.text = suggestion.designation;
                    },
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 70),
                  child: SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: MyStyle.cambridgeBlue),
                      onPressed: () {
                        insertProduct(context);
                      },
                      child: const Text(
                        "Selectionner ",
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
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_PRODUCT_API":
        setState(() {
          for (var element in responseData) {
            Produit prod = Produit.fromMap(element);
            produits.add(prod);
          }
        });

        break;

      case "tag_ADD_IMAGE_PRODUCT_API":
        if (responseData == "ERREURSIZE" ||
            responseData == "TYPEMIPYERROR" ||
            responseData == "ERRORDATA") {
          imageName = "Image";
          setState(() {});
        } else {
          imageName = responseData[0];
        }

        break;
      default:
        // Case non gérée
        break;
    }
  }
}
