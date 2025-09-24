import 'package:custom_text_form_field_plus/custom_text_form_field_plus.dart';
import 'package:flutter/material.dart';
import 'package:winnastock/utils/my_style.dart';

// ignore: non_constant_identifier_names
Widget ChangeableCustomTextfieldColum({
  required String title,
  required String hintText,
  required TextEditingController controller,
  ValueChanged<String>? onChanged,
  TextInputType keyboardType = TextInputType.number,
  bool isNumberValidation = true,
  Widget? trailingWidget, // Paramètre optionnel pour le widget à droite
}) {
  controller.addListener(() {
    if (onChanged != null) {
      onChanged(controller.text);
    }
  });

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
          if (trailingWidget != null) ...[
            const Spacer(), // Pour pousser le trailingWidget vers la droite
            trailingWidget, // Le widget à droite
          ],
        ],
      ),
      Builder(
        builder: (context) {
          return CustomTextFormField(
            controller: controller,
            keyboardType: keyboardType,
            hintText: hintText,
            validator: (String? value) {
              if (isNumberValidation) {
                Validations.contactNumberValidation(value);
              }
              return null;
            },
          );
        },
      ),
      const SizedBox(
        height: 5,
      ),
    ],
  );
}
