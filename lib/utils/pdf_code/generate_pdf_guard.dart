import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import 'package:winnastock/utils/pdf_code/facture_detail_pdf.dart';
import 'package:winnastock/utils/pdf_code/facture_info_row.dart';
import 'package:winnastock/utils/pdf_code/historique_paiement_pdf.dart';

import '../../../engine/entite/Physical/client.dart';
import '../../../engine/entite/Physical/item_row.dart';
import '../../engine/entite/Physical/entreprise_header_footer_model.dart';
import '../../engine/entite/Physical/paiement_model.dart';
import '../../engine/entite/Physical/transporteur_model.dart';
import '../my_style.dart';
import 'client_info_pdf.dart';
import 'facture_pdf_footer.dart';
import 'items_pdf_table.dart';
import 'livreur_info_page.dart';

Future<void> saveAndLaunchFile(List<int> bytes, String fileName) async {
  String? path;
  if (Platform.isAndroid) {
    final directory = await getExternalStorageDirectory();
    if (directory != null) {
      path = directory.path;
    }
  } else if (Platform.isIOS) {
    final directory = await getApplicationDocumentsDirectory();
    path = directory.path;
  }

  final file = File('$path/$fileName');
  await file.writeAsBytes(bytes, flush: true);
}

Future<Uint8List?> loadImageFromUrl(String url) async {
  final response = await http.get(Uri.parse(url));
  if (response.statusCode == 200) {
    return response.bodyBytes;
  } else {
    return null;
    //throw Exception('Failed to load image');
  }
}

Future<Uint8List> loadImageFromAsset(String assetPath) async {
  final ByteData data = await rootBundle.load(assetPath);
  return data.buffer.asUint8List();
}

