/// 记录类型：收到 或 送出
enum RecordType {
  received, // 收到（别人给我）
  given,    // 送出（我给别人）
}

extension RecordTypeExtension on RecordType {
  String get label {
    switch (this) {
      case RecordType.received:
        return '收到';
      case RecordType.given:
        return '送出';
    }
  }
}

class GiftRecord {
  int id;
  int amountCents; // 金额（单位：分）
  RecordType type;
  int contactId;
  int? eventId;
  String reason; // 事由描述
  DateTime date;
  String? note;
  DateTime createdAt;
  DateTime updatedAt;

  GiftRecord({
    required this.id,
    required this.amountCents,
    this.type = RecordType.received,
    required this.contactId,
    this.eventId,
    required this.reason,
    required this.date,
    this.note,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  /// 获取金额（元）
  double get amount => amountCents / 100;

  /// 设置金额（元）
  set amount(double value) => amountCents = (value * 100).round();

  /// 获取格式化金额字符串
  String get amountText {
    final yuan = amountCents / 100;
    if (yuan == yuan.roundToDouble()) {
      return '¥${yuan.toInt()}';
    }
    return '¥${yuan.toStringAsFixed(2)}';
  }

  /// 获取带符号的金额字符串
  String get signedAmountText {
    final prefix = type == RecordType.received ? '+' : '-';
    return '$prefix$amountText';
  }
}
