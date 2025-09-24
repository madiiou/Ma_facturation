import 'package:flutter/material.dart';

import '../../../../../utils/my_style.dart';

// ignore: must_be_immutable
class CustomTextInput extends StatelessWidget {
  final String inputName;
  final TextEditingController controllerName;
  final TextInputType type;
  final String? Function(String?)? validator; // Modifiez le type de validator
  final bool readOnly;
  Function(String?)? onChage;

  CustomTextInput(
      {super.key,
      required this.controllerName,
      required this.inputName,
      required this.type,
      required this.validator, // Mettez à jour le constructeur
      this.readOnly = false,
      this.onChage});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        validator: validator,
        onChanged: onChage,
        keyboardType: type,
        readOnly: readOnly,
        controller: controllerName,
        decoration: InputDecoration(
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(width: 1, color: MyStyle.night),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(width: 1, color: MyStyle.night),
          ),
          label: Text(inputName),
          labelStyle: TextStyle(color: MyStyle.night),
          focusColor: MyStyle.cambridgeBlue,
        ),
      ),
    );
  }
}
