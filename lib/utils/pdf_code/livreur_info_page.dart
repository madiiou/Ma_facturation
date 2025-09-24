import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../engine/entite/Physical/transporteur_model.dart';
import '../my_style.dart';

void informationLivreur({
  required pw.Document pdf,
  required TransporteurModel transporteur,
}) {
  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      build: (context) {
        return pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.center,
          crossAxisAlignment: pw.CrossAxisAlignment.center,
          children: [
            pw.Align(
              alignment: pw.Alignment.center,
              child: pw.Container(
                  // height: PdfPageFormat.a4.height * 0.6,
                  width: PdfPageFormat.a4.width * 0.9,
                  decoration: pw.BoxDecoration(
                    borderRadius: pw.BorderRadius.circular(10),
                    color: PdfColor.fromInt(
                      MyStyle.antiflashWhite.value,
                    ),
                  ),
                  child: pw.Padding(
                    padding: const pw.EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 10,
                    ),
                    child: pw.Column(
                      mainAxisSize: pw.MainAxisSize.min,
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        livreurInfoRow(
                          title: "Nom du livreur",
                          value: transporteur.nom,
                        ),
                        livreurInfoRow(
                          title: "Prénom du livreur",
                          value: transporteur.prenom,
                        ),
                        livreurInfoRow(
                          title: "Adresse du livreur",
                          value: transporteur.adresse,
                        ),
                        livreurInfoRow(
                          title:
                              "Contact du livreur",
                          value: transporteur.contact,
                        ),
                        livreurInfoRow(
                          title: "Date de livraison",
                          value: transporteur.dateCreation,
                        ),
                      ],
                    ),
                  )),
            ),
          ],
        );
      },
    ),
  );
}

pw.Widget livreurInfoRow({
  required String title,
  required String value,
}) {
  return pw.Column(
    children: [
      pw.Text(
        "$title : $value",
        maxLines: 3,
        style: pw.TextStyle(
          color: PdfColor.fromInt(
            MyStyle.night.value,
          ),
          fontWeight: pw.FontWeight.bold,
          fontSize: PdfPageFormat.a4.width * 0.027,
        ),
      ),
      pw.SizedBox(height: 10),
    ],
  );
}
