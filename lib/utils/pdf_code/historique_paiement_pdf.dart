import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:winnastock/utils/pdf_code/facture_pdf_footer.dart';

import '../../engine/entite/Physical/paiement_model.dart';
import '../my_style.dart';
import 'historique_row_pdf.dart';

void historiquePaiementPdf({
  required pw.Document pdf,
  required pw.Widget generated,
  required List<PaiementModel> paiements,
}) {
  // Diviser les paiements en blocs de 11
  const int paiementsParPage = 11;
  final int totalPages = (paiements.length / paiementsParPage).ceil();

  

  for (int i = 0; i < totalPages; i++) {
    // Déterminer la plage de paiements pour cette page
    final start = i * paiementsParPage;
    final end = (start + paiementsParPage) > paiements.length
        ? paiements.length
        : start + paiementsParPage;

    final paiementsPage = paiements.sublist(start, end);

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        build: (context) {
          return pw.Column(
            children: [
              pw.SizedBox(height: 10),
              if (i == 0) ...{
                pw.Text(
                  "Historique des paiements",
                  style: pw.TextStyle(
                    color: PdfColor.fromInt(MyStyle.night.value),
                    fontWeight: pw.FontWeight.bold,
                    fontSize: PdfPageFormat.a4.width * 0.025,
                  ),
                ),
              },

              pw.SizedBox(height: 10),

              // Lignes des paiements pour cette page
              for (var paiement in paiementsPage) ...{
                historiqueRowPdf(
                  paiement: paiement,
                ),
              },

              pw.Spacer(),

              facturePdfFooter(
                generated: generated,
              ),

              pw.SizedBox(height: 5),
            ],
          );
        },
      ),
    );
  }
}