Future<void> generateInvoiceSecond({
  required String numeroFacture,
  required Client client,
  required List<ItemRow> items,
  required String restePayer,
  required String entrepriseNom,
  required String entrepriseLogo,
  required String contact,
  required String adresse,
  required String date,
  required double totale,
  bool isForEvent = false,
  bool isBonDeLivraison = false,
  required List<PaiementModel> paiements,
  required String fileName,
  required EntrepriseHeaderFooterModel entrepriseModel,
  required TransporteurModel transporteur,
}) async {
  final pdf = pw.Document();
  String basePath = "https://apistock.wiseandwinner.com/Images/Produits";

  final Uint8List? imageData =
      await loadImageFromUrl("$basePath/$entrepriseLogo");

  final Uint8List? customHeaderImageData =
      await loadImageFromUrl("$basePath/${entrepriseModel.header}");

  final Uint8List? customFooterImageData =
      await loadImageFromUrl("$basePath/${entrepriseModel.footer}");

  pw.Widget logoWidget;
  if (imageData != null) {
    final image = pw.MemoryImage(imageData);
    logoWidget = pw.Container(
      height: PdfPageFormat.a4.height * 0.07,
      width: PdfPageFormat.a4.width * 0.1,
      decoration: pw.BoxDecoration(
        image: pw.DecorationImage(
          image: image,
          fit: pw.BoxFit.contain,
        ),
      ),
    );
  } else {
    logoWidget = pw.SizedBox();
  }

  pw.Widget customHeaderWidget;
  if (customHeaderImageData != null) {
    final secondImage = pw.MemoryImage(customHeaderImageData);
    customHeaderWidget = pw.Container(
      height: PdfPageFormat.a4.height * 0.07,
      width: double.infinity,
      decoration: pw.BoxDecoration(
        image: pw.DecorationImage(
          image: secondImage,
          fit: pw.BoxFit.cover,
        ),
      ),
    );
  } else {
    customHeaderWidget = pw.SizedBox();
  }

  pw.Widget customFooterWidget;
  if (customFooterImageData != null) {
    final footerImage = pw.MemoryImage(customFooterImageData);
    customFooterWidget = pw.Container(
      height: PdfPageFormat.a4.height * 0.04,
      width: double.infinity,
      decoration: pw.BoxDecoration(
        image: pw.DecorationImage(
          image: footerImage,
          fit: pw.BoxFit.cover,
        ),
      ),
    );
  } else {
    customFooterWidget = pw.SizedBox();
  }

  final factureNumeroText = await factureDetailPdf(
    title: numeroFacture,
  );
  final factureDateText = await factureDetailPdf(
    title: date,
  );

  final generated =
      await factureGeneratedByWiseAndWInner(title: "Générée par WiseAndWinner");

  String downloadLink =
      'https://play.google.com/store/apps/details?id=com.winnastock';

  String downloadLinkIos =
      'https://apps.apple.com/fr/app/winnastock/id6476978202';

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      build: (context) {
        return pw.Column(
          children: [
            if (entrepriseModel.header != "Image" &&
                entrepriseModel.isActivate == 1) ...{
              customHeaderWidget,
            } else ...{
              pw.SizedBox(height: 10),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(horizontal: 10),
                child: pw.Row(
                  children: [
                    logoWidget,
                    pw.SizedBox(width: 10),
                    pw.Text(
                      entrepriseNom,
                      style: pw.TextStyle(
                        color: PdfColor.fromInt(
                          MyStyle.night.value,
                        ),
                        fontWeight: pw.FontWeight.bold,
                        fontSize: PdfPageFormat.a4.width * 0.03,
                      ),
                    ),
                    pw.Spacer(),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          adresse,
                          style: pw.TextStyle(
                            color: PdfColor.fromInt(
                              MyStyle.night.value,
                            ),
                            fontWeight: pw.FontWeight.bold,
                            fontSize: PdfPageFormat.a4.width * 0.03,
                          ),
                        ),
                        pw.Text(
                          contact,
                          style: pw.TextStyle(
                            color: PdfColor.fromInt(
                              MyStyle.night.value,
                            ),
                            fontWeight: pw.FontWeight.bold,
                            fontSize: PdfPageFormat.a4.width * 0.03,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            },
            pw.Divider(
              color: PdfColor.fromInt(
                MyStyle.night.value,
              ),
            ),
            pw.SizedBox(height: 10),
            pw.Padding(
              padding: const pw.EdgeInsets.only(
                left: 5,
              ),
              child: pw.Row(
                children: [
                  pw.Text(
                    "Facture N°",
                    style: pw.TextStyle(
                      color: PdfColor.fromInt(
                        MyStyle.night.value,
                      ),
                      fontWeight: pw.FontWeight.bold,
                      fontSize: PdfPageFormat.a4.width * 0.03,
                    ),
                  ),
                  factureNumeroText,
                  pw.Spacer(),
                  factureDateText,
                ],
              ),
            ),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                clientInfoPdf(client),
              ],
            ),
            pw.SizedBox(height: 20),
            itemsPdfTable(
                isForEvent: isForEvent,
                items: items.take(14).toList(),
                isBonDeLivraison: isBonDeLivraison),
            pw.SizedBox(height: 20),
            if (items.length <= 14) ...{
              if (!isBonDeLivraison) ...{
                factureInfoRow(
                  title: "Total de la facture",
                  value: totale.toString(),
                ),
                factureInfoRow(
                  title: "Reste à payer",
                  value: restePayer,
                ),
              },
              pw.SizedBox(height: 10),
              if (!isBonDeLivraison) ...{
                pw.Text(
                  "Merci de retrouver vos factures liées à votre numéro de téléphone sur",
                  style: pw.TextStyle(
                    color: PdfColor.fromInt(
                      // ignore: deprecated_member_use
                      MyStyle.night.value,
                    ),
                    fontWeight: pw.FontWeight.bold,
                    fontSize: PdfPageFormat.a4.width * 0.026,
                  ),
                ),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  children: [
                    pw.UrlLink(
                      destination: downloadLinkIos,
                      child: pw.Text(
                        "AppStore",
                        style: pw.TextStyle(
                          color: PdfColor.fromInt(
                            MyStyle.cambridgeBlue.value,
                          ),
                          fontWeight: pw.FontWeight.bold,
                          fontSize: PdfPageFormat.a4.width * 0.026,
                        ),
                      ),
                    ),
                    pw.SizedBox(height: 5),
                    pw.Text(
                      " ou ",
                      style: pw.TextStyle(
                        color: PdfColor.fromInt(
                          MyStyle.night.value,
                        ),
                        fontWeight: pw.FontWeight.bold,
                        fontSize: PdfPageFormat.a4.width * 0.026,
                      ),
                    ),
                    pw.UrlLink(
                      destination: downloadLink,
                      child: pw.Text(
                        "PlayStore",
                        style: pw.TextStyle(
                          color: PdfColor.fromInt(
                            MyStyle.cambridgeBlue.value,
                          ),
                          fontWeight: pw.FontWeight.bold,
                          fontSize: PdfPageFormat.a4.width * 0.026,
                        ),
                      ),
                    ),
                  ],
                ),
              },
            },
            pw.Spacer(),
            if (entrepriseModel.footer != "Image" &&
                entrepriseModel.isActivate == 1) ...{
              customFooterWidget,
            },
            pw.SizedBox(height: 5),
            facturePdfFooter(
              generated: generated,
            ),
            pw.SizedBox(height: 2),
          ],
        );
      },
    ),
  );

  // Ajouter des pages suivantes si le nombre d'items dépasse 14
  if (items.length > 14) {
    int pageCount = (items.length - 14) ~/ 20 +
        1; // Calcul du nombre de pages nécessaires après la première

    // Boucle pour ajouter les pages suivantes
    for (int i = 0; i < pageCount; i++) {
      List<ItemRow> currentItems = items.skip(14 + i * 20).take(20).toList();

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 0),
          build: (context) {
            return pw.Column(
              children: [
                /* pw.Container(
                  height: PdfPageFormat.a4.height * 0.008,
                  width: double.infinity,
                  decoration: pw.BoxDecoration(
                    gradient: pw.LinearGradient(
                      colors: [
                        PdfColor.fromInt(
                          Colors.purple.value,
                        ),
                        PdfColor.fromInt(
                          Colors.cyan.value,
                        ),
                      ],
                    ),
                  ),
                ),*/
                pw.SizedBox(height: 20),
                itemsPdfTable(
                  isForEvent: isForEvent,
                  items: currentItems,
                  isHeaderIncluded: false,
                ), // Ne pas inclure l'en-tête
                pw.SizedBox(height: 20),
                // Afficher le total et le reste à payer uniquement sur la dernière page
                if (i == pageCount - 1) ...{
                  factureInfoRow(
                    title: "Totale de la facture",
                    value: totale.toString(),
                  ),
                  factureInfoRow(
                    title: "Reste à payer",
                    value: restePayer,
                  ),
                  pw.SizedBox(height: 10),
                  pw.Text(
                    "Merci de retrouver vos factures liées à votre numéro de téléphone sur",
                    style: pw.TextStyle(
                      color: PdfColor.fromInt(
                        MyStyle.night.value,
                      ),
                      fontWeight: pw.FontWeight.bold,
                      fontSize: PdfPageFormat.a4.width * 0.026,
                    ),
                  ),
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.center,
                    children: [
                      pw.UrlLink(
                        destination: downloadLinkIos,
                        child: pw.Text(
                          "AppStore",
                          style: pw.TextStyle(
                            color: PdfColor.fromInt(
                              MyStyle.cambridgeBlue.value,
                            ),
                            fontWeight: pw.FontWeight.bold,
                            fontSize: PdfPageFormat.a4.width * 0.026,
                          ),
                        ),
                      ),
                      pw.SizedBox(height: 5),
                      pw.Text(
                        " ou ",
                        style: pw.TextStyle(
                          color: PdfColor.fromInt(
                            MyStyle.night.value,
                          ),
                          fontWeight: pw.FontWeight.bold,
                          fontSize: PdfPageFormat.a4.width * 0.026,
                        ),
                      ),
                      pw.UrlLink(
                        destination: downloadLink,
                        child: pw.Text(
                          "PlayStore",
                          style: pw.TextStyle(
                            color: PdfColor.fromInt(
                              MyStyle.cambridgeBlue.value,
                            ),
                            fontWeight: pw.FontWeight.bold,
                            fontSize: PdfPageFormat.a4.width * 0.026,
                          ),
                        ),
                      ),
                    ],
                  ),
                },
                pw.Spacer(),
                facturePdfFooter(
                  generated: generated,
                ),
              ],
            );
          },
        ),
      );
    }
  }

  if (paiements.isNotEmpty && !isBonDeLivraison) {
    historiquePaiementPdf(
      pdf: pdf,
      generated: generated,
      paiements: paiements,
    );
  }

  if (isBonDeLivraison && transporteur.nom.isNotEmpty) {
    informationLivreur(
      pdf: pdf,
      transporteur: transporteur,
    );
  }

  final bytes = await pdf.save();
  await saveAndLaunchFile(bytes, fileName
      //'facture.pdf',
      );
}

double getTotalAmount(List<ItemRow> items) {
  return items.fold(0, (total, item) => total + item.prix);
}
