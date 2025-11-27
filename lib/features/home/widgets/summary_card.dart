import 'package:flutter/material.dart';
import '../../../app/theme.dart';

class SummaryCard extends StatelessWidget {
  final int iOwe;
  final int iOweCount;
  final int theyOwe;
  final int theyOweCount;

  const SummaryCard({
    super.key,
    required this.iOwe,
    required this.iOweCount,
    required this.theyOwe,
    required this.theyOweCount,
  });

  String _formatAmount(int amount) {
    if (amount >= 10000) {
      final wan = amount / 10000;
      return '¥${wan.toStringAsFixed(wan.truncateToDouble() == wan ? 0 : 1)}万';
    }
    return '¥${amount.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    )}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Row(
        children: [
          // 我欠别人
          Expanded(
            child: _SummaryItem(
              label: '我欠别人',
              amount: _formatAmount(iOwe),
              count: iOweCount,
              amountColor: AppColors.expense,
              tagColor: AppColors.tagRed,
            ),
          ),
          // 分隔线
          Container(
            width: 1,
            height: 80,
            color: AppColors.divider,
          ),
          // 别人欠我
          Expanded(
            child: _SummaryItem(
              label: '别人欠我',
              amount: _formatAmount(theyOwe),
              count: theyOweCount,
              amountColor: AppColors.income,
              tagColor: AppColors.tagGreen,
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final String amount;
  final int count;
  final Color amountColor;
  final Color tagColor;

  const _SummaryItem({
    required this.label,
    required this.amount,
    required this.count,
    required this.amountColor,
    required this.tagColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.caption.copyWith(fontSize: 13),
          ),
          const SizedBox(height: 8),
          Text(
            amount,
            style: AppTextStyles.amountLarge.copyWith(color: amountColor),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: tagColor,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Text(
              '$count 人',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: amountColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
