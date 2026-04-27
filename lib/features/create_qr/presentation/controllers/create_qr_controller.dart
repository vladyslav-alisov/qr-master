import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/core/services/analytics_service.dart';
import 'package:qr_master/core/services/share_service.dart';
import 'package:qr_master/features/history/application/history_mutation_service.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';

enum CreateQrType { url, text, contact, wifi }

extension CreateQrTypeX on CreateQrType {
  ScanResultType get resultType {
    return switch (this) {
      CreateQrType.url => ScanResultType.url,
      CreateQrType.text => ScanResultType.text,
      CreateQrType.contact => ScanResultType.contact,
      CreateQrType.wifi => ScanResultType.wifi,
    };
  }
}

class CreateQrState {
  const CreateQrState({
    this.selectedType = CreateQrType.url,
    this.generatedValue,
    this.generatedTitle,
    this.generatedType,
    this.isGenerating = false,
    this.isSaving = false,
    this.isSaved = false,
  });

  final CreateQrType selectedType;
  final String? generatedValue;
  final String? generatedTitle;
  final CreateQrType? generatedType;
  final bool isGenerating;
  final bool isSaving;
  final bool isSaved;

  bool get hasGeneratedQr => generatedValue != null;

  CreateQrState copyWith({
    CreateQrType? selectedType,
    String? generatedValue,
    String? generatedTitle,
    CreateQrType? generatedType,
    bool clearGeneratedValue = false,
    bool? isGenerating,
    bool? isSaving,
    bool? isSaved,
  }) {
    return CreateQrState(
      selectedType: selectedType ?? this.selectedType,
      generatedValue: clearGeneratedValue
          ? null
          : generatedValue ?? this.generatedValue,
      generatedTitle: clearGeneratedValue
          ? null
          : generatedTitle ?? this.generatedTitle,
      generatedType: clearGeneratedValue
          ? null
          : generatedType ?? this.generatedType,
      isGenerating: isGenerating ?? this.isGenerating,
      isSaving: isSaving ?? this.isSaving,
      isSaved: isSaved ?? this.isSaved,
    );
  }
}

class CreateQrController extends Notifier<CreateQrState> {
  @override
  CreateQrState build() => const CreateQrState();

  void selectType(CreateQrType type) {
    AnalyticsService.logCreateQrTypeSelected(type);
    state = state.copyWith(
      selectedType: type,
      clearGeneratedValue: true,
      isGenerating: false,
      isSaving: false,
      isSaved: false,
    );
  }

  Future<void> generateQr({
    required String primary,
    String secondary = '',
    String tertiary = '',
  }) async {
    final generated = _createPayload(
      type: state.selectedType,
      primary: primary,
      secondary: secondary,
      tertiary: tertiary,
    );

    if (generated == null || state.isGenerating) {
      return;
    }

    state = state.copyWith(isGenerating: true, isSaved: false);
    await Future<void>.delayed(const Duration(milliseconds: 420));

    state = CreateQrState(
      selectedType: state.selectedType,
      generatedValue: generated.payload,
      generatedTitle: generated.title,
      generatedType: state.selectedType,
    );
    AnalyticsService.logQrGenerated(state.selectedType);
  }

  void reset() {
    state = CreateQrState(selectedType: state.selectedType);
  }

  Future<void> saveGeneratedQr({String? fallbackTitle}) async {
    final value = state.generatedValue;
    final generatedType = state.generatedType ?? state.selectedType;

    if (value == null || state.isSaved || state.isSaving) {
      return;
    }

    state = state.copyWith(isSaving: true);

    ref
        .read(historyMutationServiceProvider)
        .saveScan(
          QrScan(
            rawValue: value,
            type: generatedType.resultType.name,
            scannedAt: DateTime.now(),
            title: state.generatedTitle ?? fallbackTitle,
            origin: QrScanOrigin.created.name,
          ),
        );

    state = state.copyWith(isSaving: false, isSaved: true);
    AnalyticsService.logCreatedQrSaved(generatedType);
  }

