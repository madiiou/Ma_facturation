import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/item_row.dart';

class ConfirmItemRow extends StatefulWidget {
  final ItemRow itemRow;

  final VoidCallback onDelete;
  const ConfirmItemRow(
      {required Key key, required this.itemRow, required this.onDelete})
      : super(key: key);

  @override
  State<ConfirmItemRow> createState() => _ConfirmItemRowState();
}

class _ConfirmItemRowState extends State<ConfirmItemRow> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
              flex: 2,
              child: FittedBox(child: Text(widget.itemRow.designation))),
          Flexible(
            flex: 2,
            child: FittedBox(child: Text(widget.itemRow.methode)),
          ),
          Flexible(
            flex: 2,
            child: FittedBox(child: Text(widget.itemRow.prix.toString())),
          ),
          Flexible(
            flex: 1,
            child: FittedBox(child: Text(widget.itemRow.quantite.toString())),
          ),
          Flexible(
            flex: 2,
            child: FittedBox(child: Text(widget.itemRow.totale.toString())),
          ),
          Flexible(
            flex: 1,
            child: IconButton(
              onPressed: () {
                widget.onDelete();
              },
              icon: const Icon(Icons.delete),
            ),
          )
        ],
      ),
    );
  }
}
