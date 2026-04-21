import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

abstract class ScanService {
  MobileScannerController get controller;

  Future<void> start();

  Future<void> stop();

  Future<void> toggleFlash();

  Future<void> switchCamera();

  Future<BarcodeCapture?> analyzeImageFromGallery();

  void dispose();
}

class MobileScannerScanService implements ScanService {
  MobileScannerScanService()
    : controller = MobileScannerController(
        detectionSpeed: DetectionSpeed.noDuplicates,
        autoStart: false,
      );

  @override
  final MobileScannerController controller;

  final ImagePicker _picker = ImagePicker();
  bool _isStarted = false;
  Future<void>? _startFuture;
  Future<void>? _stopFuture;

  @override
  Future<BarcodeCapture?> analyzeImageFromGallery() async {
    final image = await _picker.pickImage(source: ImageSource.gallery);

    if (image == null) {
      return null;
    }

    return controller.analyzeImage(image.path);
  }

  @override
  void dispose() {
    controller.dispose();
  }

  @override
  Future<void> start() async {
    if (_isStarted) return;
    if (_startFuture != null) return _startFuture;
    if (_stopFuture != null) await _stopFuture; 
    
    // Check again after awaiting stop
    if (_isStarted) return;

    _startFuture = controller.start();
    try {
      await _startFuture;
      _isStarted = true;
    } catch (error) {
      debugPrint('Failed to start scanner: $error');
    } finally {
      _startFuture = null;
    }
  }

  @override
  Future<void> stop() async {
    if (!_isStarted && _startFuture == null) return;
    if (_stopFuture != null) return _stopFuture;
    if (_startFuture != null) await _startFuture;

    // Check again after awaiting start
    if (!_isStarted) return;

    _stopFuture = controller.stop();
    try {
      await _stopFuture;
    } catch (error) {
      debugPrint('Failed to stop scanner: $error');
    } finally {
      _isStarted = false;
      _stopFuture = null;
    }
  }

  @override
  Future<void> switchCamera() async {
    try {
      await controller.switchCamera();
    } catch (error) {
      debugPrint('Failed to switch camera: $error');
    }
  }

  @override
  Future<void> toggleFlash() async {
    try {
      await controller.toggleTorch();
    } catch (error) {
      debugPrint('Failed to toggle flash: $error');
    }
  }
}

final scanServiceProvider = Provider.autoDispose<ScanService>((ref) {
  final service = MobileScannerScanService();
  ref.onDispose(service.dispose);
  return service;
});
