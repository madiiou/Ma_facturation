// CreateRecu widget for creating receipts
import 'package:flutter/material.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../utils/my_style.dart';

class CreateRecu extends StatefulWidget {
  static String routeName = "/create_recu";

  const CreateRecu({super.key});

  @override
  State<CreateRecu> createState() => _CreateRecuState();
}

class _CreateRecuState extends State<CreateRecu> implements Observateur {
  late Model _model;
  User? user = User.fromNullVallue();

  final TextEditingController numeroController = TextEditingController();
  final TextEditingController montantController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController periodeController = TextEditingController();
  final TextEditingController adresseController = TextEditingController();
  final TextEditingController objetController = TextEditingController();

  String selectedType = "IMMOBILIER";

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    //user = await User.loadFromPrefs();
  }

  _createRecu() async {
    if (montantController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez saisir un montant")),
      );
      return;
    }

    // Utiliser le pattern observateur
    _model.addRecu({
      "WW_client_id": "1",
      "WW_entreprise_id": user!.entreprise_id.toString(),
      "WW_numero": numeroController.text,
      "WW_montant": montantController.text,
      "WW_type": selectedType,
      "WW_description": descriptionController.text,
      "WW_periode": periodeController.text,
      "WW_adresse": adresseController.text,
      "WW_objet": objetController.text,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Créer un reçu"),
        backgroundColor: Colors.white,
        foregroundColor: MyStyle.night,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              controller: montantController,
              decoration: const InputDecoration(
                labelText: "Montant",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: numeroController,
              decoration: const InputDecoration(
                labelText: "Numéro",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedType,
              decoration: const InputDecoration(
                labelText: "Type",
                border: OutlineInputBorder(),
              ),
              items: ["IMMOBILIER", "SCOLARITE", "SERVICE"]
                  .map((type) =>
                      DropdownMenuItem(value: type, child: Text(type)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedType = value!;
                });
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: periodeController,
              decoration: const InputDecoration(
                labelText: "Période",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: adresseController,
              decoration: const InputDecoration(
                labelText: "Adresse",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: objetController,
              decoration: const InputDecoration(
                labelText: "Objet",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _createRecu,
                style: ElevatedButton.styleFrom(
                  backgroundColor: MyStyle.night,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  "Créer le reçu",
                  style: TextStyle(color: Colors.white),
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
    if (tag == "tag_INSERTION_RECU_API") {
      print("Response from addRecu: $responseData");

      if (responseData != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Reçu créé avec succès")),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Erreur lors de la création")),
        );
      }
    }
  }
}
