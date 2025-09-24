import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:winnastock/engine/entite/Physical/concepteur_model.dart';
import 'package:winnastock/utils/my_style.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import 'widgets/souscription_paiement_item.dart';

class SouscriptionPaiementPage extends StatefulWidget {
  const SouscriptionPaiementPage({super.key});

  static String routeName = "/souscription_paiement_page";

  @override
  State<SouscriptionPaiementPage> createState() =>
      _SouscriptionPaiementPageState();
}

class _SouscriptionPaiementPageState extends State<SouscriptionPaiementPage>
    implements Observateur {
  User? user = User.fromNullVallue();
  late Model _model;

  bool isCharging = true;

  late ConcepteurModel concepteur;

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    user = await User.loadFromPrefs();
    _model.selectConcepteur(this);
  }

  void showCashPaymentDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Paiement en espèce"),
        content: Text(
          "Veuillez contacter ${concepteur.nom} par téléphone au ${concepteur.identifiant} ${concepteur.telephone}"
          "ou par email à l'adresse ${concepteur.email} pour procéder au paiement.",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              "OK",
              style: TextStyle(
                color: MyStyle.night,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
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
          "Payez votre souscripiton",
          style: TextStyle(
            color: MyStyle.night,
            fontWeight: FontWeight.w700,
            fontSize: MediaQuery.of(context).size.width * 0.045,
          ),
        ),
      ),
      body: isCharging
          ? Center(
              child: CircularProgressIndicator(
                color: MyStyle.night,
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SouscriptionPaiementItem(
                    title: "Espèce",
                    onClicked: () {
                      showCashPaymentDialog(context);
                    },
                  ),
                  SouscriptionPaiementItem(
                    title: "OM",
                    onClicked: () {},
                  ),
                  SouscriptionPaiementItem(
                    title: "Carte bancaire",
                    onClicked: () {},
                    isImageWidget: true,
                    imagePath: "assets/images/cc.png",
                  ),
                ],
              ),
            ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECT_CONCEPTEUR":
        var element = responseData[0];
        concepteur = ConcepteurModel.fromMap(element);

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
