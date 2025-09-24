import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:winnastock/utils/second_app_message.dart';

import '../../../../engine/entite/Physical/souscription_model.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';

import '../../../../utils/global_functions.dart';
import '../../../../utils/my_style.dart';
import 'widgets/pricing_page_item.dart';

class PricingPage extends StatefulWidget {
  const PricingPage({super.key});
  static String routeName = "/pricing_page";

  @override
  State<PricingPage> createState() => _PricingPageState();
}

class _PricingPageState extends State<PricingPage> implements Observateur {
  bool isLoading = true;
  List<SouscriptionModel> souscriptions = [];

  late Model _model;
  User? user = User.fromNullVallue();
  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    user = await User.loadFromPrefs();
    _refreshSouscriptions();
  }

  _refreshSouscriptions() {
    _model.selectAllSouscriptions(this);
  }

  _souscrire(
    int souscriptionId,
  ) async {
    bool response = await _model.souscrire(
      this,
      user!.entreprise_id.toString(),
      souscriptionId.toString(),
    );

    if (response) {
      secondShowScaffoldMessage(
        // ignore: use_build_context_synchronously
        context: context,
        message: "Votre souscription a été réussie avec succès !",
        title: "Souscription réussie",
        icondata: FontAwesomeIcons.check,
        textColor: Colors.white,
        backColor: MyStyle.cambridgeBlue,
      );

      Navigator.pop(context);
      Navigator.pop(context);
    } else {
      secondShowScaffoldMessage(
        // ignore: use_build_context_synchronously
        context: context,
        message:
            "Une erreur est survenue lors de la souscription. Veuillez réessayer plus tard.",
        title: "Erreur de souscription",
        icondata: FontAwesomeIcons.check,
        textColor: Colors.white,
        backColor: Colors.redAccent,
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
          "Souscriptions",
          style: TextStyle(
              color: MyStyle.night,
              fontWeight: FontWeight.w600,
              fontSize: MediaQuery.of(context).size.width * 0.045),
        ),
      ),
      body: isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: MyStyle.night,
              ),
            )
          : Center(
              child: CarouselSlider.builder(
              itemCount: souscriptions.length,
              itemBuilder: (BuildContext context, int index, int realIndex) {
                return PricingPageItem(
                  souscription: souscriptions[index],
                  onSubcribe: () => showAlertInfoIntoSouscription(
                    context: context,
                    onYesClicked: () => _souscrire(souscriptions[index].id),
                    title: "Confrimation",
                    message:
                        "Voulez-vous vraiment souscrire à l'offre ${souscriptions[index].nom} pour ${souscriptions[index].montant} GNF/AN?",
                  ),
                );
              },
              options: CarouselOptions(
                height: MediaQuery.of(context).size.height * 0.5,
                autoPlay: false,
                enlargeCenterPage: true,
                aspectRatio: 16 / 9,
                initialPage: 0,
                enableInfiniteScroll: false,
                viewportFraction: 0.8,
              ),
            )),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECT_ALL_SOUSCRIPTIONS":
        for (var element in responseData) {
          SouscriptionModel souscription = SouscriptionModel.fromJson(element);
          souscriptions.add(souscription);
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
