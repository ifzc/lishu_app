/// 事件类型
enum EventType {
  wedding,    // 婚礼
  babyMonth,  // 满月
  newYear,    // 过年
  birthday,   // 生日
  housewarming, // 乔迁
  funeral,    // 丧事
  loan,       // 借钱
  other,      // 其他
}

extension EventTypeExtension on EventType {
  String get label {
    switch (this) {
      case EventType.wedding:
        return '婚礼';
      case EventType.babyMonth:
        return '满月';
      case EventType.newYear:
        return '过年';
      case EventType.birthday:
        return '生日';
      case EventType.housewarming:
        return '乔迁';
      case EventType.funeral:
        return '丧事';
      case EventType.loan:
        return '借钱';
      case EventType.other:
        return '其他';
    }
  }

  String get emoji {
    switch (this) {
      case EventType.wedding:
        return '💒';
      case EventType.babyMonth:
        return '👶';
      case EventType.newYear:
        return '🧧';
      case EventType.birthday:
        return '🎂';
      case EventType.housewarming:
        return '🏠';
      case EventType.funeral:
        return '🕯️';
      case EventType.loan:
        return '💰';
      case EventType.other:
        return '📝';
    }
  }
}

class Event {
  int id;
  String title;
  EventType type;
  DateTime date;
  String? note;
  bool isOwn; // 是否是自己的事件（收礼）
  DateTime createdAt;
  DateTime updatedAt;

  Event({
    required this.id,
    required this.title,
    this.type = EventType.other,
    required this.date,
    this.note,
    this.isOwn = false,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();
}
