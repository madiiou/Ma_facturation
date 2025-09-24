import 'package:flutter/material.dart';

import '../../../../../utils/my_style.dart';

class SignupTextField extends StatefulWidget {
  final String inputName;
  final TextEditingController controllerName;
  final String? Function(String?)? validator;
  final bool obscur;
  final TextInputType inputType;

  const SignupTextField({
    super.key,
    required this.controllerName,
    required this.inputName,
    this.validator,
    required this.obscur,
    required this.inputType,
  });

  @override
  State<SignupTextField> createState() => _SignupTextFieldState();
}

class _SignupTextFieldState extends State<SignupTextField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        keyboardType: widget.inputType,
        controller: widget.controllerName,
        decoration: InputDecoration(
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(width: 0),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(width: 0),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(width: 0, color: Colors.red),
          ),
          labelText: widget.inputName,
          labelStyle: TextStyle(color: MyStyle.night),
          focusColor: MyStyle.cambridgeBlue,
        ),
        validator: widget.validator,
        obscureText: widget.obscur,
      ),
    );
  }
}
