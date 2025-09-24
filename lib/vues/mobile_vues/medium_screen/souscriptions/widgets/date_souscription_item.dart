import 'package:flutter/material.dart';
import 'package:winnastock/utils/my_style.dart';

// ignore: must_be_immutable
class DateSouscriptionItem extends StatelessWidget {
  final String title, value;
  bool isFistDate = true;
  DateSouscriptionItem({
    super.key,
    required this.title,
    required this.value,
    this.isFistDate = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border(
              left: isFistDate
                  ? BorderSide(
                      color: MyStyle.night,
                      width: 4,
                    )
                  : BorderSide.none,
              right: !isFistDate
                  ? BorderSide(
                      color: MyStyle.night,
                      width: 4,
                    )
                  : BorderSide.none,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: MyStyle.night,
                    fontWeight: FontWeight.w700,
                    fontSize: MediaQuery.of(context).size.width * 0.035,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    color: MyStyle.night,
                    fontWeight: FontWeight.w700,
                    fontSize: MediaQuery.of(context).size.width * 0.035,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
