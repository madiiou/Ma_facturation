import 'package:flutter/material.dart';

import '../../../../../utils/my_style.dart';

// ignore: must_be_immutable
class MostValuableItem extends StatelessWidget {
  final String title;
  final String commentaire;
  final int number;
  int factureLivres = 0;
  int factureSoldes = 0;
  bool isEmployeProlifique = false;
  final String nom;

  MostValuableItem({
    super.key,
    required this.number,
    required this.title,
    required this.commentaire,
    required this.nom,
    this.factureLivres = 0,
    this.factureSoldes = 0,
    this.isEmployeProlifique = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        //borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: MyStyle.night,
            spreadRadius: 0,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(color: MyStyle.night),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 5,
                ),
                child: Text(
                  title,
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: MediaQuery.of(context).size.width * 0.033),
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          ListTile(
            leading: const CircleAvatar(
              backgroundImage: AssetImage("assets/images/portrait.jpg"),
            ),
            title: Text(
              nom,
              style: TextStyle(
                color: MyStyle.night,
                fontWeight: FontWeight.bold,
                fontSize: MediaQuery.of(context).size.width * 0.035,
              ),
            ),
            subtitle: Text(
              isEmployeProlifique
                  ? "$factureLivres/$number $commentaire"
                  : "$factureSoldes/$number $commentaire",
              style: TextStyle(
                color: MyStyle.night,
                fontWeight: FontWeight.w500,
                fontSize: MediaQuery.of(context).size.width * 0.033,
              ),
            ),
          ),
          const SizedBox(
            height: 5,
          )
        ],
      ),
    );
  }
}
