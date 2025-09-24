import 'package:flutter/material.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../../../utils/my_style.dart';

import '../change_number/change_number.dart';
import '../edit_profile/edit_profile.dart';
import 'widgets/view_profile_item.dart';

class ViewProfile extends StatefulWidget {
  const ViewProfile({super.key});
  static String routeName = "/view_profile";

  @override
  State<ViewProfile> createState() => _ViewProfileState();
}

class _ViewProfileState extends State<ViewProfile> {
  User? user;
  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";
  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() async {
    user = await User.loadFromPrefs();
    setState(() {});
  }

// Fonction pour afficher la boîte de dialogue d'alerte
  Future<void> _showAlertDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible:
          false, // Empêche de fermer la boîte de dialogue en tapant à l'extérieur
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Manque d\'autorisation '),
          content:
              const Text('Referez vous à votre employeur pour cette action'),
          icon: const Icon(Icons.warning),
          actions: <Widget>[
            TextButton(
              child: const Text('Fermer'),
              onPressed: () {
                Navigator.of(context).pop(); // Ferme la boîte de dialogue
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          color: MyStyle.antiflashWhite,
        ),
        child: Padding(
          padding: MediaQuery.of(context).size.height >= 1000
              ? const EdgeInsets.symmetric(horizontal: 100)
              : const EdgeInsets.all(10),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(
                  height: 50,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        size: 36,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 20),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha((0.8 * 255).toInt()),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: InkWell(
                          onTap: () {
                            Navigator.pushNamed(context, EditProfile.routeName,
                                arguments: {
                                  "user": user,
                                });
                          },
                          child: const Icon(Icons.edit)),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Stack(
                  children: [
                    const SizedBox(
                      width: double.infinity,
                      height: 200,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Container(
                        width: double.infinity,
                        height: 180,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          image: DecorationImage(
                            image: user!.image == "Image"
                                ? const AssetImage("assets/images/portrait.jpg")
                                    as ImageProvider
                                : NetworkImage("$basePah/${user!.image}"),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          height: 90,
                          width: 90,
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
                                image: user!.image == "Image"
                                    ? const AssetImage(
                                            "assets/images/portrait.jpg")
                                        as ImageProvider
                                    : NetworkImage("$basePah/${user!.image}")),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  "${user!.prenom} ${user!.nom}",
                  style: TextStyle(
                    color: MyStyle.night,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ViewProfileItem(
                      title: 'Modifier le Profil',
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          EditProfile.routeName,
                          arguments: {
                            "user": user,
                          },
                        );
                      },
                    ),
                    ViewProfileItem(
                      title: 'Changer de Numéro',
                      onPressed: () {
                        if (user!.type_user_id == 2) {
                          _showAlertDialog(context);
                        } else {
                          Navigator.pushNamed(
                            context,
                            ChangeNumber.routeName,
                            arguments: {
                              "user": user,
                              "changing": "changing",
                            },
                          );
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
