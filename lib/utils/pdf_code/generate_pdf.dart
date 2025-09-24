import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import 'package:winnastock/utils/pdf_code/facture_detail_pdf.dart';
import 'package:winnastock/utils/pdf_code/facture_info_row.dart';
//import 'package:winnastock/utils/pdf_code/historique_paiement_pdf.dart';
import 'package:winnastock/utils/pdf_code/historique_row_pdf.dart';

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
  required String deviseValue,
}) async {
  print("affichage du paiements dans genereatePdf *****************");
  print(paiements.length);
  // Vérifier si une page supplémentaire est nécessaire
  bool needsExtraPage = (items.length > 14) ||
      (items.length >= 9 && items.length <= 14 && paiements.isNotEmpty);

  final pdf = pw.Document();

  String basePath = "https://apistock.wiseandwinner.com/Images/Produits";

  final Uint8List? imageData =
      await loadImageFromUrl("$basePath/$entrepriseLogo");

  final Uint8List? customHeaderImageData =
      await loadImageFromUrl("$basePath/${entrepriseModel.header}");

  final Uint8List? customFooterImageData =
      await loadImageFromUrl("$basePath/${entrepriseModel.footer}");

  List<PaiementModel> currentPaiements = [];

  int paiementsPageCount = 0;
  int paiementSkip = 0;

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
      margin: const pw.EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
                        fontSize: PdfPageFormat.a4.width * 0.025,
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
                            fontSize: PdfPageFormat.a4.width * 0.025,
                          ),
                        ),
                        pw.Text(
                          contact,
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
                      fontSize: PdfPageFormat.a4.width * 0.025,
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
            if (!needsExtraPage) ...{
              if (!isBonDeLivraison) ...{
                factureInfoRow(
                  title: "Total de la facture",
                  value: "$totale $deviseValue",
                ),
                factureInfoRow(
                  title: "Reste à payer",
                  value: "$restePayer $deviseValue",
                ),
              },
              pw.SizedBox(height: 10),
              for (var paiement in paiements) ...{
                historiqueRowPdf(
                  paiement: paiement,
                ),
              },
              pw.SizedBox(height: 5),
              if (!isBonDeLivraison) ...{
                pw.Text(
                  "Merci de retrouver vos factures liées à votre numéro de téléphone sur",
                  style: pw.TextStyle(
                    color: PdfColor.fromInt(
                      // ignore: deprecated_member_use
                      MyStyle.night.value,
                    ),
                    fontWeight: pw.FontWeight.bold,
                    fontSize: PdfPageFormat.a4.width * 0.022,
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
                          fontSize: PdfPageFormat.a4.width * 0.022,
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
                        fontSize: PdfPageFormat.a4.width * 0.022,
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
                          fontSize: PdfPageFormat.a4.width * 0.022,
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

  // Déterminer la valeur de skip
  int skip;
  if (items.length > 14) {
    skip = 13;
  } else if (items.length == 7 && paiements.length == 2) {
    skip = 7;
  } else if (items.length == 8 && paiements.length == 1) {
    skip = 8;
  } else if (items.length >= 8 && items.length <= 14) {
    skip = 14;
  } else {
    skip = items.length; // Si inférieur à 8, on affiche tout
  }

// Ajouter des pages suivantes si le nombre d'items dépasse `skip`
  if (items.length > skip || needsExtraPage) {
    int pageCount = (items.length - skip) ~/ 20 +
        1; // Nombre de pages après la première pour les produits

    for (int i = 0; i < pageCount; i++) {
      List<ItemRow> currentItems = items.skip(skip + i * 20).take(20).toList();

      int paiementSkip;
      if (i == pageCount - 1 && currentItems.length <= 5) {
        paiementSkip = 6;
      } else if (i == pageCount - 1 &&
          currentItems.length >= 5 &&
          currentItems.length <= 10) {
        paiementSkip = 3;
      } else if (i == pageCount - 1 &&
          currentItems.length >= 10 &&
          currentItems.length >= 15) {
        paiementSkip = 2;
      } else if (i == pageCount - 1 &&
          currentItems.length >= 10 &&
          currentItems.length >= 17) {
        paiementSkip = 1;
      } else {
        paiementSkip = 0;
      }

      print("affichage du skip dans la premire boucle **************");
      print(paiementSkip);
      print("***********");

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          build: (context) {
            return pw.Column(
              children: [
                pw.SizedBox(height: 20),
                itemsPdfTable(
                  isForEvent: isForEvent,
                  items: currentItems,
                  isHeaderIncluded: false,
                ),
                pw.SizedBox(height: 10),
                if (i == pageCount - 1) ...{
                  pw.SizedBox(height: 10),
                  factureInfoRow(
                    title: "Totale de la facture",
                    value: "$totale $deviseValue",
                  ),
                  factureInfoRow(
                    title: "Reste à payer",
                    value: "$restePayer $deviseValue",
                  ),
                  pw.SizedBox(height: 10),
                  pw.Text(
                    "Merci de retrouver vos factures liées à votre numéro de téléphone sur",
                    style: pw.TextStyle(
                      color: PdfColor.fromInt(MyStyle.night.value),
                      fontWeight: pw.FontWeight.bold,
                      fontSize: PdfPageFormat.a4.width * 0.022,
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
                            color:
                                PdfColor.fromInt(MyStyle.cambridgeBlue.value),
                            fontWeight: pw.FontWeight.bold,
                            fontSize: PdfPageFormat.a4.width * 0.022,
                          ),
                        ),
                      ),
                      pw.SizedBox(height: 5),
                      pw.Text(
                        " ou ",
                        style: pw.TextStyle(
                          color: PdfColor.fromInt(MyStyle.night.value),
                          fontWeight: pw.FontWeight.bold,
                          fontSize: PdfPageFormat.a4.width * 0.022,
                        ),
                      ),
                      pw.UrlLink(
                        destination: downloadLink,
                        child: pw.Text(
                          "PlayStore",
                          style: pw.TextStyle(
                            color:
                                PdfColor.fromInt(MyStyle.cambridgeBlue.value),
                            fontWeight: pw.FontWeight.bold,
                            fontSize: PdfPageFormat.a4.width * 0.022,
                          ),
                        ),
                      ),
                    ],
                  ),
                  pw.SizedBox(height: 10),
                  for (int j = 0; j < paiementSkip; j++) ...{
                    historiqueRowPdf(
                      paiement: paiements[j],
                    ),
                  },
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

  if (paiements.length - paiementSkip > 0) {
    paiementsPageCount = (paiements.length - skip) ~/ 11 + 1;

    for (int i = 0; i < paiementsPageCount; i++) {
      currentPaiements =
          paiements.skip((paiementSkip + i) * 11).take(11).toList();
      print("********************** affichage de la taille");
      print(currentPaiements.length);
      print("********************** affichage du  skip");
      print(paiementSkip);
      print("************");

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          build: (context) {
            return pw.Column(
              children: [
                pw.SizedBox(height: 20),
                for (var paiement in currentPaiements)
                  historiqueRowPdf(paiement: paiement),
                pw.SizedBox(height: 20),
                //facturePdfFooter(generated: generated),
              ],
            );
          },
        ),
      );
    }
  }

  if (isBonDeLivraison && transporteur.nom.isNotEmpty) {
    informationLivreur(
      pdf: pdf,
      transporteur: transporteur,
    );
  }

  final bytes = await pdf.save();
  await saveAndLaunchFile(bytes, fileName);
}

double getTotalAmount(List<ItemRow> items) {
  return items.fold(0, (total, item) => total + item.prix);
}
