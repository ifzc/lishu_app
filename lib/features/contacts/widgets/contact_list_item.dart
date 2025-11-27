import 'package:flutter/material.dart';
import '../../../app/theme.dart';

class ContactListItem extends StatelessWidget {
  final String name;
  final String? nickname;
  final String avatarText;
  final Color avatarColor;
  final Color textColor;
  final String relation;
  final Color relationColor;
  final Color relationTextColor;
  final int dealCount;
  final int balance; // 正数=别人欠我，负数=我欠别人
  final VoidCallback? onTap;

  const ContactListItem({
    super.key,
    required this.name,
    this.nickname,
    required this.avatarText,
    required this.avatarColor,
    required this.textColor,
    required this.relation,
    required this.relationColor,
    required this.relationTextColor,
    required this.dealCount,
    required this.balance,
    this.onTap,
  });

  String get _balanceText {
    if (balance == 0) return '两清';
    if (balance > 0) return '欠 ¥$balance';
    return '欠 ¥${-balance}';
  }

  Color get _balanceColor {
    if (balance == 0) return AppColors.textTertiary;
    if (balance > 0) return AppColors.income;
    return AppColors.expense;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // 头像
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: avatarColor,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                avatarText,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
            ),
            const SizedBox(width: 12),
            // 名字和标签
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        name,
                        style: AppTextStyles.bodyMedium,
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: relationColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          relation,
                          style: TextStyle(
                            fontSize: 11,
                            color: relationTextColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '往来 $dealCount 次',
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ),
            // 余额和箭头
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _balanceText,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: _balanceColor,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  '›',
                  style: TextStyle(
                    fontSize: 18,
                    color: AppColors.textHint,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
