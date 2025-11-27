/// 日期工具类
class AppDateUtils {
  /// 格式化日期为中文格式
  static String formatChinese(DateTime date) {
    return '${date.year}年${date.month}月${date.day}日';
  }

  /// 格式化日期（不含年份）
  static String formatShort(DateTime date) {
    return '${date.month}月${date.day}日';
  }

  /// 获取相对时间描述
  static String getRelativeTime(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inDays == 0) {
      if (diff.inHours == 0) {
        if (diff.inMinutes == 0) {
          return '刚刚';
        }
        return '${diff.inMinutes}分钟前';
      }
      return '${diff.inHours}小时前';
    } else if (diff.inDays == 1) {
      return '昨天';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}天前';
    } else if (diff.inDays < 30) {
      return '${diff.inDays ~/ 7}周前';
    } else if (diff.inDays < 365) {
      return '${diff.inDays ~/ 30}个月前';
    }
    return '${diff.inDays ~/ 365}年前';
  }

  /// 判断是否是同一年
  static bool isSameYear(DateTime a, DateTime b) {
    return a.year == b.year;
  }

  /// 判断是否是今年
  static bool isThisYear(DateTime date) {
    return date.year == DateTime.now().year;
  }
}
