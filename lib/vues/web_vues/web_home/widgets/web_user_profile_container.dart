import 'package:flutter/material.dart';
import 'package:winnastock/utils/my_style.dart';

import '../../../../engine/entite/Physical/user.dart';

class WebUserProfileContainer extends StatelessWidget {
  final User user;
  final String basePah;
  final Function() onClick;
  const WebUserProfileContainer({
    super.key,
    required this.user,
    required this.basePah,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Column(
        children: [
          Container(
            height: MediaQuery.of(context).size.height * 0.06,
            width: MediaQuery.of(context).size.height * 0.06,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                fit: BoxFit.cover,
                image: user.image == "Image"
                    ? const AssetImage("assets/images/portrait.jpg")
                        as ImageProvider
                    : NetworkImage("$basePah/${user.image}"),
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "Mamadou Dian Bah",
            style: TextStyle(
              color: MyStyle.night,
              fontWeight: FontWeight.bold,
              fontSize: MediaQuery.of(context).size.height * 0.018,
            ),
          )
        ],
      ),
    );
  }
}
