import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'dart:ui' as ui;
import 'package:zpickup_mobile/core/app_export.dart';

class CircleMarkerPainter extends CustomPainter {
  final String text;
  final bool isAccepted;
  ui.Image? markerImage;
  final UserSessionServiceInjected userSessionService;

  CircleMarkerPainter({
    required this.text,
    required this.isAccepted,
    required this.userSessionService,
  });

  Future<ui.Image> loadImage() async {
    String imagePath;
    if (userSessionService.user['user_type'] == 'customer') {
      imagePath = ImageConstant.imgBikers1;
    } else if (userSessionService.user['user_type'] == 'zem') {
      imagePath = ImageConstant.imgProfil3;
    } else {
      // Image par défaut si nécessaire
      imagePath = ImageConstant.imgBikers1;
    }

    final ByteData data = await rootBundle.load(imagePath);
    final Uint8List bytes = data.buffer.asUint8List();
    final ui.Codec codec = await ui.instantiateImageCodec(bytes);
    final ui.FrameInfo fi = await codec.getNextFrame();
    return fi.image;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isAccepted ? Colors.green : ColorConstant.indigo300
      ..style = PaintingStyle.fill;

    // Dessiner le cercle
    canvas.drawCircle(size.center(Offset.zero), size.width / 2, paint);
  }

  Future<void> paintAsync(Canvas canvas, Size size) async {
    final paint = Paint()
      ..color = isAccepted ? Colors.green : ColorConstant.indigo300
      ..style = PaintingStyle.fill;

    // Dessiner le cercle
    canvas.drawCircle(size.center(Offset.zero), size.width / 2, paint);

    // Charger et dessiner l'image
    if (markerImage == null) {
      markerImage = await loadImage();
    }

    if (markerImage != null) {
      final imageSize = Size(getHorizontalSize(25), getVerticalSize(25));
      final Rect imageRect = Rect.fromCenter(
        center: size.center(Offset(0, -size.height / 6)),
        width: 50,
        height: 50,
      );

      // Créer un filtre de couleur blanche
      final colorFilter = ColorFilter.mode(Colors.white, BlendMode.srcIn);
      final imagePaint = Paint()
        ..colorFilter = colorFilter;

      canvas.drawImageRect(
          markerImage!,
          Rect.fromLTWH(0, 0, markerImage!.width.toDouble(), markerImage!.height.toDouble()),
          imageRect,
          imagePaint
      );
    }

    // Dessiner le texte
    final textStyle = TextStyle(
      color: Colors.white,
      fontSize: 18,
      fontWeight: FontWeight.bold,
    );
    final textSpan = TextSpan(text: text, style: textStyle);
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );
    textPainter.layout(minWidth: 0, maxWidth: size.width);
    textPainter.paint(
      canvas,
      size.center(Offset(0, size.height / 6)) - Offset(textPainter.width / 2, textPainter.height / 2),
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}


