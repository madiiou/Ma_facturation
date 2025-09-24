import 'package:flutter/material.dart';

import '../../../../engine/entite/Physical/facture.dart';
import '../../../../engine/entite/Physical/historisation.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';

import '../../../../utils/global_functions.dart';
import '../../../../utils/my_style.dart';
import '../details_facture/widgets/historisation_item.dart';

class HistorisationFacture extends StatefulWidget {
  const HistorisationFacture({super.key});
  static String routeName = "historisations_facture";

  @override
  State<HistorisationFacture> createState() => _HistorisationFactureState();
}

class _HistorisationFactureState extends State<HistorisationFacture>
    implements Observateur {
  Facture? facture;
  late Model _model;
  User? user = User.fromNullVallue();
  List<Historisation> historisations = [];

  bool isLoading = true;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    facture = args['facture'];

    _model = Model();
    _model.addObservateur(this);

    _model.selectionFactureAlltHistorisation(this, facture!.id.toString());
    _afterInit();
  }

  _afterInit() async {
    user = await User.loadFromPrefs();
    setState(() {});
  }

  onClick({required Historisation hist, bool isPaiementEditable = false}) {
    showOptionsBottomSheet(
        context: context,
        historisation: hist,
        isPaiementEditable: isPaiementEditable,
        facture: facture!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: MyStyle.cambridgeBlue,
              ),
            )
          : Padding(
              padding: EdgeInsets.symmetric(
                  vertical: 25,
                  horizontal:
                      MediaQuery.of(context).size.height >= 1000 ? 180 : 15),
              child: Column(
                children: [
                  const SizedBox(
                    height: 30,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(
                          Icons.arrow_back,
                          size: 36,
                        ),
                      ),
                      Text(
                        "Historique",
                        style: TextStyle(
                            color: MyStyle.night,
                            fontWeight: FontWeight.bold,
                            fontSize: 16),
                      ),
                      const SizedBox(
                        width: 40,
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: historisations.length,
                      itemBuilder: (context, index) {
                        Historisation historisation = historisations[index];

                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: HistorisationItem(
                            historisation: historisation,
                            facture: facture!,
                            onClick: () => onClick(
                              hist: historisation,
                              isPaiementEditable: (historisation.montant > 0 &&
                                  historisation.userID == user!.id),
                            ),
                          ),
                        );
                      },
                    ),
                  )
                ],
              ),
            ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_FACTURE_ALL_HISTORISATION_API":
        historisations.clear();

        for (var element in responseData) {
          Historisation hist = Historisation.fromMap(element);
          historisations.add(hist);
        }

        setState(() {
          isLoading = false;
        });

        break;

      default:
        // Case non gérée
        break;
    }
  }
}
