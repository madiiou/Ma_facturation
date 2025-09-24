import 'package:flutter/material.dart';


showScaffoldMessage(BuildContext context, String message,Icon icone,Color color) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.height >= 1000 ? 150 : 20),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              height: 80,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(
                  Radius.circular(20),
                ),
                color: color,
              ),
              child: Center(
                child: Text(
                  message,
                  style: const TextStyle(overflow: TextOverflow.ellipsis),
                ),
              ),
            ),
            Positioned(
              top: -10,
              right: 4,
              child: Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                    shape: BoxShape.circle, color: color),
                child: icone
              ),
            ),
          ],
        ),
      ),
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      elevation: 0,
    ),
  );
}
