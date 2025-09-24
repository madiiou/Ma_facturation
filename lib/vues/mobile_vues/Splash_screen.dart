import 'package:flutter/material.dart';

//classe de la page de chargement
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/images/splash_back.jpg'),
              fit: BoxFit.cover)),
      child: const Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text('veuiilez patienter'),
          )
        ],
      )),
    ));
  }
}
