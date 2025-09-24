import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:winnastock/engine/entite/Physical/paiement_model.dart';

import '../../../../../engine/entite/Physical/client.dart';
import '../../../../../engine/entite/Physical/entreprise_header_footer_model.dart';
import '../../../../../engine/entite/Physical/facture.dart';
import '../../../../../engine/entite/Physical/item_row.dart';
import '../../../../../engine/entite/Physical/transporteur_model.dart';
import '../../../../../utils/app_message.dart';
import '../../../../../utils/my_style.dart';
import '../../../../../utils/pdf_code/generate_pdf.dart';

// ignore: must_be_immutable
class Handlepdfwidget extends StatelessWidget {
  final Facture facture;
  final Client client;
  final List<ItemRow> items;
  final List<PaiementModel> paiements;
  final String deviseValue;
  bool isBonDeLivraison;
  final TransporteurModel transporteur; // Plus nullable
  String voirText;
  String partagerText;
  final EntrepriseHeaderFooterModel entrepriseHeaderFooterModel;
  final String fileName;

  Handlepdfwidget({
    super.key,
    required this.client,
    required this.facture,
    required this.items,
    required this.paiements,
    required this.fileName,
    this.isBonDeLivraison = false,
    this.voirText = "Voir",
    this.partagerText = "Partager",
    required this.transporteur,
    required this.entrepriseHeaderFooterModel,
    required this.deviseValue,
  });

  @override
  Widget build(BuildContext context) {
    Future<void> share() async {
      String? path;

      if (defaultTargetPlatform == TargetPlatform.android) {
        final directory = await getExternalStorageDirectory();
        if (directory != null) {
          path = directory.path;
        }
      } else if (defaultTargetPlatform == TargetPlatform.iOS) {
        final directory = await getApplicationDocumentsDirectory();
        path = directory.path;
      }

      String pdfPath = '$path/$fileName';
      final file = File(pdfPath);
      if (await file.exists()) {
        try {
          final xfile = XFile(pdfPath);
          await Share.shareXFiles([xfile]);
        } catch (e) {
          showScaffoldMessage(
            context,
            "Erreur lors du partage",
            const Icon(Icons.close, color: Colors.white),
            Colors.redAccent,
          );
        }
      } else {
        showScaffoldMessage(
          context,
          "Le fichier n'existe pas",
          const Icon(Icons.close, color: Colors.white),
          Colors.redAccent,
        );
      }
    }

    print("affichage du paiements dans handlepdf *****************");
    print(paiements.length);

    return Column(
      children: [
        !facture.isCanceled && !facture.isDeleted
            ? Row(
                children: [
                  Container(
                    height: 35,
                    decoration: BoxDecoration(
                        color: MyStyle.cambridgeBlue,
                        borderRadius: BorderRadius.circular(20)),
                    child: Align(
                      alignment: Alignment.center,
                      child: InkWell(
                        onTap: () async {
                          await generateInvoiceSecond(
                              numeroFacture: facture.numero.toString(),
                              client: client,
                              items: items,
                              restePayer: facture.reste_payer.toString(),
                              entrepriseNom: facture.nom_entreprise,
                              contact: facture.entreprise_contact,
                              adresse: facture.entreprise_addresse,
                              date: facture.date_creation,
                              entrepriseLogo: facture.entreprise_logo,
                              totale: facture.total,
                              paiements: paiements,
                              fileName: fileName,
                              entrepriseModel: entrepriseHeaderFooterModel,
                              isBonDeLivraison: isBonDeLivraison,
                              transporteur: transporteur,
                              deviseValue: deviseValue);

                          String? path;
                          if (Platform.isAndroid) {
                            final directory =
                                await getExternalStorageDirectory();
                            if (directory != null) {
                              path = directory.path;
                            }
                          } else if (Platform.isIOS) {
                            final directory =
                                await getApplicationDocumentsDirectory();
                            path = directory.path;
                          }

                          OpenFile.open('$path/$fileName');
                        },
                        child: Row(
                          children: [
                            const SizedBox(width: 12),
                            const Icon(Icons.remove_red_eye,
                                color: Colors.white),
                            const SizedBox(width: 3),
                            Text("$voirText  ",
                                style: const TextStyle(color: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Container(
                    height: 35,
                    decoration: BoxDecoration(
                        color: MyStyle.night,
                        borderRadius: BorderRadius.circular(20)),
                    child: Align(
                      alignment: Alignment.center,
                      child: InkWell(
                        onTap: () async {
                          await generateInvoiceSecond(
                            numeroFacture: facture.numero.toString(),
                            client: client,
                            items: items,
                            restePayer: facture.reste_payer.toString(),
                            entrepriseNom: facture.nom_entreprise,
                            contact: facture.entreprise_contact,
                            adresse: facture.entreprise_addresse,
                            date: facture.date_creation,
                            entrepriseLogo: facture.entreprise_logo,
                            totale: facture.total,
                            paiements: paiements,
                            fileName: fileName,
                            entrepriseModel: entrepriseHeaderFooterModel,
                            isBonDeLivraison: isBonDeLivraison,
                            transporteur: transporteur,
                            deviseValue: deviseValue,
                          );

                          share();
                        },
                        child: Row(
                          children: [
                            const SizedBox(width: 12),
                            const Icon(Icons.share, color: Colors.white),
                            const SizedBox(width: 3),
                            Text("$partagerText  ",
                                style: const TextStyle(color: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : const SizedBox.shrink(),
      ],
    );
  }
}
