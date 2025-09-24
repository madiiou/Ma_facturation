import 'package:flutter/material.dart';

class CreateFactureTitle extends StatefulWidget {
  const CreateFactureTitle({super.key});

  @override
  State<CreateFactureTitle> createState() => _CreateFactureTitleState();
}

class _CreateFactureTitleState extends State<CreateFactureTitle> {
  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          flex: 2,
          child: FittedBox(child: Text("Désignation")),
        ),
        Flexible(
          flex: 2,
          child: FittedBox(child: Text("U.D")),
        ),
        Flexible(
          flex: 2,
          child: FittedBox(child: Text("Prix unitaire")),
        ),
        Flexible(
          flex: 1,
          child: FittedBox(child: Text("Qte")),
        ),
        Flexible(
          flex: 2,
          child: FittedBox(child: Text("Total")),
        ),
        Flexible(flex: 1, child: Text("")),
      ],
    );
  }
}
