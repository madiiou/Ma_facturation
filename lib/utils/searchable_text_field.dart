import 'package:flutter/material.dart';
import 'package:drop_down_search_field/drop_down_search_field.dart';

import 'my_style.dart';

Widget CustomSearchableDropDownField({
  required List<String> items,
  required String title,
  required String hintText,
  required TextEditingController dropdownSearchFieldController,
  required Function(String) onSuggestionSelected,
  Function(String)? onChanged, // Nouveau paramètre optionnel
  Function(bool)? onSuggestionsBoxToggle,
}) {
  SuggestionsBoxController suggestionBoxController = SuggestionsBoxController();

  return Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: 8,
      vertical: 5,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: MyStyle.night,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(
          height: 5,
        ),
        DropDownSearchFormField(
          textFieldConfiguration: TextFieldConfiguration(
            controller: dropdownSearchFieldController,
            onChanged: (value) {
              // Appelle la fonction onChanged si elle est fournie
              onChanged?.call(value);
            },
            decoration: InputDecoration(
              hintText: hintText,
              focusColor: MyStyle.night,
              hoverColor: MyStyle.night,
              border: OutlineInputBorder(
                borderSide: BorderSide(color: MyStyle.night),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: MyStyle.night),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: MyStyle.night),
              ),
              errorBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.red),
              ),
            ),
          ),
          suggestionsCallback: (pattern) {
            return items
                .where(
                  (item) => item.toLowerCase().contains(
                        pattern.toLowerCase(),
                      ),
                )
                .toList();
          },
          itemBuilder: (context, String suggestion) {
            return ListTile(
              title: Text(suggestion),
            );
          },
          itemSeparatorBuilder: (context, index) {
            return const Divider();
          },
          transitionBuilder: (context, suggestionsBox, controller) {
            return suggestionsBox;
          },
          onSuggestionSelected: (String suggestion) {
            onSuggestionSelected(suggestion);
          },
          
          onSuggestionsBoxToggle: (value) {
            onSuggestionsBoxToggle?.call(value);
          },
          suggestionsBoxController: suggestionBoxController,
          validator: (value) =>
              value!.isEmpty ? 'Veuillez sélectionner un élément' : null,
          displayAllSuggestionWhenTap: true,
        ),
        const SizedBox(
          height: 15,
        ),
      ],
    ),
  );
}
