import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:winnastock/utils/my_style.dart';

import '../../../../engine/entite/Physical/historique_stock_model.dart';
import '../../../../engine/entite/Physical/produit.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import 'widgets/historique_stock_item.dart';

class HistoriqueStock extends StatefulWidget {
  const HistoriqueStock({super.key});

  static String routeName = "/historique_stock";

  @override
  State<HistoriqueStock> createState() => _HistoriqueStockState();
}

class _HistoriqueStockState extends State<HistoriqueStock>
    implements Observateur {
  User? user = User.fromNullVallue();
  Produit? produit;
  late Model _model;
  bool isLoading = true;
  List<HistoriqueStockModel> historiqueStocks = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    produit = args['produit'];
    _afterInit();
    setState(() {
      isLoading = false;
    });
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    _model.selectHistoriquesProduit(
      this,
      produit!.id.toString(),
    );
    user = await User.loadFromPrefs();
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Scaffold(
            backgroundColor: Colors.white,
            body: CircularProgressIndicator(
              color: MyStyle.night,
            ),
          )
        : Scaffold(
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
                "Historique du produit",
                style: TextStyle(
                  color: MyStyle.night,
                  fontWeight: FontWeight.w700,
                  fontSize: MediaQuery.of(context).size.width * 0.045,
                ),
              ),
            ),
            body: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: Expanded(
                  child: ListView.builder(
                    itemCount: historiqueStocks.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(2),
                        child: HistoriqueStockItem(
                          historique: historiqueStocks[index],
                        ),
                      );
                    },
                  ),
                )),
          );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECT_HISTORIQUE_PRODUIT":
        for (var element in responseData) {
          HistoriqueStockModel hs = HistoriqueStockModel.fromMap(element);
          historiqueStocks.add(hs);
        }

        setState(() {
          isLoading = false;
        });
        break;

      default:
        break;
    }
  }
}
