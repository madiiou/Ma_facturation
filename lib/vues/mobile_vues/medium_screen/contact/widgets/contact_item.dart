import 'package:flutter/material.dart';

import '../../../../../utils/my_style.dart';

class ContactItem extends StatelessWidget {
  final String itemName;
  final Icon iconName;

  const ContactItem(
      {super.key, required this.iconName, required this.itemName});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Row(
          children: [
            const SizedBox(
              width: 15,
            ),
            iconName,
            const SizedBox(
              width: 20,
            ),
            Text(
              itemName,
              style: TextStyle(
                color: MyStyle.night,
                fontSize: 16, // Adjust the font size as needed
              ),
            )
          ],
        ),
      ),
    );
  }
}
