import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../providers/data_provider.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';
import '../add_user/add_user.dart';
import '../details_employe/details_employe.dart';

class MesEmployes extends StatefulWidget {
  const MesEmployes({super.key});
  static String routeName = "/mes_employes";

  @override
  State<MesEmployes> createState() => _MesEmployesState();
}

class _MesEmployesState extends State<MesEmployes> implements Observateur {
  User? user = User.fromNullVallue();
  late Model _model;
  late DataProvider _dataProvider;
  bool isLoading = true;
  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";
  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);

    _dataProvider = Provider.of<DataProvider>(context, listen: false);
    user = await User.loadFromPrefs();

    _refreshEmployes();
  }

  _refreshEmployes() {
    _model.selectionEmployesEntreprise(this, user!.entreprise_id.toString());
  }

  _deleteOneEmploye(BuildContext context, int id) async {
    bool confirmed = await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Confirmation"),
          content:
              const Text("Voulez-vous vraiment bannir ce(tte) employé(e)?"),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: const Text("Annuler"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(true);
              },
              child: const Text("Supprimer"),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      bool result = await _model.deleteEmploye(
        this,
        id.toString(),
      );

      if (result == true) {
        showScaffoldMessage(
          context,
          "Suppression effectuée",
          const Icon(
            Icons.check,
            color: Colors.white,
          ),
          MyStyle.cambridgeBlue,
        );
        _refreshEmployes();
      } else {
        showScaffoldMessage(
          context,
          "Erreur",
          const Icon(
            Icons.close,
            color: Colors.white,
          ),
          Colors.red.withOpacity(0.9),
        );
      }
    }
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
                Navigator.pushNamed(context, AddUser.routeName)
                    .then((value) => _refreshEmployes());
              },
              child: Container(
                height: MediaQuery.of(context).size.width * 0.1,
                width: MediaQuery.of(context).size.width * 0.1,
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Icon(
                  Icons.add,
                  size: MediaQuery.of(context).size.width * 0.05,
                  color: MyStyle.night,
                ),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Flexible(
              flex: 3,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                child: SizedBox(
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
                              color: Colors.black.withOpacity(0.1),
                            )
                          ],
                          shape: BoxShape.circle,
                          image: DecorationImage(
                              fit: BoxFit.cover,
                              image: user!.entreprise_logo == "Image"
                                  ? const AssetImage(
                                          "assets/images/produits/ordinateur.jpg")
                                      as ImageProvider
                                  : NetworkImage(
                                      "$basePah/${user!.entreprise_logo}")),
                        ),
                      ),
                      Text(
                        "Mes Employés",
                        style: MyStyle.myClientsInProfileTextStyle,
                      ),
                    ],
                  ),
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
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: isLoading
                        ? Center(
                            child: CircularProgressIndicator(
                                color: MyStyle.cambridgeBlue),
                          )
                        : _dataProvider.employes.isEmpty
                            ? Center(
                                child: Text(
                                  "Vous n'avez pas enregistré d'employés pour le moment."
                                  "Pour en ajouter un, cliquez sur le bouton plus en haut à droite.",
                                  style: MyStyle.isEmptyList,
                                ),
                              )
                            : ListView.builder(
                                itemCount: _dataProvider.employes.length,
                                itemBuilder: (context, index) {
                                  User employe = _dataProvider.employes[index];

                                  return Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: MediaQuery.of(context)
                                                    .size
                                                    .height >=
                                                1000
                                            ? 150
                                            : 20),
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.pushNamed(
                                            context, DetailsEmploye.routeName,
                                            arguments: {
                                              "employe": employe,
                                            }).then(
                                            (value) => _refreshEmployes());
                                      },
                                      child: Container(
                                        margin:
                                            const EdgeInsets.only(bottom: 15),
                                        decoration: BoxDecoration(
                                            color: MyStyle.antiflashWhite,
                                            borderRadius:
                                                BorderRadius.circular(20)),
                                        width: double.infinity,
                                        height: 70,
                                        child: ListTile(
                                          leading: employe.image == "Image"
                                              ? const CircleAvatar()
                                              : CircleAvatar(
                                                  backgroundImage: NetworkImage(
                                                      "$basePah/${employe.image}"),
                                                ),
                                          title: Text(
                                              "${employe.prenom} ${employe.nom}"),
                                          subtitle: Text(employe.telephone),
                                          trailing: InkWell(
                                            onTap: () {
                                              _deleteOneEmploye(
                                                  context, employe.id);
                                            },
                                            child: Icon(
                                              Icons.delete,
                                              size: 28,
                                              color: MyStyle.night,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                  )),
            )
          ],
        ));
  }

  @override
  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_SELECTION_EMPLOYES_ENTREPRISE_API":
        List<User> employes = [];
        setState(() {
          for (var element in responseData) {
            int id = int.tryParse(element["id"] ?? "0") ?? 0;
            String nom = element["nom"] ?? "";
            String prenom = element["prenom"] ?? "";
            String telephone = element["telephone"] ?? "";
            String addresse = element["addresse"] ?? "";
            String image = element["image"] ?? "";
            int typeUserId = int.tryParse(element["type_user_id"] ?? "0") ?? 0;

            User emp = User.Employes(
              id: id,
              nom: nom,
              prenom: prenom,
              telephone: telephone,
              addresse: addresse,
              image: image,
              type_user_id: typeUserId,
            );
            employes.add(emp);
          }

          _dataProvider.setEmployes(employes);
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
