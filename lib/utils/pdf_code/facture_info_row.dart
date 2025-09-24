import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../my_style.dart';

pw.Widget factureInfoRow({required String title, required String value}) {

  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    mainAxisAlignment: pw.MainAxisAlignment.start,
    children: [
      pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Flexible(
            flex: 2,
            child: pw.SizedBox(),
          ),
          pw.Flexible(
            flex: 3,
            child: pw.Column(
              children: [
                pw.Row(
                  children: [
                    pw.Text(
                      title,
                      style: pw.TextStyle(
                        color: PdfColor.fromInt(
                          MyStyle.night.value,
                        ),
                        fontWeight: pw.FontWeight.bold,
                        fontSize: PdfPageFormat.a4.width * 0.025,
                      ),
                    ),
                    pw.SizedBox(width: 10),
                    pw.Text(
                      value,
                      style: pw.TextStyle(
                        color: PdfColor.fromInt(
                          MyStyle.night.value,
                        ),
                        fontWeight: pw.FontWeight.bold,
                        fontSize: PdfPageFormat.a4.width * 0.024,
                      ),
                    ),
                  ],
                ),
                pw.Divider(
                  color: PdfColor.fromInt(
                    MyStyle.night.value,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      pw.SizedBox(
        height: 5,
      )
    ],
  );
}
