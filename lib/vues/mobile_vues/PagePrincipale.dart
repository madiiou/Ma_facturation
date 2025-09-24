import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:winnastock/engine/interface/Observateur.dart';
import 'package:winnastock/model/Model.dart';

import 'medium_screen/home/home.dart';

class PagePrincipale extends StatefulWidget {
  const PagePrincipale({super.key});

  @override
  _PagePrincipale createState() => _PagePrincipale();
}

class _PagePrincipale extends State<PagePrincipale> implements Observateur {
  late Model _model;

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() {
    _model = Model();
    _model.addObservateur(this);
  }

  @override
  Widget build(BuildContext context) {
    return const Home();
  }

  @override
  void update(var responseData, String tag) {}
}