  Future<void> shareGeneratedQr() async {
    final value = state.generatedValue;

    if (value == null) {
      return;
    }

    await ref.read(shareServiceProvider).shareText(value);
    AnalyticsService.logCreatedQrShared(
      state.generatedType ?? state.selectedType,
    );
  }

  String? _normalizeUrlInput(String input) {
    final trimmed = input.trim();

    if (trimmed.isEmpty) {
      return null;
    }

    final uri = Uri.tryParse(trimmed);

    if (uri != null && (uri.scheme == 'http' || uri.scheme == 'https')) {
      return trimmed;
    }

    if (trimmed.contains(RegExp(r'\s'))) {
      return null;
    }

    return 'https://$trimmed';
  }

  _GeneratedQr? _createPayload({
    required CreateQrType type,
    required String primary,
    required String secondary,
    required String tertiary,
  }) {
    final trimmedPrimary = primary.trim();
    final trimmedSecondary = secondary.trim();
    final trimmedTertiary = tertiary.trim();

    return switch (type) {
      CreateQrType.url => _buildUrlQr(trimmedPrimary),
      CreateQrType.text => _buildTextQr(trimmedPrimary),
      CreateQrType.contact => _buildContactQr(
        name: trimmedPrimary,
        phone: trimmedSecondary,
        email: trimmedTertiary,
      ),
      CreateQrType.wifi => _buildWifiQr(
        ssid: trimmedPrimary,
        password: trimmedSecondary,
        encryption: trimmedTertiary,
      ),
    };
  }

  _GeneratedQr? _buildUrlQr(String value) {
    final normalizedValue = _normalizeUrlInput(value);

    if (normalizedValue == null) {
      return null;
    }

    return _GeneratedQr(
      payload: normalizedValue,
      title: '', // Fallback handled in save
    );
  }

  _GeneratedQr? _buildTextQr(String value) {
    if (value.isEmpty) {
      return null;
    }

    return _GeneratedQr(payload: value, title: ''); // Fallback handled in save
  }

  _GeneratedQr? _buildContactQr({
    required String name,
    required String phone,
    required String email,
  }) {
    if (name.isEmpty && phone.isEmpty && email.isEmpty) {
      return null;
    }

    final payload = StringBuffer('MECARD:');

    if (name.isNotEmpty) {
      payload.write('N:${_escapeMeCardValue(name)};');
    }

    if (phone.isNotEmpty) {
      payload.write('TEL:${_escapeMeCardValue(phone)};');
    }

    if (email.isNotEmpty) {
      payload.write('EMAIL:${_escapeMeCardValue(email)};');
    }

    return _GeneratedQr(
      payload: payload.toString(),
      title:
          name, // If name is empty, empty string returned, fallback handled in save
    );
  }

  _GeneratedQr? _buildWifiQr({
    required String ssid,
    required String password,
    required String encryption,
  }) {
    if (ssid.isEmpty) {
      return null;
    }

    final safeEncryption = encryption.isEmpty ? 'WPA' : encryption;

    return _GeneratedQr(
      payload:
          'WIFI:T:$safeEncryption;S:${_escapeWifiValue(ssid)};P:${_escapeWifiValue(password)};;',
      title: ssid,
    );
  }

  String _escapeMeCardValue(String value) {
    return value.replaceAll('\\', r'\\').replaceAll(';', r'\;');
  }

  String _escapeWifiValue(String value) {
    return value
        .replaceAll('\\', r'\\')
        .replaceAll(';', r'\;')
        .replaceAll(',', r'\,')
        .replaceAll(':', r'\:');
  }
}

final createQrControllerProvider =
    NotifierProvider<CreateQrController, CreateQrState>(CreateQrController.new);

class _GeneratedQr {
  const _GeneratedQr({required this.payload, required this.title});

  final String payload;
  final String title;
}
