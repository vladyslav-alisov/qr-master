import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/core/widgets/app_primary_button.dart';
import 'package:qr_master/core/widgets/app_tab_header.dart';
import 'package:qr_master/features/create_qr/presentation/controllers/create_qr_controller.dart';
import 'package:qr_master/features/create_qr/presentation/widgets/content_fields.dart';
import 'package:qr_master/features/create_qr/presentation/widgets/content_type_chip.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';
import 'package:qr_master/features/my_qr/presentation/controllers/my_qr_controller.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';
import 'package:qr_master/l10n/app_localizations.dart';

/// Parses the raw QR value back into editable fields based on the type.
class _ParsedQrFields {
  const _ParsedQrFields({
    required this.type,
    this.primary = '',
    this.secondary = '',
    this.tertiary = '',
  });

  final CreateQrType type;
  final String primary;
  final String secondary;
  final String tertiary;

  factory _ParsedQrFields.fromQrScan(QrScan item) {
    final type = _typeFromString(item.type);
    switch (type) {
      case CreateQrType.url:
        return _ParsedQrFields(type: type, primary: item.rawValue);
      case CreateQrType.text:
        return _ParsedQrFields(type: type, primary: item.rawValue);
      case CreateQrType.contact:
        return _parseContact(item.rawValue, type);
      case CreateQrType.wifi:
        return _parseWifi(item.rawValue, type);
    }
  }

  static CreateQrType _typeFromString(String type) {
    return switch (type) {
      'url' => CreateQrType.url,
      'wifi' => CreateQrType.wifi,
      'contact' => CreateQrType.contact,
      _ => CreateQrType.text,
    };
  }

  static _ParsedQrFields _parseContact(String raw, CreateQrType type) {
    String name = '';
    String phone = '';
    String email = '';

    // Parse MECARD format
    final nameMatch = RegExp(r'N:([^;]*)').firstMatch(raw);
    if (nameMatch != null) {
      name = nameMatch.group(1)?.replaceAll(r'\;', ';').replaceAll(r'\\', '\\') ?? '';
    }

    final telMatch = RegExp(r'TEL:([^;]*)').firstMatch(raw);
    if (telMatch != null) {
      phone = telMatch.group(1)?.replaceAll(r'\;', ';').replaceAll(r'\\', '\\') ?? '';
    }

    final emailMatch = RegExp(r'EMAIL:([^;]*)').firstMatch(raw);
    if (emailMatch != null) {
      email = emailMatch.group(1)?.replaceAll(r'\;', ';').replaceAll(r'\\', '\\') ?? '';
    }

    return _ParsedQrFields(type: type, primary: name, secondary: phone, tertiary: email);
  }

  static _ParsedQrFields _parseWifi(String raw, CreateQrType type) {
    String ssid = '';
    String password = '';

    final ssidMatch = RegExp(r'S:([^;]*)').firstMatch(raw);
    if (ssidMatch != null) {
      ssid = ssidMatch.group(1)?.replaceAll(r'\;', ';').replaceAll(r'\\', '\\') ?? '';
    }

    final passMatch = RegExp(r'P:([^;]*)').firstMatch(raw);
    if (passMatch != null) {
      password = passMatch.group(1)?.replaceAll(r'\;', ';').replaceAll(r'\\', '\\') ?? '';
    }

    return _ParsedQrFields(type: type, primary: ssid, secondary: password);
  }
}

class EditQrPage extends ConsumerStatefulWidget {
  const EditQrPage({required this.item, super.key});

  final QrScan item;

  @override
  ConsumerState<EditQrPage> createState() => _EditQrPageState();
}

class _EditQrPageState extends ConsumerState<EditQrPage> {
  late final TextEditingController _primaryController;
  late final TextEditingController _secondaryController;
  late final TextEditingController _tertiaryController;
  late CreateQrType _selectedType;
  bool _isUpdating = false;

  @override
  void initState() {
    super.initState();
    final parsed = _ParsedQrFields.fromQrScan(widget.item);
    _selectedType = parsed.type;
    _primaryController = TextEditingController(text: parsed.primary);
    _secondaryController = TextEditingController(text: parsed.secondary);
    _tertiaryController = TextEditingController(text: parsed.tertiary);
  }

