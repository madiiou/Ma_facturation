import 'package:flutter/material.dart';
import 'package:winnastock/utils/my_style.dart';

// ignore: must_be_immutable
class SouscriptionPaiementItem extends StatelessWidget {
  final String title;
  final Function() onClicked;
  bool isImageWidget = false;
  String imagePath = "";

  SouscriptionPaiementItem({
    super.key,
    required this.title,
    required this.onClicked,
    this.isImageWidget = false,
    this.imagePath = "",
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: GestureDetector(
        onTap: onClicked,
        child: Container(
          height: MediaQuery.of(context).size.height * 0.14,
          width: MediaQuery.of(context).size.width * 0.7,
          margin: const EdgeInsets.only(bottom: 25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: MyStyle.night,
            ),
          ),
          child: isImageWidget
              ? Padding(
                  padding: const EdgeInsets.all(5),
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.14,
                    width: MediaQuery.of(context).size.width * 0.7,
                    decoration: BoxDecoration(
                      color: MyStyle.night,
                      borderRadius: BorderRadius.circular(15),
                      image: DecorationImage(
                        image: AssetImage(
                          imagePath,
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.all(5),
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.14,
                    width: MediaQuery.of(context).size.width * 0.7,
                    decoration: BoxDecoration(
                      color: MyStyle.night,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        title,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: MediaQuery.of(context).size.width * 0.055,
                        ),
                      ),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
