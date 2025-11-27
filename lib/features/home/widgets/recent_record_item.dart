import 'package:flutter/material.dart';
import '../../../app/theme.dart';

class RecentRecordItem extends StatelessWidget {
  final String name;
  final String avatarText;
  final Color avatarColor;
  final Color textColor;
  final String reason;
  final String timeAgo;
  final int amount;
  final bool isExpense;
  final VoidCallback? onTap;

  const RecentRecordItem({
    super.key,
    required this.name,
    required this.avatarText,
    required this.avatarColor,
    required this.textColor,
    required this.reason,
    required this.timeAgo,
    required this.amount,
    required this.isExpense,
    this.onTap,
  });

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
              blurRadius: 12,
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
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
            ),
            const SizedBox(width: 12),
            // 名字和事由
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppTextStyles.bodyMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$reason · $timeAgo',
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ),
            // 金额
            Text(
              '${isExpense ? '-' : '+'}¥$amount',
              style: AppTextStyles.amount.copyWith(
                color: isExpense ? AppColors.expense : AppColors.income,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
