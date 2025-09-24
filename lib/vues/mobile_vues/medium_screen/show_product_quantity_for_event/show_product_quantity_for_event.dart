import 'package:flutter/material.dart';

import '../../../../engine/entite/Physical/evenement.dart';
import '../../../../engine/entite/Physical/produit.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../utils/my_style.dart';
import 'widgets/item_for_quantity.dart';

class ShowProductQuantityForEvent extends StatefulWidget {
  const ShowProductQuantityForEvent({super.key});

  static String routeName = "/show_product_quantity_for_event";

  @override
  State<ShowProductQuantityForEvent> createState() =>
      _ShowProductQuantityForEventState();
}

class _ShowProductQuantityForEventState
    extends State<ShowProductQuantityForEvent> implements Observateur {
  Evenement? evenement;
  late Model _model;
  List<Produit> produits = [];

  int? idForBack;

  bool isLoading = true;

  String formatDate(String inputDate) {
    DateTime date = DateTime.parse(inputDate);

    List<String> monthsInFrench = [
      "janvier",
      "février",
      "mars",
      "avril",
      "mai",
      "juin",
      "juillet",
      "août",
      "septembre",
      "octobre",
      "novembre",
      "décembre"
    ];

    String formattedDate =
        "${date.day} ${monthsInFrench[date.month - 1]} ${date.year}";

    return formattedDate;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    Map<String, dynamic>? arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (arguments != null) {
      evenement = arguments["evenement"];
      if (evenement != null) {
        idForBack = evenement!.id;
      } else {
        idForBack = arguments["event_id"];
      }
    }

    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    _model.selectTotalQuantityCommandeForEvent(this, idForBack.toString());
    _model.getEventToShow(this, idForBack.toString());
    setState(() {});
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
          icon: Icon(
            Icons.arrow_back,
            color: MyStyle.night,
            size: 28,
          ),
        ),
        title: Text(
          isLoading || evenement == null
              ? ""
              : "${evenement!.title} - ${evenement!.date}",
          style: TextStyle(
              color: MyStyle.night,
              fontSize: 18,
              fontWeight: FontWeight.w700,
              overflow: TextOverflow.ellipsis),
        ),
        centerTitle: true,
      ),
      body: isLoading || evenement == null
          ? Center(
              child: CircularProgressIndicator(
                color: MyStyle.cambridgeBlue,
              ),
            )
          : SizedBox(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                child: ListView.builder(
                    itemCount: produits.length,
                    itemBuilder: (context, index) {
                      return ItemForQuantity(
                        produit: produits[index],
                      );
                    }),
              ),
            ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECT_TOTAL_QUANTITY_COMMANDED_FOR_EVENT":
        for (var element in responseData) {
          Produit prod = Produit.fromShowingTotalforEventMap(element);

          produits.add(prod);
        }

        setState(() {
          isLoading = false;
        });

        break;

      case "tag_GET_EVENT_TO_SHOW":
        for (var element in responseData) {
          evenement = Evenement.fromMinimalMap(element);
        }

        setState(() {});

        break;
      default:
        // Case non gérée
        break;
    }
  }
}
