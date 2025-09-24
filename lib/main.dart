import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:provider/provider.dart';

import 'engine/corps/Application.dart';
import 'providers/data_provider.dart';
import 'providers/user_provider.dart';
import 'vues/mobile_vues/medium_screen/charging/charging.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Configure la StatusBar
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor:
        Colors.transparent, // Couleur de fond de la StatusBar (transparent ici)
    statusBarIconBrightness: Brightness.dark, // Icones et texte en noir
    statusBarBrightness: Brightness.light, // Pour iOS
  ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChargingPageWrapper(),
    );
  }
}

class ChargingPageWrapper extends StatefulWidget {
  const ChargingPageWrapper({super.key});

  @override
  _ChargingPageWrapperState createState() => _ChargingPageWrapperState();
}

class _ChargingPageWrapperState extends State<ChargingPageWrapper> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => MultiProvider(
            providers: [
              ChangeNotifierProvider<UserProvider>(
                  create: (_) => UserProvider()),
              ChangeNotifierProvider(create: (_) => DataProvider()),
            ],
            child: Application(),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const ChargingPage();
  }
}
