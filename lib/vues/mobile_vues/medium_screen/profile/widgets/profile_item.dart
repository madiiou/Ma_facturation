import 'package:flutter/material.dart';

import '../../../../../utils/my_style.dart';

class ProfileItem extends StatelessWidget {
  final Icon itemIcone;
  final String itemName;
  final VoidCallback onClick;

  const ProfileItem(
      {super.key,
      required this.itemIcone,
      required this.itemName,
      required this.onClick});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onClick,
      child: Container(
        height: 50,
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
            color: MyStyle.antiflashWhite,
            borderRadius: BorderRadius.circular(20)),
        child: Center(
          child: ListTile(
            leading: Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                  border: Border.all(color: MyStyle.night),
                  borderRadius: BorderRadius.circular(10)),
              child: Center(
                child: itemIcone,
              ),
            ),
            title: Text(
              itemName,
              style: TextStyle(
                  fontSize: 20,
                  color: MyStyle.night,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}
