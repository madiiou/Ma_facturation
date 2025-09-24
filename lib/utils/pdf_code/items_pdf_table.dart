import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../engine/entite/Physical/item_row.dart';
import '../my_style.dart';

pw.Widget itemsPdfTable({
  required List<ItemRow> items,
  bool isHeaderIncluded = true,
  bool isBonDeLivraison = false,
  required bool isForEvent,
}) {
  return pw.Table(
    children: [
      // En-tête du tableau
      if (isHeaderIncluded) ...{
        pw.TableRow(
          decoration: pw.BoxDecoration(
            color: PdfColor.fromInt(
              MyStyle.night.value,
            ),
          ),
          children: [
            // Colonne "Désignation" avec flex 2
            pw.Flexible(
              flex: 2,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(8),
                child: pw.Text(
                  'Désignation',
                  style: pw.TextStyle(
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColor.fromInt(
                      Colors.white.value,
                    ),
                  ),
                ),
              ),
            ),
            // Autres colonnes avec flex 1
            pw.Flexible(
              flex: 1,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(8),
                child: pw.Text(
                  'Unité de distribution',
                  style: pw.TextStyle(
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColor.fromInt(
                      Colors.white.value,
                    ),
                  ),
                ),
              ),
            ),
            if (!isForEvent) ...{
              if (!isBonDeLivraison) ...{
                pw.Flexible(
                  flex: 1,
                  child: pw.Padding(
                    padding: const pw.EdgeInsets.all(8),
                    child: pw.Text(
                      'Prix Unitaire',
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromInt(
                          Colors.white.value,
                        ),
                      ),
                    ),
                  ),
                ),
              },
            },

            pw.Flexible(
              flex: 1,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(8),
                child: pw.Text(
                  'Quantité',
                  style: pw.TextStyle(
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColor.fromInt(
                      Colors.white.value,
                    ),
                  ),
                ),
              ),
            ),
            if (!isForEvent) ...{
              if (!isBonDeLivraison) ...{
                pw.Flexible(
                  flex: 1,
                  child: pw.Padding(
                    padding: const pw.EdgeInsets.all(8),
                    child: pw.Text(
                      'Total',
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromInt(
                          Colors.white.value,
                        ),
                      ),
                    ),
                  ),
                ),
              },
            },
          ],
        ),
      },

      // Utilisation de map pour générer les lignes du tableau
      ...items.map((item) {
        return pw.TableRow(
          decoration: const pw.BoxDecoration(
            border: pw.Border(
              bottom: pw.BorderSide(
                color: PdfColors.grey,
                width: 0.5,
              ),
            ),
          ),
          children: [
            // "Désignation" avec flex 2
            pw.Flexible(
              flex: 2,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(8),
                child: pw.Text(
                  item.designation,
                ),
              ),
            ),
            // Autres colonnes avec flex 1
            pw.Flexible(
              flex: 1,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(8),
                child: pw.Text(item.methode),
              ),
            ),
            if (!isForEvent) ...{
              if (!isBonDeLivraison) ...{
                pw.Flexible(
                  flex: 1,
                  child: pw.Padding(
                    padding: const pw.EdgeInsets.all(8),
                    child: pw.Text(item.prix.toString()),
                  ),
                ),
              },
            },

            pw.Flexible(
              flex: 1,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(8),
                child: pw.Text('${item.quantite}'),
              ),
            ),

            if (!isForEvent) ...{
              if (!isBonDeLivraison) ...{
                pw.Flexible(
                  flex: 1,
                  child: pw.Padding(
                    padding: const pw.EdgeInsets.all(8),
                    child: pw.Text(item.totale.toString()),
                  ),
                ),
              }
            },
          ],
        );
      }).toList(),
    ],
  );
}
