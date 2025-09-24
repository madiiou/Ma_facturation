import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../../../../engine/entite/Physical/user.dart';

import '../../../../engine/interface/Observateur.dart';
import '../../../../model/Model.dart';
import '../../../../providers/user_provider.dart';
import '../../../../utils/app_message.dart';
import '../../../../utils/my_style.dart';
import '../../mobile_vues/medium_screen/aide/aide.dart';
import '../../mobile_vues/medium_screen/contact/contact.dart';
import '../../mobile_vues/medium_screen/create_entreprise/create_entreprise.dart';
import '../../mobile_vues/medium_screen/entete_et_pied_de_page/entete_et_pied_de_page.dart';

import '../../mobile_vues/medium_screen/new_sign_up/new_sign_up.dart';
import '../../mobile_vues/medium_screen/profile/widgets/profile_item.dart';
import '../../mobile_vues/medium_screen/souscriptions/souscriptions.dart';
import '../../mobile_vues/medium_screen/statistics/statistics.dart';
import '../../mobile_vues/medium_screen/view_profile/view_profile.dart';
import '../web_mon_entreprise/web_mon_entreprise.dart';

class WebProfile extends StatefulWidget {
  static String routeName = "/web_profile";

  const WebProfile({super.key});
  @override
  State<WebProfile> createState() => _WebProfileState();
}

class _WebProfileState extends State<WebProfile> implements Observateur {
  User? user = User.fromNullVallue();
  late Model _model;
  late UserProvider userProvider;

  _refreshUserData() async {
    user = await User.loadFromPrefs();
    setState(() {});
  }

  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    _model = Model();
    _model.addObservateur(this);
    user = await User.loadFromPrefs();
    userProvider = Provider.of<UserProvider>(context, listen: false);
    setState(() {});
  }

  _deleteUserAccount() async {
    bool response = await _model.deleteUserAcount(
      this,
      user!.id.toString(),
    );

    if (response) {
      userProvider.logout();
      showScaffoldMessage(
          // ignore: use_build_context_synchronously
          context,
          "Votre compte à été supprimé",
          const Icon(
            Icons.close,
            color: Colors.white,
          ),
          Colors.redAccent);

      Navigator.pushNamedAndRemoveUntil(
        context,
        NewSignUp.routeName,
        (route) => false,
      );
    } else {
      Navigator.pop(context);
    }
  }

  void _showDeleteConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Confirmation de suppression"),
          content: const Text(
              "Êtes-vous sûr de vouloir supprimer votre compte ? Cette action est irréversible."),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                "Annuler",
                style: TextStyle(color: Colors.grey),
              ),
            ),
            TextButton(
              onPressed: () {
                _deleteUserAccount();
                Navigator.pop(context);
              },
              child: const Text(
                "Supprimer",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            color: Colors.white,
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.25,
              width: double.infinity,
              decoration: BoxDecoration(
                color: MyStyle.cambridgeBlue,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(120),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                child: Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(left: 10),
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.arrow_back,
                          size: MediaQuery.of(context).size.height >= 1000
                              ? 55
                              : 40,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Row(
                      children: [
                        Container(
                          height: MediaQuery.of(context).size.height >= 1000
                              ? 90
                              : 60,
                          width: MediaQuery.of(context).size.height >= 1000
                              ? 90
                              : 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: MyStyle.antiflashWhite,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(2),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(50),
                              child: user!.image != "Image"
                                  ? Image.network(
                                      "$basePah/${user!.image}",
                                      fit: BoxFit.cover,
                                    )
                                  : const Image(
                                      image: AssetImage(
                                          "assets/images/portrait.jpg"),
                                      fit: BoxFit.cover,
                                    ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ("${user!.prenom} ${user!.nom}").length < 20
                            ? Text(
                                "${user!.prenom} ${user!.nom}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 3,
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    user!.prenom,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 19,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    user!.nom,
                                    style: const TextStyle(
                                      fontSize: 19,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: MediaQuery.of(context).size.height <= 667
                  ? MediaQuery.of(context).size.height * 0.81
                  : MediaQuery.of(context).size.height * 0.79,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(50),
                ),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: MediaQuery.of(context).size.height >= 1000
                        ? const EdgeInsets.symmetric(horizontal: 150)
                        : const EdgeInsets.all(0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 30),
                        ProfileItem(
                          itemIcone: Icon(Icons.person, color: MyStyle.night),
                          itemName: "Profil",
                          onClick: () {
                            Navigator.pushNamed(context, ViewProfile.routeName)
                                .then((value) => _refreshUserData());
                          },
                        ),
                        ProfileItem(
                          itemIcone: Icon(Icons.help, color: MyStyle.night),
                          itemName: "Aide",
                          onClick: () {
                            Navigator.pushNamed(context, Aide.routeName);
                          },
                        ),
                        ProfileItem(
                          itemIcone: Icon(Icons.message, color: MyStyle.night),
                          itemName: "Nous Contacter",
                          onClick: () {
                            Navigator.pushNamed(context, Contact.routeName);
                          },
                        ),
                        const SizedBox(height: 80),
                        user!.type_user_id == 3
                            ? ProfileItem(
                                itemIcone:
                                    Icon(Icons.groups_2, color: MyStyle.night),
                                itemName: "Mon Entreprise",
                                onClick: () {
                                  Navigator.pushNamed(
                                    context,
                                    WebMonEntreprise.routeName,
                                  );
                                },
                              )
                            : user!.type_user_id != 2
                                ? SizedBox(
                                    width: double.infinity,
                                    height: 50,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 30),
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              MyStyle.cambridgeBlue,
                                          shape: ContinuousRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                        ),
                                        onPressed: () {
                                          Navigator.pushNamed(
                                            context,
                                            CreateEntreprise.routeName,
                                          );
                                        },
                                        child: const Text(
                                          "Créer une entreprise",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                        if (user!.type_user_id == 3) ...{
                          ProfileItem(
                            itemIcone:
                                Icon(Icons.subscriptions, color: MyStyle.night),
                            itemName: "Souscriptions",
                            onClick: () {
                              Navigator.pushNamed(
                                context,
                                Souscriptions.routeName,
                              );
                            },
                          ),
                          ProfileItem(
                            itemIcone:
                                Icon(Icons.show_chart, color: MyStyle.night),
                            itemName: "Statistiques",
                            onClick: () {
                              Navigator.pushNamed(
                                context,
                                Statistiques.routeName,
                              );
                            },
                          ),
                          ProfileItem(
                            itemIcone:
                                Icon(Icons.text_fields, color: MyStyle.night),
                            itemName: "Entête et pied de page",
                            onClick: () {
                              Navigator.pushNamed(
                                context,
                                EnteteEtPiedDePage.routeName,
                              );
                            },
                          )
                        },
                        const SizedBox(height: 40),
                        Container(
                          height: 50,
                          width: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: MyStyle.cambridgeBlue,
                          ),
                          margin: const EdgeInsets.only(left: 15),
                          child: InkWell(
                            onTap: () {
                              userProvider.logout();
                              Navigator.pushNamedAndRemoveUntil(
                                context,
                                NewSignUp.routeName,
                                (route) => false,
                              );
                            },
                            child: const Center(
                              child: Text(
                                "Se Déconnecter",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextButton(
                          onPressed: () {
                            _showDeleteConfirmationDialog(context);
                          },
                          child: Text(
                            "Supprimer mon compte",
                            style: TextStyle(
                              color: Colors.red.shade400,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void update(var responseData, String tag) {
    switch (tag) {
      case "tag_DELETE_USER_ACCOUNT":
        break;

      default:
        // Case non gérée
        break;
    }
  }
}
