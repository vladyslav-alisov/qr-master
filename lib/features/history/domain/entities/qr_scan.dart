import 'package:objectbox/objectbox.dart';

enum QrScanOrigin { scanned, created }

@Entity()
class QrScan {
  QrScan({
    this.id = 0,
    required this.rawValue,
    required this.type,
    required this.scannedAt,
    this.title,
    this.notes,
    this.origin,
  });

  @Id()
  int id;

  @Property()
  String rawValue;

  @Property()
  String type; // We'll store ScanResultType name as string

  @Property(type: PropertyType.date)
  DateTime scannedAt;

  @Property()
  String? title;

  @Property()
  String? notes;

  @Property()
  String? origin;

  QrScanOrigin get originType {
    for (final value in QrScanOrigin.values) {
      if (value.name == origin) {
        return value;
      }
    }

    // Backward compatibility for records saved before the origin field existed.
    return notes == QrScanOrigin.created.name
        ? QrScanOrigin.created
        : QrScanOrigin.scanned;
  }

  bool get isCreated => originType == QrScanOrigin.created;
}
