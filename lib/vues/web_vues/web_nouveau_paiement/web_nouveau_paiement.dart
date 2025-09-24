import 'package:custom_text_form_field_plus/custom_text_form_field_plus.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/custom_textfield_column.dart';
import '../../../../utils/my_style.dart';
import '../../mobile_vues/medium_screen/home/home.dart';

import 'widgets/web_mode_paiement_item.dart';


class WebNouveauPaiement extends StatefulWidget {
  const WebNouveauPaiement({super.key});

  static String routeName = "/web_nouveau-paiement";

  @override
  State<WebNouveauPaiement> createState() => _WebNouveauPaiementState();
}

class _WebNouveauPaiementState extends State<WebNouveauPaiement>
    implements Observateur {
  TextEditingController montantController = TextEditingController();
  TextEditingController numeroEmetteurController = TextEditingController();
  TextEditingController numeroRecepteurController = TextEditingController();
  TextEditingController numeroChequeController = TextEditingController();
  TextEditingController emetteurChequeController = TextEditingController();
  TextEditingController compteEmetteurController = TextEditingController();
  TextEditingController compteRecepteurController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  int activeIndex = 1;
  String type = "Espèce";
  bool _isButtonEnabled = true;

  String? factureNumero;
  double? factureReste;
  int? factureId;
  User? user;

  late Model _model;

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    user = await User.loadFromPrefs();
    setState(() {});
    _model = Model();
    _model.addObservateur(this);
  }

  @override
  void dispose() {
    super.dispose();
    montantController.dispose();
    numeroEmetteurController.dispose();
    numeroRecepteurController.dispose();
    numeroChequeController.dispose();
    emetteurChequeController.dispose();
    compteEmetteurController.dispose();
    compteRecepteurController.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    factureNumero = args['factureNumero'];
    factureReste = args['factureReste'];
    factureId = args['factureId'];
  }

  dynamic fillDetails() {
    switch (activeIndex) {
      case 1:
        return {};

      case 2:
        return {
          "numero_emetteur": numeroEmetteurController.text,
          "numero_recepteur": numeroRecepteurController.text,
        };

      case 3:
        return {
          "emetteur_cheque": emetteurChequeController.text,
          "numero_cheque": numeroChequeController.text,
        };

      case 4:
        return {
          "compte_emetteur": compteEmetteurController.text,
          "compte_recepteur": compteRecepteurController.text,
        };

      default:
        return {};
    }
  }

  void updatePaiement(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      double totalFacture = factureReste!;
      double montantPaye = double.parse(montantController.text);

      if (montantPaye <= totalFacture) {
        setState(() {
          _isButtonEnabled = false;
        });
        bool response = await _model.addPaiement(
          this,
          totalFacture.toString(),
          montantController.text,
          type,
          fillDetails().toString(),
          factureId!.toString(),
          user!.id.toString(),
        );

        if (response) {
          showScaffoldMessage(
            // ignore: use_build_context_synchronously
            context,
            "Paiement enregistré avec succès",
            const Icon(
              Icons.check,
              color: Colors.white,
            ),
            MyStyle.cambridgeBlue,
          );
          // ignore: use_build_context_synchronously
          FocusScope.of(context).unfocus();
          Navigator.push(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute(
              builder: (context) => const Home(initialIndex: 2),
            ),
          );
        } else {
          showScaffoldMessage(
            // ignore: use_build_context_synchronously
            context,
            "erreur",
            const Icon(
              Icons.close,
              color: Colors.white,
            ),
            Colors.redAccent
          );
          setState(() {
            _isButtonEnabled = true;
          });
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
                "Le montant payé ne peut pas être supérieur au total de la facture"),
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
          "Paiement",
          style: TextStyle(
            color: MyStyle.night,
            fontWeight: FontWeight.w700,
            fontSize: MediaQuery.of(context).size.height * 0.045,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 5),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  "Totale du montant : $factureReste",
                  style: TextStyle(
                    color: MyStyle.night,
                    fontWeight: FontWeight.w800,
                    fontSize: MediaQuery.of(context).size.height * 0.035,
                  ),
                ),
                Text(
                  "Numéro de la facture : $factureNumero",
                  style: TextStyle(
                    color: MyStyle.night,
                    fontWeight: FontWeight.w800,
                    fontSize: MediaQuery.of(context).size.height * 0.035,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                CustomTextFieldColumn(
                  title: "Montant",
                  customtextfield: CustomTextFormField(
                    controller: montantController,
                    keyboardType: TextInputType.number,
                    hintText: 'Entrer le montant du paiement',
                    validator: (String? value) =>
                        Validations.contactNumberValidation(value),
                  ),
                ),
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text(
                      "Mode de paiement",
                      style: TextStyle(
                        color: MyStyle.night,
                        fontWeight: FontWeight.w800,
                        fontSize: MediaQuery.of(context).size.height * 0.035,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    WebModePaiementItem(
                      title: "Espèce",
                      iconData: FontAwesomeIcons.moneyBills,
                      isActive: activeIndex == 1,
                      onClick: () {
                        setState(() {
                          activeIndex = 1;
                          type = "Espèce";
                        });
                      },
                    ),
                    WebModePaiementItem(
                      title: "OM",
                      iconData: FontAwesomeIcons.rightLeft,
                      isActive: activeIndex == 2,
                      onClick: () {
                        setState(() {
                          activeIndex = 2;
                          type = "OM";
                        });
                      },
                    ),
                    WebModePaiementItem(
                      title: "Chèque",
                      iconData: FontAwesomeIcons.moneyCheckDollar,
                      isActive: activeIndex == 3,
                      onClick: () {
                        setState(() {
                          activeIndex = 3;
                          type = "Chèque";
                        });
                      },
                    ),
                    WebModePaiementItem(
                      title: "Virement",
                      iconData: FontAwesomeIcons.buildingColumns,
                      isActive: activeIndex == 4,
                      onClick: () {
                        setState(() {
                          activeIndex = 4;
                          type = "Virement";
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                if (activeIndex == 2) ...{
                  CustomTextFieldColumn(
                    title: "Numéro émetteur",
                    customtextfield: CustomTextFormField(
                      controller: numeroEmetteurController,
                      keyboardType: TextInputType.number,
                      hintText: "numéro de téléphone de l'émetteur",
                      validator: (String? value) =>
                          Validations.contactNumberValidation(value),
                    ),
                  ),
                  CustomTextFieldColumn(
                    title: "Numéro récepteur",
                    customtextfield: CustomTextFormField(
                      controller: numeroRecepteurController,
                      keyboardType: TextInputType.number,
                      hintText: "numéro de téléphone du récepteur",
                      validator: (String? value) =>
                          Validations.contactNumberValidation(value),
                    ),
                  ),
                },
                if (activeIndex == 3) ...{
                  CustomTextFieldColumn(
                    title: "Emetteur",
                    customtextfield: CustomTextFormField(
                      controller: emetteurChequeController,
                      keyboardType: TextInputType.text,
                      hintText: "prénom et nom de l'émetteur",
                      validator: (String? value) =>
                          Validations.emptyValidation(value),
                    ),
                  ),
                  CustomTextFieldColumn(
                    title: "Numéro du chèque",
                    customtextfield: CustomTextFormField(
                      controller: numeroChequeController,
                      keyboardType: TextInputType.text,
                      hintText: "Numéro du chèque",
                      validator: (String? value) =>
                          Validations.emptyValidation(value),
                    ),
                  ),
                },
                if (activeIndex == 4) ...{
                  CustomTextFieldColumn(
                    title: "Compte émetteur",
                    customtextfield: CustomTextFormField(
                      controller: compteEmetteurController,
                      keyboardType: TextInputType.text,
                      hintText: "Numéro de compte  de l'émetteur",
                      validator: (String? value) =>
                          Validations.emptyValidation(value),
                    ),
                  ),
                  CustomTextFieldColumn(
                    title: "Compte récepteur",
                    customtextfield: CustomTextFormField(
                      controller: compteRecepteurController,
                      keyboardType: TextInputType.text,
                      hintText: "Numéro de compte du récepteur",
                      validator: (String? value) =>
                          Validations.emptyValidation(value),
                    ),
                  ),
                },
                const SizedBox(
                  height: 20,
                ),
                GestureDetector(
                  onTap: _isButtonEnabled
                      ? () {
                          updatePaiement(context);
                        }
                      : null,
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.06,
                    width: MediaQuery.of(context).size.width * 0.6,
                    decoration: BoxDecoration(
                      color: _isButtonEnabled ? MyStyle.night : Colors.grey,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: Text(
                        _isButtonEnabled ? "Valider" : "Validation ...",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: MediaQuery.of(context).size.height * 0.04,
                        ),
                      ),
                    ),
                  ),
                )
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
      case "tag_INSERTION_FACTURE_API":
        break;

      default:
        // Case non gérée
        break;
    }
  }
}
