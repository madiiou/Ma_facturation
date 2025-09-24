import 'package:flutter/material.dart';
import 'package:winnastock/utils/my_style.dart';

// ignore: must_be_immutable
class ModePaiementItem extends StatelessWidget {
  final IconData iconData;
  final String title;
  bool isActive;
  Function() onClick;

  ModePaiementItem({
    super.key,
    required this.iconData,
    required this.isActive,
    required this.title,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Column(
        children: [
          Container(
            height: MediaQuery.of(context).size.width * 0.15,
            width: MediaQuery.of(context).size.width * 0.2,
            decoration: BoxDecoration(
              border: isActive
                  ? Border.all(
                      color: MyStyle.cambridgeBlue,
                      width: 3,
                    )
                  : null,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(iconData),
          ),
          if (isActive) ...{
            Text(
              title,
              style: TextStyle(
                color: MyStyle.night,
                fontWeight: FontWeight.w800,
                fontSize: MediaQuery.of(context).size.width * 0.028
              ),
            ),
          }
        ],
      ),
    );
  }
}
