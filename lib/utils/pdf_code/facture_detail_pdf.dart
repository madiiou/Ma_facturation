import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:ui' as ui;

// Utilise la fonction pour générer un widget PDF contenant un texte en dégradé
Future<pw.Widget> factureDetailPdf({required String title}) async {
  // Génère l'image de texte en dégradé
  final gradientTextImage = await createGradientTextImage(title);
  final gradientTextBytes = await convertImageToUint8List(gradientTextImage);

  // Crée un widget PDF avec l'image de texte en dégradé
  return pw.Container(
    height: PdfPageFormat.a4.height * 0.045,
    child: pw.Center(
      child: pw.Image(
        pw.MemoryImage(gradientTextBytes),
        width: PdfPageFormat.a4.width * 0.8,
      ),
    ),
  );
}

// Fonction pour générer un widget PDF contenant un texte en dégradé
Future<pw.Widget> factureGeneratedByWiseAndWInner(
    {required String title}) async {
  // Génère l'image du texte en dégradé
  final gradientTextImage = await createGradientTextImage(title);
  final gradientTextBytes = await convertImageToUint8List(gradientTextImage);

  // Crée un widget PDF avec l'image du texte en dégradé
  return pw.Container(
    child: pw.Center(
      child: pw.Image(
        pw.MemoryImage(gradientTextBytes),
        width: PdfPageFormat.a4.width *
            0.8, // Ajuste l'image pour qu'elle tienne dans le conteneur
      ),
    ),
  );
}

// Génère une image avec un texte en dégradé
Future<ui.Image> createGradientTextImage(String title) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);

  final textStyle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    foreground: Paint()
      ..shader = const LinearGradient(
        colors: [
          Colors.purple,
          Colors.cyan,
        ],
        begin: Alignment.bottomLeft,
        end: Alignment.topRight,
      ).createShader(
        const Rect.fromLTWH(0, 0, 380, 60), // Définir les dimensions du dégradé
      ),
  );

  final textPainter = TextPainter(
    text: TextSpan(text: title, style: textStyle),
    textDirection: TextDirection.ltr,
  );
  textPainter.layout();

  // Calculer la position pour centrer le texte
  final offset = Offset(
    (380 - textPainter.width) / 2, // Centrer horizontalement
    (60 - textPainter.height) / 2, // Centrer verticalement
  );

  // Peindre le texte sur le canvas
  textPainter.paint(canvas, offset);

  final picture = recorder.endRecording();
  return await picture.toImage(380, 60); // Créer l'image avec la taille ajustée
}

// Convertit l'image en Uint8List pour l'afficher dans le PDF
Future<Uint8List> convertImageToUint8List(ui.Image image) async {
  final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
  return byteData!.buffer.asUint8List();
}
