import 'package:flutter/material.dart';

import '../../../../utils/my_style.dart';


class ChargingPage extends StatelessWidget {
  const ChargingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyStyle.cambridgeBlue,
      body: Center(child: Image.asset("assets/images/logo.png")),
    );
  }
}
