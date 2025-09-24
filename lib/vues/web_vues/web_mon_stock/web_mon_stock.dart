import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../engine/entite/Physical/stock.dart';
import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../providers/data_provider.dart';
import '../../../../utils/my_style.dart';
import '../../mobile_vues/medium_screen/add_stock/add_stock.dart';
import '../../mobile_vues/medium_screen/delete_stock/delete_stock.dart';

import '../web_produits_in_stock/web_produits_in_stock.dart';

class WebMonStock extends StatefulWidget {
  const WebMonStock({super.key});
  static String routeName = "/web_mon_stock";

  @override
  State<WebMonStock> createState() => _WebMonStockState();
}

class _WebMonStockState extends State<WebMonStock> implements Observateur {
  User? user = User.fromNullVallue();

  late Model _model;
  late DataProvider _dataProvider;
  bool isLoading = true;

  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

  @override
  void initState() {
    _afterInit();
    super.initState();
  }

  _afterInit() async {
    _model = Model();

    _dataProvider = Provider.of<DataProvider>(context, listen: false);
    user = await User.loadFromPrefs();

    _model.addObservateur(this);
    _refreshStocks();
  }

  _refreshStocks() {
    _model.selectionStocs(this, user!.entreprise_id.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyStyle.cambridgeBlue,
      appBar: AppBar(
        backgroundColor: MyStyle.cambridgeBlue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            size: 40,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          InkWell(
            onTap: () {
              Navigator.pushNamed(context, AddStock.routeName)
                  .then((value) => _refreshStocks());
            },
            child: Container(
              height: MediaQuery.of(context).size.height * 0.1,
              width: MediaQuery.of(context).size.height * 0.1,
              margin: const EdgeInsets.only(right: 10, top: 20),
              decoration: BoxDecoration(
                color: Colors.white.withAlpha((0.8 * 255).toInt()),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Icon(
                Icons.add,
                size: MediaQuery.of(context).size.height * 0.05,
                color: MyStyle.night,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Flexible(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    user!.entreprise_nom,
                    style: MyStyle.myClientsInProfileTextStyle,
                  ),
                  Container(
                    height: MediaQuery.of(context).size.height / 9,
                    width: MediaQuery.of(context).size.height / 9,
                    decoration: BoxDecoration(
                      border: Border.all(width: 3, color: Colors.white),
                      boxShadow: [
                        BoxShadow(
                          spreadRadius: 2,
                          blurRadius: 10,
                          color: Colors.black.withAlpha(
                            (0.1 * 255).toInt(),
                          ),
                        )
                      ],
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: user!.entreprise_logo == "Image"
                            ? const AssetImage(
                                    "assets/images/produits/ordinateur.jpg")
                                as ImageProvider
                            : NetworkImage("$basePah/${user!.entreprise_logo}"),
                      ),
                    ),
                  ),
                  Text(
                    "Mon Stock",
                    style: MyStyle.myClientsInProfileTextStyle,
                  ),
                ],
              ),
            ),
          ),
          Flexible(
            flex: 7,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                child: isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                          color: MyStyle.cambridgeBlue,
                        ),
                      )
                    : ListView.builder(
                        itemCount: _dataProvider.stocks.length,
                        itemBuilder: (context, index) {
                          Stock stock = _dataProvider.stocks[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 80),
                            child: InkWell(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  WebProduitsInStock.routeName,
                                  arguments: {'stockID': stock.id},
                                );
                              },
                              child: Stack(
                                children: [
                                  Container(
                                    height: MediaQuery.of(context).size.height *
                                        0.3,
                                    margin:
                                        MediaQuery.of(context).size.height >=
                                                1000
                                            ? const EdgeInsets.only(bottom: 20)
                                            : const EdgeInsets.all(0),
                                    decoration: BoxDecoration(
                                      color: MyStyle.antiflashWhite,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                  Positioned(
                                    left: 0,
                                    right: 0,
                                    bottom:
                                        MediaQuery.of(context).size.height >=
                                                1000
                                            ? 70
                                            : 20,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20),
                                      child: Container(
                                        width: double.infinity,
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.18,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            color: Colors.white),
                                        child: Center(
                                          child: Text(
                                            stock.nom,
                                            style: TextStyle(
                                                fontSize: 24,
                                                fontWeight: FontWeight.bold,
                                                color: MyStyle.night),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 20,
                                    left: 20,
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.pushNamed(
                                                context, AddStock.routeName,
                                                arguments: {
                                              "stock": stock,
                                            })
                                            .then((value) => _refreshStocks());
                                      },
                                      child: Icon(
                                        Icons.edit,
                                        color: MyStyle.cambridgeBlue,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 20,
                                    right: 20,
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.pushNamed(
                                                context, DeleteStock.routeName,
                                                arguments: {
                                              "deletedStockId": stock.id,
                                            })
                                            .then((value) => _refreshStocks());
                                      },
                                      child: Icon(
                                        Icons.delete,
                                        color: MyStyle.night,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_STOCKS_API":
        List<Stock> stocks = [];
        setState(() {
          for (var element in responseData) {
            int id = int.tryParse(element["id"] ?? "0") ?? 0;
            int entrepriseId =
                int.tryParse(element["entreprise_id"] ?? "0") ?? 0;
            String nom = element["nom"] ?? "";

            Stock stock = Stock(id: id, entreprise_id: entrepriseId, nom: nom);
            stocks.add(stock);
          }
          _dataProvider.setStocks(stocks);
          setState(() {
            isLoading = false;
          });
        });

        break;

      default:
        // Case non gérée
        break;
    }
  }
}
