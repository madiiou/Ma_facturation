import 'package:flutter/material.dart';
import 'package:winnastock/utils/my_style.dart';

// ignore: must_be_immutable
class WebNavigationItem extends StatelessWidget {
  final Function() onClick;
  final IconData iconData;
  final String title;

  bool isActive = false;
  WebNavigationItem({
    super.key,
    required this.onClick,
    required this.iconData,
    required this.title,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        child: Row(
          children: [
            Icon(
              iconData,
              color: isActive ? MyStyle.cambridgeBlue : MyStyle.night,
              size: MediaQuery.of(context).size.height * 0.03,
            ),
            const SizedBox(
              width: 5,
            ),
            Text(
              title,
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.height * 0.015,
                fontWeight: FontWeight.w700,
                color: isActive ? MyStyle.cambridgeBlue : MyStyle.night,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
