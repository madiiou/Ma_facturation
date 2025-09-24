import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/item_row.dart';
import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../utils/my_style.dart';

class FactureContents extends StatelessWidget {
  final List<ItemRow> items;
  final String? fromEntreprise;
  final User user;
  const FactureContents({
    super.key,
    required this.items,
    required this.fromEntreprise,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int index = 0; index < items.length; index++)
          Stack(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height / 16,
                width: double.infinity,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                left: 0,
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Stack(
                            children: [
                              FittedBox(
                                child: Text(items[index].designation),
                              ),
                            ],
                          ),
                        ),
                        Flexible(
                          child: Text(items[index].methode),
                        ),
                        Flexible(
                            child: FittedBox(
                                child: Text(items[index].prix.toString()))),
                        Flexible(
                            child: FittedBox(
                                child: Text(items[index].quantite.toString()))),
                        Flexible(
                          child: FittedBox(
                              child: Text(items[index].totale.toString())),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              items[index].inStock == false &&
                      fromEntreprise != null &&
                      user.type_user_id > 1
                  ? Positioned(
                      top: 0,
                      right: 5,
                      child: Container(
                        height:
                            MediaQuery.of(context).size.height <= 667 ? 15 : 20,
                        width:
                            MediaQuery.of(context).size.height <= 667 ? 15 : 20,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.redAccent,
                        ),
                        child: Center(
                          child: Text(
                            "HS",
                            style: TextStyle(
                                fontSize:
                                    MediaQuery.of(context).size.height <= 667
                                        ? 8
                                        : 10,
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ],
          ),
        const SizedBox(
          height: 25,
        ),
        Divider(
          height: 5,
          color: MyStyle.night,
        ),
      ],
    );
  }
}
