/// 联系人关系类型
enum RelationType {
  family,   // 亲戚
  friend,   // 朋友
  colleague,// 同事
  other,    // 其他
}

extension RelationTypeExtension on RelationType {
  String get label {
    switch (this) {
      case RelationType.family:
        return '亲戚';
      case RelationType.friend:
        return '朋友';
      case RelationType.colleague:
        return '同事';
      case RelationType.other:
        return '其他';
    }
  }
}

class Contact {
  int id;
  String name;
  String? nickname; // 备注名，如"表姐"
  RelationType relation;
  String? phone;
  String? note;
  DateTime createdAt;
  DateTime updatedAt;

  Contact({
    required this.id,
    required this.name,
    this.nickname,
    this.relation = RelationType.other,
    this.phone,
    this.note,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  /// 获取显示名称（带备注）
  String get displayName {
    if (nickname != null && nickname!.isNotEmpty) {
      return '$name（$nickname）';
    }
    return name;
  }

  /// 获取头像显示的首字
  String get avatarText {
    if (nickname != null && nickname!.isNotEmpty) {
      return nickname![0];
    }
    return name.isNotEmpty ? name[0] : '?';
  }
}
