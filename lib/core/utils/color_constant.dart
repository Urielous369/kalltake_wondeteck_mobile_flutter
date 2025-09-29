import 'dart:ui';
import 'package:flutter/material.dart';

class ColorConstant {
  static Color black9007f = fromHex('#7f000000');

  static Color gray500 = fromHex('#919191');

  static Color blueGray100 = fromHex('#cccccc');

  static Color indigo30019 = fromHex('#19282C7D');

  static Color blueGray10001 = fromHex('#d9d9d9');

  static Color lightBlueA200 = fromHex('#36c4fa');

  static Color indigoA200 = fromHex('#6c63ff');

  static Color orange600 = fromHex('#fa8c00');

  static Color red400 = fromHex('#df4747');

  static Color indigo3007f = fromHex('#7f786ce7');

  static Color indigo3004c = fromHex('#4c786ce7');

  static Color amberA400 = fromHex('#ffc600');

  static Color gray100 = fromHex('#f2f0fd');

  static Color indigo300 = fromHex('#282C7D');

  static Color black90033 = fromHex('#33000000');

  static Color black90011 = fromHex('#11000000');

  static Color teal500 = fromHex('#109f81');

  static Color black900 = fromHex('#000000');

  static Color bluegray400 = fromHex('#888888');

  static Color whiteA70019 = fromHex('#19ffffff');

  static Color whiteA700 = fromHex('#ffffff');

  static Color deepOrange100 = fromHex('#ffc9a4');

  static Color deepRed = fromHex('#9B0606');

  static Color red = fromHex('#FF0000');

  static Color green = fromHex('#4BB543');

  static Color bluegrayE9E9E9 = fromHex('#E9E9E9');

  static Color bluegray800 = fromHex('#343f56');

  static Color bluegray80042 = fromHex('#42343f56');

  static Color gray400 = fromHex('#c8c8c8');

  static Color blueGray10002 = fromHex('#cecece');

  static Color black9003f = fromHex('#3f000000');

  static Color gray300 = fromHex('#dedede');

  static Color gray30001 = fromHex('#e0e0e0');

  static Color teal50019 = fromHex('#19109f81');

  static Color teal50026 = fromHex('#26109f81');

  static Color deepOrange1007f = fromHex('#7fffc9a4');

  static Color clairOrange = fromHex('#50FFC9A4');

  static Color deepOrange = fromHex('#70FFC9A4');
  
  static Color yellow = fromHex('#FFC700');

  static Color fromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}
