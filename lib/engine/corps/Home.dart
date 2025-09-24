import 'package:flutter/material.dart';

import '../../vues/mobile_vues/PagePrincipale.dart';
import '../interface/Observateur.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> implements Observateur {
  @override
  Widget build(BuildContext context) {
    return PagePrincipale();
  }

  @override
  void update(List<dynamic> liste, String type) {
    // TODO: implement update
  }

  /*chargementTerminer() {
    setState(() {
      this._chargement = true;
    });
  }*/
}
