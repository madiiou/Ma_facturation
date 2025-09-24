import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';


import '../../../../providers/data_provider.dart';
import '../../../../utils/my_style.dart';
import 'widget/add_item_row_for_edit.dart';
import 'widget/confirm_edit_facture.dart';
import 'widget/edit_facture_item.dart';
import 'widget/edit_facture_item_row.dart';

class EditFacture extends StatelessWidget {
  const EditFacture({super.key});

  static String routeName = "/edit_facture";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            FontAwesomeIcons.arrowLeft,
            color: MyStyle.night,
          ),
        ),
        title: Text(
          "Editer une facture",
          style: TextStyle(
            color: MyStyle.night,
            fontWeight: FontWeight.w700,
            fontSize: MediaQuery.of(context).size.width * 0.04,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: MyStyle.night,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AddItemRowForEdit.routeName,
                );
              },
              child: Icon(
                FontAwesomeIcons.plus,
                color: Colors.white,
                size: MediaQuery.of(context).size.width * 0.045,
              ),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Column(
          children: [
            Expanded(
              child: Consumer<DataProvider>(
                builder: (context, dataProvider, child) {
                  return ListView.builder(
                    itemCount: dataProvider.items.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(4),
                        child: GestureDetector(
                          onTap: () async {
                            // Naviguer vers l'écran de modification avec l'index
                          
                             await Navigator.pushNamed(
                              context,
                              EditFactureItemRow.routeName,
                              arguments: {
                                'item': dataProvider.items[index],
                                'index': index, // Passer l'index de l'élément
                              },
                            );
                          },
                          child: EditFactureItem(
                            item: dataProvider.items[index],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        elevation: 0,
        child: Center(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: MyStyle.night,
            ),
            onPressed: () {
              Navigator.pushNamed(
                context,
                ConfirmEditFacture.routeName,
              );
            },
            child: Text(
              "Visualiser",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: MediaQuery.of(context).size.width * 0.04,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
