import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ValidationPage extends StatefulWidget {
  const ValidationPage({super.key});

  @override
  ValidationPageState createState() => ValidationPageState();
}

class ValidationPageState extends State<ValidationPage> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(),
      body: Center(
          child: Container(
        padding: const EdgeInsets.all(6),
        width: width / 1.5,
        height: height / 2,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                width: 3, color: const Color.fromRGBO(2, 179, 185, 1))),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            textInContainer(
                txt: "Saisissez le code que vous avez reçu par SMS", size: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                champValidation(),
                champValidation(),
                champValidation(),
                champValidation()
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                textInContainer(txt: "J'ai pas reçu de code", size: 14),
                TextButton(
                    onPressed: () {},
                    child: const Text(
                      "renvoyer le code",
                      style: TextStyle(
                          fontSize: 14, color: Colors.lightBlueAccent),
                    ))
              ],
            )
          ],
        ),
      )),
    );
  }

  Text textInContainer({required String txt, required double size}) {
    return Text(
      txt,
      style: TextStyle(fontSize: size),
      textAlign: TextAlign.center,
    );
  }

  Widget champValidation() {
    return SizedBox(
      height: 68,
      width: 64,
      child: TextField(
        decoration: InputDecoration(
          hintText: 'X',
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
        ),
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        inputFormatters: [
          LengthLimitingTextInputFormatter(1),
          FilteringTextInputFormatter.digitsOnly
        ],
      ),
    );
  }
}
