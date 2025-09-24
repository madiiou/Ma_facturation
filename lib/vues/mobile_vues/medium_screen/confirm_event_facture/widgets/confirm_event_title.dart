import 'package:flutter/material.dart';

import '../../../../../utils/my_style.dart';

class ConfirmEventTitle extends StatelessWidget {
  const ConfirmEventTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          flex: 2,
          child: FittedBox(
              child: Text(
            "Designations",
            style: TextStyle(
              color: MyStyle.night,
              fontWeight: FontWeight.bold,
            ),
          )),
        ),
        Flexible(
          flex: 2,
          child: FittedBox(
            child: Text(
              "Methode",
              style: TextStyle(
                color: MyStyle.night,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        Flexible(
          flex: 2,
          child: FittedBox(
              child: Text(
            "Qte",
            style: TextStyle(
              color: MyStyle.night,
              fontWeight: FontWeight.bold,
            ),
          )),
        ),
        const Flexible(flex: 2, child: Text("")),
      ],
    );
  }
}
