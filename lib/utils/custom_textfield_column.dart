import 'package:custom_text_form_field_plus/custom_text_form_field_plus.dart';
import 'package:flutter/material.dart';
import 'package:winnastock/utils/my_style.dart';

// ignore: non_constant_identifier_names
Widget CustomTextFieldColumn({
  required String title,
  required CustomTextFormField customtextfield,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Container(
            margin: const EdgeInsets.only(left: 10),
            child: Text(
              title,
              style: TextStyle(
                color: MyStyle.night,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(
            width: 10,
          ),
        ],
      ),
      customtextfield,
      const SizedBox(
        height: 5,
      )
    ],
  );
}
