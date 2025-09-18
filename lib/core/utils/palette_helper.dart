/*import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';

/// Extrait la couleur dominante d’une image.
class PaletteHelper {
  /// Retourne la couleur principale d’un ImageProvider.
  static Future<Color> dominantColor(ImageProvider image) async {
    final palette = await PaletteGenerator.fromImageProvider(image);
    return palette.dominantColor?.color ?? Colors.blue;
  }
}*/

import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';

class PaletteHelper {
  static Future<Color> dominantColor(ImageProvider image) async =>
      (await PaletteGenerator.fromImageProvider(image))
          .dominantColor
          ?.color ??
          Colors.blue;
}
