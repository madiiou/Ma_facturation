import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../engine/entite/Physical/paiement_model.dart';
import '../my_style.dart';

pw.Widget historiqueRowPdf({
  required PaiementModel paiement,
}) {
  return pw.Column(
    //mainAxisAlignment: pw.MainAxisAlignment.start,
    children: [
      pw.Container(
        padding: const pw.EdgeInsets.only(left: 4),
        decoration: pw.BoxDecoration(
          color: PdfColor.fromInt(Colors.white.value),
          borderRadius: pw.BorderRadius.circular(15),
          //border: pw.Border.all(),
        ),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          mainAxisSize: pw.MainAxisSize.max,
          children: [
            pw.Text(
              "Montant : ${paiement.montantPayer}",
              style: pw.TextStyle(
                color: PdfColor.fromInt(
                  MyStyle.night.value,
                ),
                fontWeight: pw.FontWeight.bold,
                fontSize: PdfPageFormat.a4.width * 0.025,
              ),
            ),
            pw.Text(
              "Payé le :  ${paiement.date}",
              style: pw.TextStyle(
                color: PdfColor.fromInt(
                  MyStyle.night.value,
                ),
                fontWeight: pw.FontWeight.bold,
                fontSize: PdfPageFormat.a4.width * 0.025,
              ),
            ),
          ],
        ),
      ),
      pw.SizedBox(
        height: 10,
      ),
      pw.Divider(
        color: PdfColor.fromInt(MyStyle.night.value),
      ),
      pw.SizedBox(
        height: 10,
      ),
    ],
  );
}
