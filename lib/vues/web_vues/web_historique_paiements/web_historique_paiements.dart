import 'package:flutter/material.dart';

import '../../../../engine/entite/Physical/paiement_model.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';

import '../../../../utils/my_style.dart';
import 'widgets/web_paiement_item.dart';

class WebHistoriquePaiements extends StatefulWidget {
  const WebHistoriquePaiements({super.key});
  static String routeName = "/web_historique_paiements";

  @override
  State<WebHistoriquePaiements> createState() => _WebHistoriquePaiementsState();
}

class _WebHistoriquePaiementsState extends State<WebHistoriquePaiements>
    implements Observateur {
  User? user = User.fromNullVallue();
  List<PaiementModel>? historiquesPaiements;

  bool isLoading = true;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    historiquesPaiements = args['historiquesPaiements'];
    _afterInit();
    setState(() {
      isLoading = false;
    });
  }

  _afterInit() async {
    user = await User.loadFromPrefs();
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
            size: 36,
          ),
        ),
        title: Text(
          "Paiements",
          style: TextStyle(
              color: MyStyle.night, fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      body: isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: MyStyle.cambridgeBlue,
              ),
            )
          : Padding(
              padding:  EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.15),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: historiquesPaiements!.length,
                      itemBuilder: (context, index) {
                        PaiementModel paiement = historiquesPaiements![index];

                        return Padding(
                          padding: const EdgeInsets.all(10),
                          child: WebPaiementItem(
                            paiement: paiement,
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
  void update(var responseData, String tag) {}
}
