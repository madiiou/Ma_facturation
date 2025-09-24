import 'dart:io';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:winnastock/engine/interface/Observateur.dart';
import 'package:winnastock/utils/my_style.dart';

import '../../../../engine/entite/Physical/entreprise_header_footer_model.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../model/Model.dart';
import '../../../../utils/app_message.dart';
import '../../widgets/basic/BuildImage.dart';

class EnteteEtPiedDePage extends StatefulWidget {
  const EnteteEtPiedDePage({super.key});

  static String routeName = "/entete_et_pied_de_page";

  @override
  State<EnteteEtPiedDePage> createState() => _EnteteEtPiedDePageState();
}

class _EnteteEtPiedDePageState extends State<EnteteEtPiedDePage>
    implements Observateur {
  User? user = User.fromNullVallue();
  late Model _model;
  late EntrepriseHeaderFooterModel entrepriseHeaderFooterModel;

  // Deux fichiers distincts pour l'entête et le pied de page
  File? selectHeaderImage;
  File? selectFooterImage;

  bool isActivate = false;

  String headerImageName = "Image";
  String footerImageName = "Image";
  String basePath = "https://apistock.wiseandwinner.com/Images/Produits";

  bool isCharging = true;
  bool isTakeImageCliked = false;
  bool isImageCharged = false;

  // Indicateurs de chargement distincts
  bool isLoadingHeader = false;
  bool isLoadingFooter = false;

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    user = await User.loadFromPrefs();
    _model.selectEntrepriseHeaderFooter(this, user!.entreprise_id.toString());
  }

  Future pickImageFromGallery(bool isHeader) async {
    setState(() {
      if (isHeader) {
        isLoadingHeader = true; // Activer l'indicateur pour l'entête
      } else {
        isLoadingFooter = true; // Activer l'indicateur pour le pied de page
      }
    });

    final returnedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImage == null) {
      setState(() {
        if (isHeader) {
          isLoadingHeader = false; // Désactiver l'indicateur pour l'entête
        } else {
          isLoadingFooter =
              false; // Désactiver l'indicateur pour le pied de page
        }
      });
      return;
    }

    final imagePath = returnedImage.path;
    final imageFile = File(imagePath);

    setState(() {
      if (isHeader) {
        selectHeaderImage = imageFile; // Mettre à jour l'image de l'entête
      } else {
        selectFooterImage = imageFile; // Mettre à jour l'image du pied de page
      }
      isImageCharged = true;
      BuildImage.sendImageFromFile(
          _model, "Produits", "tag_ADD_IMAGE_PRODUCT_API", imageFile);
    });
  }

  _applyModifiedImage() async {
    bool applyResponse = await _model.applyHeaderFooterModification(
      this,
      entrepriseHeaderFooterModel.id.toString(),
      headerImageName,
      footerImageName,
    );

    if (applyResponse) {
      showScaffoldMessage(
        // ignore: use_build_context_synchronously
        context,
        "Modifications enregistrées",
        const Icon(
          Icons.check,
          color: Colors.white,
        ),
        MyStyle.cambridgeBlue,
      );
    } else {
      showScaffoldMessage(
        // ignore: use_build_context_synchronously
        context,
        "Erreur lors de la modification",
        const Icon(
          Icons.close,
          color: Colors.white,
        ),
        Colors.redAccent,
      );
    }
  }

  _activateHeaderFooter() async {
    setState(() {
      isActivate = !isActivate;
    });

    bool applyResponse = await _model.activateHeaderFooter(
      this,
      entrepriseHeaderFooterModel.id.toString(),
      (isActivate ? 1 : 0).toString(),
    );

    if (applyResponse) {
      showScaffoldMessage(
        // ignore: use_build_context_synchronously
        context,
        isActivate
            ? "entête et pied de page activés"
            : "entête et pied de page désactivés",
        const Icon(
          Icons.check,
          color: Colors.white,
        ),
        MyStyle.cambridgeBlue,
      );
    } else {
      showScaffoldMessage(
        // ignore: use_build_context_synchronously
        context,
        "Erreur lors de l'activation",
        const Icon(
          Icons.close,
          color: Colors.white,
        ),
        Colors.redAccent,
      );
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
          "Entête et pied de page",
          style: TextStyle(
              color: MyStyle.night,
              fontWeight: FontWeight.w700,
              fontSize: MediaQuery.of(context).size.width * 0.04),
        ),
      ),
      body: isCharging
          ? Center(
              child: CircularProgressIndicator(
                color: MyStyle.night,
              ),
            )
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Section pour l'entête
                  if (headerImageName != "Image" || selectHeaderImage != null)
                    Column(
                      children: [
                        Text(
                          "Entête de page",
                          style: TextStyle(
                            color: MyStyle.night,
                            fontWeight: FontWeight.w500,
                            fontSize: MediaQuery.of(context).size.width * 0.04,
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Afficher le conteneur avec l'image
                        Container(
                          height: MediaQuery.of(context).size.height * 0.1,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: selectHeaderImage != null
                                  ? FileImage(selectHeaderImage!)
                                      as ImageProvider // Image locale
                                  : NetworkImage("$basePath/$headerImageName")
                                      as ImageProvider, // Image réseau
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: isLoadingHeader
                              ? Center(
                                  child: CircularProgressIndicator(
                                    color: MyStyle.night,
                                  ),
                                )
                              : null,
                        ),
                        const SizedBox(height: 10),
                        // Bouton pour modifier l'entête
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: MyStyle.night,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            onPressed: () {
                              pickImageFromGallery(true); // true pour l'entête
                            },
                            child: Text(
                              "Modifier l'entête",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.035,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  else
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MyStyle.antiflashWhite,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        onPressed: () {
                          pickImageFromGallery(true); // true pour l'entête
                        },
                        child: Text(
                          "Ajouter une entête",
                          style: TextStyle(
                              color: MyStyle.night,
                              fontWeight: FontWeight.w700,
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.035),
                        ),
                      ),
                    ),
                  const SizedBox(height: 20),

                  // Section pour le pied de page
                  if (footerImageName != "Image" || selectFooterImage != null)
                    Column(
                      children: [
                        Text(
                          "Pieds de page",
                          style: TextStyle(
                            color: MyStyle.night,
                            fontWeight: FontWeight.w500,
                            fontSize: MediaQuery.of(context).size.width * 0.04,
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Afficher le conteneur avec l'image
                        Container(
                          height: MediaQuery.of(context).size.height * 0.05,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: selectFooterImage != null
                                  ? FileImage(selectFooterImage!)
                                      as ImageProvider // Image locale
                                  : NetworkImage("$basePath/$footerImageName")
                                      as ImageProvider, // Image réseau
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: isLoadingFooter
                              ? Center(
                                  child: CircularProgressIndicator(
                                    color: MyStyle.night,
                                  ),
                                )
                              : null,
                        ),
                        const SizedBox(height: 10),
                        // Bouton pour modifier le pied de page
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: MyStyle.night,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            onPressed: () {
                              pickImageFromGallery(
                                  false); // false pour le pied de page
                            },
                            child: Text(
                              "Modifier le pied de page",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.035,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  else
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MyStyle.antiflashWhite,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        onPressed: () {
                          pickImageFromGallery(
                              false); // false pour le pied de page
                        },
                        child: Text(
                          "Ajouter un pied de page",
                          style: TextStyle(
                            color: MyStyle.night,
                            fontWeight: FontWeight.w700,
                            fontSize: MediaQuery.of(context).size.width * 0.035,
                          ),
                        ),
                      ),
                    ),

                  const SizedBox(
                    height: 30,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: MyStyle.night),
                    onPressed: () {
                      _applyModifiedImage();
                    },
                    child: Text(
                      "Appliquer les modifications",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.width * 0.035,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MyStyle.cambridgeBlue,
                    ),
                    onPressed: () {
                      _activateHeaderFooter();
                    },
                    child: Text(
                      !isActivate ? "Activer" : "Désactiver",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.width * 0.035,
                      ),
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
      case "tag_SELECT_ENTREPRISE_HEADER_FOOTER":
        if (responseData.isEmpty) {
          entrepriseHeaderFooterModel = EntrepriseHeaderFooterModel(
            entrepriseId: user!.entreprise_id,
            id: 0,
            header: "Image",
            footer: "Image",
          );
        } else {
          var element = responseData[0];
          entrepriseHeaderFooterModel =
              EntrepriseHeaderFooterModel.fromMap(element);
        }

        headerImageName = entrepriseHeaderFooterModel.header;
        footerImageName = entrepriseHeaderFooterModel.footer;

        setState(() {
          isCharging = false;
          isActivate = entrepriseHeaderFooterModel.isActivate == 1;
        });

        break;

      case "tag_ADD_IMAGE_PRODUCT_API":
        if (responseData == "ERREURSIZE" ||
            responseData == "TYPEMIPYERROR" ||
            responseData == "ERRORDATA") {
          if (isLoadingHeader) {
            headerImageName = "Image";
            isLoadingHeader = false; // Désactiver l'indicateur pour l'entête
          } else if (isLoadingFooter) {
            footerImageName = "Image";
            isLoadingFooter =
                false; // Désactiver l'indicateur pour le pied de page
          }
          setState(() {});
        } else {
          if (isLoadingHeader) {
            headerImageName = responseData[0];
         
            isLoadingHeader = false; // Désactiver l'indicateur pour l'entête
          } else if (isLoadingFooter) {
            footerImageName = responseData[0];
       
            isLoadingFooter =
                false; // Désactiver l'indicateur pour le pied de page
          }
          setState(() {
            isImageCharged = true;
          });
        }

        break;

      default:
        // Case non gérée
        break;
    }
  }
}
