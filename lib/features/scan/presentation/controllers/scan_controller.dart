import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_master/core/services/analytics_service.dart';
import 'package:qr_master/features/scan/data/services/scan_service.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';

class ScanState {
  const ScanState({
    this.isFlashOn = false,
    this.isFacingFront = false,
    this.isAnalyzing = false,
    this.isScannerActive = false,
    this.isPresentingResult = false,
    this.lastResult,
  });

  final bool isFlashOn;
  final bool isFacingFront;
  final bool isAnalyzing;
  final bool isScannerActive;
  final bool isPresentingResult;
  final ScanResult? lastResult;

  ScanState copyWith({
    bool? isFlashOn,
    bool? isFacingFront,
    bool? isAnalyzing,
    bool? isScannerActive,
    bool? isPresentingResult,
    ScanResult? lastResult,
  }) {
    return ScanState(
      isFlashOn: isFlashOn ?? this.isFlashOn,
      isFacingFront: isFacingFront ?? this.isFacingFront,
      isAnalyzing: isAnalyzing ?? this.isAnalyzing,
      isScannerActive: isScannerActive ?? this.isScannerActive,
      isPresentingResult: isPresentingResult ?? this.isPresentingResult,
      lastResult: lastResult ?? this.lastResult,
    );
  }
}

class ScanController extends Notifier<ScanState> {
  late final ScanService _scanService;

  @override
  ScanState build() {
    _scanService = ref.watch(scanServiceProvider);
    return const ScanState();
  }

  MobileScannerController get scannerController => _scanService.controller;

  Future<ScanResult?> handleDetection(BarcodeCapture capture) async {
    if (state.isAnalyzing || state.isPresentingResult) {
      return null;
    }

    if (capture.barcodes.isEmpty) {
      return null;
    }

    await _scanService.stop();

    final result = ScanResult.fromBarcode(capture.barcodes.first);

    state = state.copyWith(
      isScannerActive: false,
      isPresentingResult: true,
      lastResult: result,
      isFlashOn: false,
    );

    AnalyticsService.logQrScanned(type: result.type, source: 'camera');
    return result;
  }

  Future<void> onResultFlowFinished({
    required bool shouldResumeScanning,
  }) async {
    state = state.copyWith(isPresentingResult: false);

    if (shouldResumeScanning) {
      await _scanService.start();
      state = state.copyWith(isScannerActive: true, isFlashOn: false);
      return;
    }

    await _scanService.stop();
    state = state.copyWith(isScannerActive: false, isFlashOn: false);
  }

  Future<ScanResult?> scanFromGallery() async {
    state = state.copyWith(isAnalyzing: true);

    await _scanService.stop();

    try {
      final capture = await _scanService.analyzeImageFromGallery();

      if (capture != null && capture.barcodes.isNotEmpty) {
        final result = ScanResult.fromBarcode(capture.barcodes.first);
        state = state.copyWith(
          isAnalyzing: false,
          isScannerActive: false,
          isPresentingResult: true,
          lastResult: result,
          isFlashOn: false,
        );
        AnalyticsService.logQrScanned(type: result.type, source: 'gallery');
        return result;
      }
    } catch (error) {
      debugPrint('Error scanning from gallery: $error');
    }

    state = state.copyWith(isAnalyzing: false, isFlashOn: false);
    return null;
  }

  Future<void> setScannerVisibility(bool shouldBeActive) async {
    if (state.isAnalyzing || state.isPresentingResult) {
      return;
    }

    if (shouldBeActive == state.isScannerActive) {
      return;
    }

    if (shouldBeActive) {
      await _scanService.start();
    } else {
      await _scanService.stop();
    }

    state = state.copyWith(isScannerActive: shouldBeActive, isFlashOn: false);
  }

  Future<void> switchCamera() async {
    await _scanService.switchCamera();
    state = state.copyWith(isFacingFront: !state.isFacingFront);
  }

  Future<void> toggleFlash() async {
    await _scanService.toggleFlash();
    state = state.copyWith(isFlashOn: !state.isFlashOn);
  }
}

final scanControllerProvider =
    NotifierProvider.autoDispose<ScanController, ScanState>(ScanController.new);
