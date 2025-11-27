/// 人情债计算器
class DebtCalculator {
  /// 计算与某人的人情余额
  /// 返回值: 正数=别人欠我，负数=我欠别人，0=两清
  static int calculateBalance({
    required int totalReceived, // 收到的总金额（分）
    required int totalGiven,    // 送出的总金额（分）
  }) {
    return totalReceived - totalGiven;
  }

  /// 获取余额描述
  static String getBalanceDescription(int balance) {
    if (balance > 0) {
      return '欠我 ¥${(balance / 100).toStringAsFixed(balance % 100 == 0 ? 0 : 2)}';
    } else if (balance < 0) {
      return '我欠 ¥${(-balance / 100).toStringAsFixed(-balance % 100 == 0 ? 0 : 2)}';
    }
    return '两清';
  }

  /// 格式化金额显示
  static String formatAmount(int cents) {
    final yuan = cents / 100;
    if (yuan >= 10000) {
      final wan = yuan / 10000;
      return '¥${wan.toStringAsFixed(wan == wan.truncateToDouble() ? 0 : 1)}万';
    }
    if (yuan == yuan.truncateToDouble()) {
      return '¥${yuan.toInt()}';
    }
    return '¥${yuan.toStringAsFixed(2)}';
  }

  /// 格式化带符号的金额
  static String formatSignedAmount(int cents, {bool isIncome = true}) {
    final prefix = isIncome ? '+' : '-';
    return '$prefix${formatAmount(cents.abs())}';
  }
}
