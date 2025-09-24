import 'package:flutter/material.dart';

import '../../../../../utils/my_style.dart';

class ConfirmFactureTitle extends StatelessWidget {
  const ConfirmFactureTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          flex: 2,
          child: FittedBox(
              child: Text(
            "Designation",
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
              "U.D",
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
              "Prix Unitaire",
              style: TextStyle(
                color: MyStyle.night,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        Flexible(
          flex: 1,
          child: FittedBox(
              child: Text(
            "Qte",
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
            "Total",
            style: TextStyle(
              color: MyStyle.night,
              fontWeight: FontWeight.bold,
            ),
          )),
        ),
        const Flexible(flex: 1, child: Text("")),
      ],
    );
  }
}
