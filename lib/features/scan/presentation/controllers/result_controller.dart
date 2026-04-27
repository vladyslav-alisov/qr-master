import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/core/services/analytics_service.dart';
import 'package:qr_master/core/services/connectivity_service.dart';
import 'package:qr_master/core/services/contacts_service.dart';
import 'package:qr_master/core/services/share_service.dart';
import 'package:qr_master/features/history/application/history_mutation_service.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';
import 'package:url_launcher/url_launcher.dart';

class ResultState {
  const ResultState({
    this.isSaving = false,
    this.isDeleting = false,
    this.isConnecting = false,
    this.saveSuccess = false,
    this.showWifiDialog = false,
  });

  final bool isSaving;
  final bool isDeleting;
  final bool isConnecting;
  final bool saveSuccess;
  final bool showWifiDialog;

  ResultState copyWith({
    bool? isSaving,
    bool? isDeleting,
    bool? isConnecting,
    bool? saveSuccess,
    bool? showWifiDialog,
  }) {
    return ResultState(
      isSaving: isSaving ?? this.isSaving,
      isDeleting: isDeleting ?? this.isDeleting,
      isConnecting: isConnecting ?? this.isConnecting,
      saveSuccess: saveSuccess ?? this.saveSuccess,
      showWifiDialog: showWifiDialog ?? this.showWifiDialog,
    );
  }
}

class ResultController extends Notifier<ResultState> {
  @override
  ResultState build() => const ResultState();

  Future<void> openLink(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      AnalyticsService.logEvent(
        'scan_result_action',
        parameters: {'action': 'open_link'},
      );
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> copyToClipboard(String text) async {
    AnalyticsService.logEvent(
      'scan_result_action',
      parameters: {'action': 'copy'},
    );
    await ref.read(shareServiceProvider).copyToClipboard(text);
  }

  Future<void> shareResult(String text) async {
    AnalyticsService.logEvent(
      'scan_result_action',
      parameters: {'action': 'share'},
    );
    await ref.read(shareServiceProvider).shareText(text);
  }

  Future<void> saveToHistory(ScanResult result) async {
    state = state.copyWith(isSaving: true);
    try {
      final qrScan = QrScan(
        rawValue: result.rawValue,
        type: result.type.name,
        scannedAt: DateTime.now(),
        title: result.displayValue,
      );
      ref.read(historyMutationServiceProvider).saveScan(qrScan);
      AnalyticsService.logScanResultAction(action: 'save', type: result.type);
      state = state.copyWith(isSaving: false, saveSuccess: true);
    } catch (e) {
      debugPrint('Error saving to history: $e');
      state = state.copyWith(isSaving: false);
    }
  }

  Future<void> connectToWiFi(String ssid, String? password) async {
    state = state.copyWith(isConnecting: true);
    try {
      final success = await ref
          .read(connectivityServiceProvider)
          .connectToWifi(ssid, password);
      AnalyticsService.logEvent(
        'scan_result_action',
        parameters: {
          'action': 'connect_wifi',
          'success': success ? 'true' : 'false',
        },
      );
      if (!success) {
        state = state.copyWith(isConnecting: false, showWifiDialog: true);
      }
    } catch (e) {
      debugPrint('Error in connectToWiFi: $e');
    } finally {
      state = state.copyWith(isConnecting: false);
    }
  }

  void hideWifiDialog() {
    state = state.copyWith(showWifiDialog: false);
  }

  Future<void> addToContacts(ScanResult result) async {
    AnalyticsService.logScanResultAction(
      action: 'add_contact',
      type: result.type,
    );
    await ref.read(contactsServiceProvider).addContact(result);
  }
}

final resultControllerProvider =
    NotifierProvider.autoDispose<ResultController, ResultState>(
      ResultController.new,
    );
