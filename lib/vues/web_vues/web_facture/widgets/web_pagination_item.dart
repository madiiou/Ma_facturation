// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

import '../../../../../utils/my_style.dart';

class WebPaginationItem extends StatelessWidget {
  final Function() onClick;
  final int returned;
  bool isActive = false;

  WebPaginationItem({
    super.key,
    required this.returned,
    required this.onClick,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: isActive ? MyStyle.night : Colors.white,
          boxShadow: isActive
              ? []
              : [
                  BoxShadow(
                    color: MyStyle.night,
                    spreadRadius: 0,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 5,
            ),
            child: Text(
              returned.toString(),
              style: TextStyle(
                  color: isActive ? Colors.white : MyStyle.night,
                  fontWeight: FontWeight.bold,
                  fontSize: MediaQuery.of(context).size.height * 0.038),
            ),
          ),
        ),
      ),
    );
  }
}
