import 'package:google_mlkit_barcode_scanning/google_mlkit_barcode_scanning.dart';
import 'package:camera/camera.dart';

class BarcodeService {
  static final _scanner = BarcodeScanner();

  /// Retourne l’ISBN brut ou null si échec.
  static Future<String?> scanISBN() async {
    final cameras = await availableCameras();
    final camera  = cameras.first;

    final controller = CameraController(
      camera,
      ResolutionPreset.medium,
      enableAudio: false,
    );
    await controller.initialize();

    final XFile file = await controller.takePicture();
    final image = InputImage.fromFilePath(file.path);

    final barcodes = await _scanner.processImage(image);
    await controller.dispose();

    for (final barcode in barcodes) {
      if (barcode.format == BarcodeFormat.ean13 ||
          barcode.format == BarcodeFormat.ean8) {
        return barcode.rawValue;
      }
    }
    return null;
  }
}