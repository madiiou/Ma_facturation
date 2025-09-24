import 'package:flutter/material.dart';

import '../../../../engine/entite/Physical/user.dart';
import '../../../../utils/my_style.dart';
import '../change_number/change_number.dart';
import '../edit_profile/edit_profile.dart';

class DetailsEmploye extends StatefulWidget {
  const DetailsEmploye({super.key});

  static String routeName = "/details_employe";

  @override
  State<DetailsEmploye> createState() => _DetailsEmployeState();
}

class _DetailsEmployeState extends State<DetailsEmploye> {
  User? employe;
  String basePah = "https://apistock.wiseandwinner.com/Images/Produits";

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    employe = args["employe"];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.height >= 1000 ? 200 : 15,
            vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 30,
              ),
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(
                    Icons.arrow_back,
                    size: 36,
                  ),
                ),
              ),
              const SizedBox(
                height: 65,
              ),
              Align(
                alignment: Alignment.center,
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.5,
                  width: MediaQuery.of(context).size.width * 0.7,
                  decoration: BoxDecoration(
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.grey, // Couleur de l'ombre
                        blurRadius: 10.0, // Rayon du flou de l'ombre
                        spreadRadius: 2.0, // Étalement de l'ombre
                        offset: Offset(
                          4.0, // Décalage horizontal de l'ombre
                          4.0, // Décalage vertical de l'ombre
                        ),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: employe!.image == "Image"
                          ? const AssetImage("assets/images/portrait.jpg")
                              as ImageProvider
                          : NetworkImage("$basePah/${employe!.image}"),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Container(
                margin: const EdgeInsets.only(left: 50),
                child: Text(
                  "${employe!.prenom} ${employe!.nom} ",
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: MyStyle.cambridgeBlue),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Align(
                alignment: Alignment.center,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.7,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flex(
                        direction: Axis.horizontal,
                        children: [
                          const Icon(Icons.location_on),
                          Text(employe!.addresse.toString()),
                        ],
                      ),
                      Flex(
                        direction: Axis.horizontal,
                        children: [
                          const Icon(Icons.phone),
                          Text(employe!.telephone.toString()),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 100,
              ),
              Align(
                alignment: Alignment.center,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.7,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, EditProfile.routeName,
                              arguments: {
                                "user": employe,
                              });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MyStyle.cambridgeBlue,
                          minimumSize: const Size(0, 50),
                        ),
                        child: Icon(Icons.edit),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            ChangeNumber.routeName,
                            arguments: {
                              "user": employe,
                            },
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MyStyle.night,
                          minimumSize: const Size(0, 50),
                        ),
                        child: Text("Attriibuer un autre numéro"),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
