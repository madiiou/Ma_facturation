import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:winnastock/utils/my_style.dart';

pw.Widget facturePdfFooter({
  required pw.Widget generated,
}) {

  return pw.Container(
   
    height: PdfPageFormat.a4.height * 0.035,
    width: double.infinity,
    decoration: pw.BoxDecoration(
      color: PdfColor.fromInt(
        MyStyle.night.value,
      ),
    ),
    child: pw.Center(
      child: generated,
    ),
  );
}
