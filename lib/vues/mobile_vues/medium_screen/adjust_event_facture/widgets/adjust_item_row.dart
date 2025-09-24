import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/item_row.dart';
import '../../../../../engine/entite/Physical/user.dart';

class AdjustItemRow extends StatefulWidget {
  final ItemRow item;
  const AdjustItemRow({required Key key, required this.item}) : super(key: key);

  @override
  State<AdjustItemRow> createState() => _AdjustItemRowState();
}

class _AdjustItemRowState extends State<AdjustItemRow>
    with AutomaticKeepAliveClientMixin {
  List<ItemRow> items = [];

  User? user = User.fromNullVallue();

  TextEditingController designationController = TextEditingController();
  TextEditingController methodeController = TextEditingController();
  TextEditingController prixController = TextEditingController();
  TextEditingController quantiteController = TextEditingController();
  TextEditingController totaleController = TextEditingController();

  FocusNode prixFocusNode = FocusNode();
  FocusNode totaleFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _afterInit();
  }

  _afterInit() {
    designationController.text = widget.item.designation;
    methodeController.text = widget.item.methode;
    prixController.text = widget.item.prix.toString();
    quantiteController.text = widget.item.quantite.toString();
    totaleController.text = widget.item.totale.toString();
  }

  _caluclateTotale() {
    var prix = double.parse(prixController.text);
    var quantite = int.parse(quantiteController.text);

    double totale = prix * quantite;
    totaleController.text = totale.toString();
    widget.item.totale = totale;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      children: [
        Row(
          children: [
            Flexible(
              flex: 2,
              child: TextField(
                keyboardType: TextInputType.text,
                readOnly: true,
                controller: designationController,
                decoration: const InputDecoration(
                    labelText: 'Designation', border: InputBorder.none),
              ),
            ),
            Flexible(
              flex: 1,
              child: TextField(
                keyboardType: TextInputType.number,
                readOnly: true,
                controller: methodeController,
                decoration: const InputDecoration(
                    labelText: 'methode', border: InputBorder.none),
              ),
            ),
            Flexible(
              flex: 2,
              child: TextField(
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  widget.item.prix = double.parse(value);
                  widget.item.totale =
                      double.parse(value) * widget.item.quantite;
                  _caluclateTotale();
                },
                focusNode: prixFocusNode,
                controller: prixController,
                decoration: const InputDecoration(
                    labelText: 'Prix', border: InputBorder.none),
              ),
            ),
            Flexible(
              flex: 1,
              child: TextField(
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  widget.item.quantite = int.parse(value);
                  _caluclateTotale();
                },
                controller: quantiteController,
                decoration: const InputDecoration(
                    labelText: 'Quantité', border: InputBorder.none),
              ),
            ),
            Flexible(
              flex: 2,
              child: TextField(
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  widget.item.totale = double.parse(value);
                },
                controller: totaleController,
                focusNode: totaleFocusNode,
                decoration: const InputDecoration(
                    labelText: 'Total', border: InputBorder.none),
              ),
            ),
          ],
        )
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;
}
