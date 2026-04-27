import 'package:flutter/widgets.dart';
import 'package:qr_master/app/bootstrap_error_app.dart';
import 'package:qr_master/bootstrap/bootstrap.dart';

Future<void> main() async {
  try {
    await bootstrap();
  } catch (error) {
    runApp(QrMasterBootstrapErrorApp(error: error));
  }
}
