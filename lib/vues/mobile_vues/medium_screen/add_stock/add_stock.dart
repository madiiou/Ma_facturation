import 'package:flutter/material.dart';
import '../../../../engine/entite/Physical/stock.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';
import '../sign_up/widgets/signup_textfield.dart';

class AddStock extends StatefulWidget {
  const AddStock({super.key});

  static String routeName = "/add_stock";

  @override
  State<AddStock> createState() => _AddStockState();
}

class _AddStockState extends State<AddStock> implements Observateur {
  TextEditingController nomController = TextEditingController();
  late Model _model;
  User? user;
  Stock? stock;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool _isButtonEnabled = true; // Indicateur d'état pour le bouton

  @override
  void dispose() {
    super.dispose();
    nomController.dispose();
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

  Future<void> addStock(BuildContext context) async {
    if (!_isButtonEnabled || !formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isButtonEnabled = false; // Désactiver le bouton au début de l'exécution
    });

    String nom = nomController.text;
    bool result =
        await _model.createStock(this, nom, user!.entreprise_id.toString());

    setState(() {
      _isButtonEnabled = true; // Réactiver le bouton après l'exécution
    });

    if (result) {
      showScaffoldMessage(
        context,
        "Stock créé avec succès",
        const Icon(
          Icons.check,
          color: Colors.white,
        ),
        MyStyle.cambridgeBlue,
      );
      FocusScope.of(context).unfocus();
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
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    Map<String, dynamic>? arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (arguments != null) {
      stock = arguments["stock"];
    }
    populateFieldsWithExistingData();
  }

  void populateFieldsWithExistingData() {
    if (stock != null) {
      String nom = stock!.nom;
      nomController.text = nom;
    }
  }

  Future<void> updateStock(BuildContext context) async {
    if (!_isButtonEnabled || !formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isButtonEnabled = false; // Désactiver le bouton au début de l'exécution
    });

    String nom = nomController.text;
    bool result = await _model.updateStock(
      this,
      stock!.id.toString(),
      nom,
    );

    setState(() {
      _isButtonEnabled = true; // Réactiver le bouton après l'exécution
    });

    if (result) {
      showScaffoldMessage(
        context,
        "Stock modifié avec succès",
        const Icon(
          Icons.check,
          color: Colors.white,
        ),
        MyStyle.cambridgeBlue,
      );

      FocusScope.of(context).unfocus();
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
            vertical: 15,
          ),
          child: Stack(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height,
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 25,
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
                            return 'Veuillez saisir le nom du stock';
                          }
                          return null;
                        },
                        controllerName: nomController,
                        inputName: "Nom du stock",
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
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            onPressed: _isButtonEnabled
                                ? () {
                                    stock == null
                                        ? addStock(context)
                                        : updateStock(context);
                                  }
                                : null,
                            child: stock == null
                                ? const Text(
                                    "Ajouter le stock",
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text(
                                    "Modifier le stock",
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
