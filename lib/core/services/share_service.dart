import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

abstract class ShareService {
  Future<void> shareText(String text);
  Future<void> copyToClipboard(String text);
  Future<void> shareQrImage({required String data, required String fileName});
}

class AppShareService implements ShareService {
  @override
  Future<void> shareText(String text) async {
    await SharePlus.instance.share(ShareParams(text: text));
  }

  @override
  Future<void> copyToClipboard(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
  }

  @override
  Future<void> shareQrImage({
    required String data,
    required String fileName,
  }) async {
    final painter = QrPainter(
      data: data,
      version: QrVersions.auto,
      gapless: true,
      eyeStyle: const QrEyeStyle(
        eyeShape: QrEyeShape.square,
        color: ui.Color(0xFF000000),
      ),
      dataModuleStyle: const QrDataModuleStyle(
        dataModuleShape: QrDataModuleShape.square,
        color: ui.Color(0xFF000000),
      ),
    );
    final imageData = await painter.toImageData(
      1024,
      format: ui.ImageByteFormat.png,
    );

    if (imageData == null) {
      return;
    }

    final directory = await getTemporaryDirectory();
    final safeFileName = fileName.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
    final file = File('${directory.path}/$safeFileName');
    await file.writeAsBytes(imageData.buffer.asUint8List(), flush: true);

    await SharePlus.instance.share(ShareParams(files: [XFile(file.path)]));
  }
}

final shareServiceProvider = Provider<ShareService>((ref) {
  return AppShareService();
});
