import 'package:flutter/material.dart';

import '../../../../../utils/my_style.dart';

class ViewProfileItem extends StatelessWidget {
  final String title;
  final Function()? onPressed;
  const ViewProfileItem(
      {super.key, required this.title, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: InkWell(
        onTap: onPressed,
        child: Container(
          height: 200,
          width: MediaQuery.of(context).size.height >= 1000
              ? MediaQuery.of(context).size.width / 3.2
              : MediaQuery.of(context).size.width / 2.8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: MyStyle.night,
          ),
          child: Center(
            child: FittedBox(
              child: Text(
                title,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