  @override
  void dispose() {
    _primaryController.dispose();
    _secondaryController.dispose();
    _tertiaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        appBar: AppTabHeader(
          title: l10n.editQrCode,
          trailing: AppHeaderIconButton(
            icon: Icons.close_rounded,
            onTap: () => Navigator.of(context).pop(),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.contentType,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: ContentTypeChip(
                      label: l10n.urlLabel,
                      icon: Icons.link_rounded,
                      isActive: _selectedType == CreateQrType.url,
                      onTap: () => _selectType(CreateQrType.url),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ContentTypeChip(
                      label: l10n.textLabel,
                      icon: Icons.text_fields_rounded,
                      isActive: _selectedType == CreateQrType.text,
                      onTap: () => _selectType(CreateQrType.text),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ContentTypeChip(
                      label: l10n.contactLabel,
                      icon: Icons.person_rounded,
                      isActive: _selectedType == CreateQrType.contact,
                      onTap: () => _selectType(CreateQrType.contact),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              WideContentTypeChip(
                label: l10n.wifiLabel,
                icon: Icons.wifi_rounded,
                isActive: _selectedType == CreateQrType.wifi,
                onTap: () => _selectType(CreateQrType.wifi),
              ),
              const SizedBox(height: 28),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 1000),
                child: ContentFields(
                  key: ValueKey(_selectedType),
                  selectedType: _selectedType,
                  primaryController: _primaryController,
                  secondaryController: _secondaryController,
                  tertiaryController: _tertiaryController,
                  onSubmitted: _handleUpdate,
                ),
              ),
              const SizedBox(height: 28),
              AppPrimaryButton(
                label: _isUpdating ? l10n.updating : l10n.updateQrCode,
                isLoading: _isUpdating,
                onPressed: _isUpdating ? null : _handleUpdate,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _selectType(CreateQrType type) {
    if (_selectedType == type) return;
    setState(() {
      _selectedType = type;
    });
    _primaryController.clear();
    _secondaryController.clear();
    _tertiaryController.clear();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  Future<void> _handleUpdate() async {
    final l10n = AppLocalizations.of(context)!;

    final primary = _primaryController.text.trim();
    final secondary = _secondaryController.text.trim();
    final tertiary = _tertiaryController.text.trim();

    // Validate
    String? error;
    switch (_selectedType) {
      case CreateQrType.url:
        if (primary.isEmpty) error = l10n.errorEnterUrl;
        break;
      case CreateQrType.text:
        if (primary.isEmpty) error = l10n.errorEnterText;
        break;
      case CreateQrType.contact:
        if (primary.isEmpty && secondary.isEmpty && tertiary.isEmpty) {
          error = l10n.errorEnterContact;
        }
        break;
      case CreateQrType.wifi:
        if (primary.isEmpty) error = l10n.errorEnterWifi;
        break;
    }

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error, style: const TextStyle(fontWeight: FontWeight.w500)),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.all(24),
        ),
      );
      return;
    }

    FocusManager.instance.primaryFocus?.unfocus();

    setState(() => _isUpdating = true);

    // Build the new raw value
    final newRawValue = _buildRawValue(primary, secondary, tertiary);
    final newTitle = _buildTitle(primary);

    // Update the QrScan object
    final updatedItem = QrScan(
      id: widget.item.id,
      rawValue: newRawValue,
      type: _selectedType.resultType.name,
      scannedAt: widget.item.scannedAt,
      title: newTitle,
      origin: widget.item.origin,
    );

    // Small delay for visual feedback
    await Future<void>.delayed(const Duration(milliseconds: 300));

    ref.read(myQrControllerProvider.notifier).updateItem(updatedItem);

    setState(() => _isUpdating = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.qrUpdated, style: const TextStyle(fontWeight: FontWeight.w500)),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.all(24),
        ),
      );
      Navigator.of(context).pop(true);
    }
  }

  String _buildRawValue(String primary, String secondary, String tertiary) {
    switch (_selectedType) {
      case CreateQrType.url:
        return _normalizeUrl(primary);
      case CreateQrType.text:
        return primary;
      case CreateQrType.contact:
        return _buildMeCard(primary, secondary, tertiary);
      case CreateQrType.wifi:
        return _buildWifiPayload(primary, secondary);
    }
  }

  String _normalizeUrl(String input) {
    final uri = Uri.tryParse(input);
    if (uri != null && (uri.scheme == 'http' || uri.scheme == 'https')) {
      return input;
    }
    if (input.contains(RegExp(r'\s'))) return input;
    return 'https://$input';
  }

  String _buildMeCard(String name, String phone, String email) {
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
    return payload.toString();
  }

  String _buildWifiPayload(String ssid, String password) {
    return 'WIFI:T:WPA;S:${_escapeWifiValue(ssid)};P:${_escapeWifiValue(password)};;';
  }

  String _buildTitle(String primary) {
    return switch (_selectedType) {
      CreateQrType.url => '',
      CreateQrType.text => '',
      CreateQrType.contact => primary,
      CreateQrType.wifi => primary,
    };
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
