import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../engine/entite/Physical/client.dart';
import '../my_style.dart';

pw.Widget clientInfoPdf(Client client) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    mainAxisAlignment: pw.MainAxisAlignment.start,
    children: [
      pw.Text(
        "Client: ",
        style: pw.TextStyle(
          color: PdfColor.fromInt(
            MyStyle.night.value,
          ),
          fontWeight: pw.FontWeight.bold,
          fontSize: PdfPageFormat.a4.width * 0.025,
        ),
      ),
      pw.Text(
        "${client.prenom} ${client.nom}",
        style: pw.TextStyle(
          color: PdfColor.fromInt(
            MyStyle.night.value,
          ),
          fontWeight: pw.FontWeight.bold,
          fontSize: PdfPageFormat.a4.width * 0.022,
        ),
      ),
      pw.SizedBox(height: 5),
      clientInfoTitle(
        title: client.telephone,
      ),
      clientInfoTitle(
        title: client.addresse,
      ),
    ],
  );
}

pw.Widget clientInfoTitle({required String title}) {
  return pw.Column(children: [
    pw.Text(
      title,
      style: pw.TextStyle(
        color: PdfColor.fromInt(
          MyStyle.night.value,
        ),
        fontWeight: pw.FontWeight.bold,
        fontSize: PdfPageFormat.a4.width * 0.02,
      ),
    ),
    pw.SizedBox(height: 2),
  ]);
}


