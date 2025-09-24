import 'package:flutter/material.dart';

import '../../../../../utils/my_style.dart';

class CustomContainer extends StatelessWidget {
  final Icon icon;

  final Text name;
  final VoidCallback onClick;
  const CustomContainer({
    super.key,
    required this.icon,
    required this.name,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: InkWell(
        onTap: onClick,
        child: Container(
          height: MediaQuery.of(context).size.height * 0.2,
          width: MediaQuery.of(context).size.height / 2,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: MyStyle.night,
                spreadRadius: 0,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                icon,
                name,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
