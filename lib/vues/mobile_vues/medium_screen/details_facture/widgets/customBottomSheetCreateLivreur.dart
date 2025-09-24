import 'package:custom_text_form_field_plus/custom_text_form_field_plus.dart';
import 'package:flutter/material.dart';

import '../../../../../utils/custom_textfield_column.dart';
import '../../../../../utils/my_style.dart';

void customBottomSheetCreateLivreur({
  required BuildContext context,
  required String title,
  required String message,
  required TextEditingController prenomController,
  required TextEditingController nomController,
  required TextEditingController contactController,
  required TextEditingController adresseCOntroller,
  required GlobalKey formKey,
  required Function() onConfirm,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Permet d'ajuster la hauteur selon le contenu
    backgroundColor: Colors.transparent, // Permet d'éviter les bords blancs
    builder: (BuildContext context) {
      return Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          ),
        ),
        padding: const EdgeInsets.all(8),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width * 0.04,
                    fontWeight: FontWeight.bold,
                    color: MyStyle.night,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width * 0.033,
                    fontWeight: FontWeight.w400,
                    color: MyStyle.night,
                  ),
                ),
                const SizedBox(height: 20),
                CustomTextFieldColumn(
                  title: "Prénom",
                  customtextfield: CustomTextFormField(
                    controller: prenomController,
                    keyboardType: TextInputType.name,
                    hintText: 'Entrer le prénom du transporteur',
                    validator: (String? value) =>
                        Validations.emptyValidation(value),
                  ),
                ),
                CustomTextFieldColumn(
                  title: "Nom",
                  customtextfield: CustomTextFormField(
                    controller: nomController,
                    keyboardType: TextInputType.name,
                    hintText: 'Entrer le nom du transporteur',
                    validator: (String? value) =>
                        Validations.emptyValidation(value),
                  ),
                ),
                CustomTextFieldColumn(
                  title: "Contact",
                  customtextfield: CustomTextFormField(
                    controller: contactController,
                    keyboardType: TextInputType.number,
                    hintText: 'Entrer le contact du transporteur',
                    validator: (String? value) =>
                        Validations.emptyValidation(value),
                  ),
                ),
                CustomTextFieldColumn(
                  title: "Adresse(Facultatif)",
                  customtextfield: CustomTextFormField(
                    controller: adresseCOntroller,
                    keyboardType: TextInputType.name,
                    hintText: "Entrer l'adresse du transporteur",
                  ),
                ),
                const SizedBox(height: 20,),
                // const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextButton(
                      /*style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                        ),*/
                      onPressed: () {
                        Navigator.pop(context); // Ferme le BottomSheet
                      },
                      child: Text(
                        "Retour",
                        style: TextStyle(color: MyStyle.night),
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: MyStyle.night,
                      ),
                      onPressed: onConfirm,
                      child: const Text(
                        "Générer le bon",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
