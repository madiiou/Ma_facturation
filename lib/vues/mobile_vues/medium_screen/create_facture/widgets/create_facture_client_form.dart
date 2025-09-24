import 'package:flutter/material.dart';
import 'package:winnastock/utils/my_style.dart';
import 'package:winnastock/vues/mobile_vues/medium_screen/create_facture/read_only_text_field.dart';

import '../../../../../engine/entite/Physical/client.dart';
import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../engine/interface/Observateur.dart';
import '../../../../../model/Model.dart';
import '../../../../../utils/changeableCustomTextfieldColumn.dart';

import '../../../../../utils/searchable_text_field.dart';

class CreateFactureClientForm extends StatefulWidget {
  CreateFactureClientForm({super.key});
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final List<String> mesText = [
    "",
    "",
    "",
    "",
  ];

  void setMesText(int index, String value) {
    mesText[index] = value;
  }

  @override
  State<CreateFactureClientForm> createState() =>
      _CreateFactureClientFormState();
}

class _CreateFactureClientFormState extends State<CreateFactureClientForm>
    implements Observateur {
  TextEditingController nameController = TextEditingController();
  TextEditingController surnameController = TextEditingController();
  TextEditingController telController = TextEditingController();
  TextEditingController addresseController = TextEditingController();

  bool isSelected = false;
  List<Client> clients = [];

  User? user = User.fromNullVallue();

  late Model _model;

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    user = await User.loadFromPrefs();
    _model.selectionClientEntreprise(this, user!.entreprise_id.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        children: [
          if (isSelected) ...{
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                onPressed: () {
                  surnameController.clear();
                  nameController.clear();
                  telController.clear();
                  addresseController.clear();
                  widget.setMesText(0, "value");
                  widget.setMesText(1, "value");
                  widget.setMesText(2, "value");
                  widget.setMesText(3, "value");

                  setState(() {
                    isSelected = false;
                  });
                },
                icon: Icon(
                  Icons.cancel,
                  color: MyStyle.cambridgeBlue,
                  size: MediaQuery.of(context).size.width * 0.065,
                ),
              ),
            ),
          },
          CustomSearchableDropDownField(
            items: clients.map((client) => client.telephone).toList(),
            title: "Téléphone",
            hintText: "",
            dropdownSearchFieldController: telController,
            onSuggestionSelected: (suggestion) {
              Client client = clients
                  .firstWhere((client) => client.telephone == suggestion);

              telController.text = suggestion;
              nameController.text = client.nom;
              surnameController.text = client.prenom;
              addresseController.text = client.addresse;

              widget.setMesText(0, client.prenom);
              widget.setMesText(2, client.telephone);
              widget.setMesText(1, client.nom);
              widget.setMesText(3, client.addresse);
              setState(() {
                isSelected = true;
              });
            },
          ),
          if (!isSelected) ...{
            ChangeableCustomTextfieldColum(
              title: "Prénom",
              hintText: "",
              controller: nameController,
              keyboardType: TextInputType.text,
              isNumberValidation: false,
              onChanged: (value) {
                widget.setMesText(0, value);
              },
            ),
            ChangeableCustomTextfieldColum(
              title: "Nom",
              hintText: "",
              controller: surnameController,
              keyboardType: TextInputType.text,
              isNumberValidation: false,
              onChanged: (value) {
                widget.setMesText(1, value);
              },
            ),
            ChangeableCustomTextfieldColum(
              title: "Adresse",
              hintText: "",
              controller: addresseController,
              keyboardType: TextInputType.text,
              isNumberValidation: false,
              onChanged: (value) {
                widget.setMesText(3, value);
                widget.setMesText(2, telController.text);
              },
            ),
          } else ...{
            ReadOnlyTextField(
              title: "Prénom",
              controller: nameController,
            ),
            ReadOnlyTextField(
              title: "Nom",
              controller: surnameController,
            ),
            ReadOnlyTextField(
              title: "Adresse",
              controller: addresseController,
            ),
          }
        ],
      ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_CLIENT_ENTREPRISE_API":
        setState(() {
          for (var element in responseData) {
            int id = int.tryParse(element["id"] ?? "0") ?? 0;
            int entrepriseClientId =
                int.tryParse(element["entreprise_client_id"] ?? "0") ?? 0;
            String nom = element["nom"] ?? "";
            String prenom = element["prenom"] ?? "";
            String telephone = element["telephone"] ?? "";
            String addresse = element["addresse"] ?? "";

            Client client = Client.forEntreprise(
              id: id,
              nom: nom,
              prenom: prenom,
              telephone: telephone,
              addresse: addresse,
              entreprise_client_id: entrepriseClientId,
              montantDu: 0,
            );
            clients.add(client);
          }
        });

        break;

      default:
        // Case non gérée
        break;
    }
  }
}
