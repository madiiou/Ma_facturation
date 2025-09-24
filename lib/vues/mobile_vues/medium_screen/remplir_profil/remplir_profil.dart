import 'package:flutter/material.dart';
import 'package:winnastock/utils/my_style.dart';
import 'package:winnastock/vues/mobile_vues/medium_screen/create_entreprise/create_entreprise.dart';

class RemplirProfil extends StatefulWidget {
  const RemplirProfil({super.key});

  static String routeName = "/remplir_profile";

  @override
  State<RemplirProfil> createState() => _RemplirProfilState();
}

class _RemplirProfilState extends State<RemplirProfil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.15,
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                height: MediaQuery.of(context).size.height * 0.3,
                width: MediaQuery.of(context).size.width * 0.8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: const DecorationImage(
                    image: AssetImage("assets/images/rprofil.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Text(
              "Veillez d'abord remplir le profil de votre entreprise",
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: MyStyle.night,
                  fontWeight: FontWeight.w700,
                  fontSize: MediaQuery.of(context).size.width * 0.045),
            ),
            const SizedBox(
              height: 20,
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, CreateEntreprise.routeName);
              },
              child: Container(
                width: MediaQuery.of(context).size.width * 0.8,
                height: MediaQuery.of(context).size.height * 0.06,
                decoration: BoxDecoration(
                  color: MyStyle.night,
                ),
                child: Center(
                  child: Text(
                    "Ok,bien sûr",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: MediaQuery.of(context).size.width * 0.04,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                width: MediaQuery.of(context).size.width * 0.8,
                height: MediaQuery.of(context).size.height * 0.06,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: MyStyle.night,
                  ),
                ),
                child: Center(
                  child: Text(
                    "Retour",
                    style: TextStyle(
                      color: MyStyle.night,
                      fontWeight: FontWeight.w700,
                      fontSize: MediaQuery.of(context).size.width * 0.04,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
