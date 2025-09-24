import 'package:flutter/material.dart';
import '../../../../../engine/entite/Physical/recus.dart';
import '../../../../../utils/my_style.dart';

class RecuItem extends StatelessWidget {
  final Recu recu;

  const RecuItem({super.key, required this.recu});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        title: Text(
          "Reçu #${recu.numero}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Montant: ${recu.montant} FCFA"),
            Text("Type: ${recu.type}"),
            Text("Date: ${recu.date_creation}"),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.visibility),
          onPressed: () {
            // Navigation vers les détails du reçu
            Navigator.pushNamed(
              context,
              '/recu_details',
              arguments: {'recu': recu},
            );
          },
        ),
      ),
    );
  }
}
