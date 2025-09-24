import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  final double height;
  final Color color;
  final Icon icon;
  final double width;
  final Text name;
  final VoidCallback onClick;
  const CustomContainer({
    super.key,
    required this.height,
    required this.color,
    required this.icon,
    required this.width,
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
          height: height,
          width: width,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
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
