import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../engine/entite/Physical/devise.dart';
import '../../../../engine/entite/Physical/produit.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';

import 'widgets/add_product_for_event.dart';
import 'widgets/event_item.dart';

class ProductForEvent extends StatefulWidget {
  const ProductForEvent({super.key});

  static String routeName = "/product_for_event";

  @override
  State<ProductForEvent> createState() => _ProductForEventState();
}

class _ProductForEventState extends State<ProductForEvent>
    implements Observateur {
  File? selectImage;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  List<Devise> devises = [];
  List<EventItem> items = [];
  String? date, titre;
  late Model _model;
  User? user;

  TextEditingController designationController = TextEditingController();
  TextEditingController prixController = TextEditingController();
  TextEditingController quantiteController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController deviseController = TextEditingController();

  final List<int> _availableIndices =
      List.generate(10000, (index) => index + 1);

  // Nouvelle variable pour contrôler l'état du bouton
  bool _isButtonEnabled = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    Map<String, dynamic>? arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (arguments != null) {
      titre = arguments["titre"];
      date = arguments["date"];
    }
  }

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    _model.selectionDevise(this);
    user = await User.loadFromPrefs();
  }

  void _disableButton() {
    setState(() {
      _isButtonEnabled = false;
    });
  }

  void _enableButton() {
    setState(() {
      _isButtonEnabled = true;
    });
  }

  Future pickImageFromGallery() async {
    final returnedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImage == null) return;
    setState(() {
      selectImage = File(returnedImage.path);
    });
  }

  // Fonction pour valider l'événement
  void validateEvent(BuildContext context) async {
    if (!_isButtonEnabled) {
      // Si le bouton n'est pas activé, ne rien faire
      return;
    }

    // Désactiver le bouton
    _disableButton();

    if (items.isNotEmpty) {
      bool isSafe = true;
      bool result = await _model.createEvent(
        this,
        titre!,
        date!,
        user!.entreprise_id.toString(),
      );

      for (var item in items) {
        bool productResult = await _model.addProduitForEvent(
          this,
          item.produit.id.toString(),
        );

        if (productResult == false) {
          isSafe = false;
        }
      }

      if (result == true && isSafe == true) {
        showScaffoldMessage(
          context,
          "événement Créer avec succés",
          const Icon(
            Icons.check,
            color: Colors.white,
          ),
          MyStyle.cambridgeBlue,
        );
        FocusScope.of(context).unfocus();
        Navigator.pop(context, true);
        Navigator.pop(context, true);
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
          content: Text("Ajouter au moins un produit pour l'evenemnt"),
        ),
      );
    }

    // Activer le bouton après l'exécution de la fonction
    _enableButton();
  }

  void myDialog() async {
    final result =
        await Navigator.pushNamed(context, AddProductForEvent.routeName);
    if (result != null && result is Map<String, dynamic>) {
      setState(
        () {
          Produit nouveauProduit = result['produit'] ?? "";

          final newItemIndex = _availableIndices.removeLast();
          EventItem item = EventItem(
            key: UniqueKey(),
            produit: nouveauProduit,
            index: newItemIndex,
            onDelete: (int index) async {
              bool confirmed = await showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: const Text("Confirmation"),
                    content: const Text(
                        "Voulez-vous vraiment supprimer cet produit ?"),
                    actions: <Widget>[
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop(false);
                        },
                        child: const Text("Annuler"),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop(true);
                        },
                        child: const Text("Supprimer"),
                      ),
                    ],
                  );
                },
              );
              if (confirmed == true) {
                setState(() {
                  items.removeWhere((item) {
                    return item.index == index;
                  });
                });
              }
            },
          );

          items.add(item);
        },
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
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back,
            size: 40,
            color: Colors.black,
          ),
        ),
        title: Text(
          "Validation de l'événement",
          style: TextStyle(
            color: MyStyle.night,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
        actions: [
          InkWell(
            onTap: () {
              myDialog();
            },
            child: Container(
              height: 45,
              width: 45,
              margin: const EdgeInsets.only(right: 15, top: 5, bottom: 5),
              decoration: BoxDecoration(
                color: MyStyle.antiflashWhite,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.add,
                size: 35,
                color: MyStyle.night,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: MediaQuery.of(context).size.height >= 1000
            ? const EdgeInsets.symmetric(horizontal: 150, vertical: 45)
            : const EdgeInsets.all(15),
        child: Stack(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.9,
              width: MediaQuery.of(context).size.width,
              child: Column(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.05,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Expanded(
                    child: ListView.builder(
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          EventItem myItem = items[index];
                          return myItem;
                        }),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 10,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 70),
                child: SizedBox(
                  height: 40,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: MyStyle.cambridgeBlue),
                    onPressed: _isButtonEnabled
                        ? (() {
                            validateEvent(context);
                          })
                        : null,
                    child: const Text(
                      "Valider l'événement",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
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
      case "tag_SELECTION_DEVISE_API":
        setState(() {
          for (var element in responseData) {
            int id = int.tryParse(element["id"] ?? "0") ?? 0;
            String devise = element["devise"] ?? "";

            Devise dev = Devise(id: id, devise: devise);
            devises.add(dev);
          }
        });

        break;

      default:
        // Case non gérée
        break;
    }
  }
}
