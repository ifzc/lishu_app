import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme.dart';

class PersonDetailScreen extends StatelessWidget {
  final int contactId;

  const PersonDetailScreen({super.key, required this.contactId});

  @override
  Widget build(BuildContext context) {
    // 模拟数据
    final records = [
      const _RecordData(
        title: '孩子满月红包',
        date: '12月15日',
        year: '2024',
        amount: 800,
        isIncome: true,
      ),
      const _RecordData(
        title: '过年红包',
        date: '2月10日',
        year: '2024',
        amount: 600,
        isIncome: false,
      ),
      const _RecordData(
        title: '我的婚礼',
        date: '10月1日',
        year: '2022',
        amount: 2000,
        isIncome: true,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: TextButton(
          onPressed: () => context.pop(),
          child: const Text(
            '‹ 返回',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 16,
            ),
          ),
        ),
        leadingWidth: 80,
        actions: [
          TextButton(
            onPressed: () {
              // TODO: 编辑
            },
            child: const Text(
              '编辑',
              style: TextStyle(
                color: AppColors.textTertiary,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 头像卡片
            _buildProfileCard(),
            const SizedBox(height: 16),
            // 余额卡片
            _buildBalanceCard(),
            const SizedBox(height: 24),
            // 往来记录标题
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '往来记录',
                  style: AppTextStyles.sectionTitle,
                ),
              ),
            ),
            const SizedBox(height: 12),
            // 往来记录列表
            _buildRecordList(records),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // 头像
          Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF81C784), Color(0xFF4CAF50)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              '李',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 16),
          // 名字
          const Text(
            '李婷',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          // 标签
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.tagGreen,
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Text(
              '表姐 · 往来6次',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.income,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 20),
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
      child: Row(
        children: [
          // 她给我
          Expanded(
            child: Column(
              children: [
                const Text(
                  '她给我',
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 8),
                Text(
                  '¥2,800',
                  style: AppTextStyles.amountMedium.copyWith(
                    color: AppColors.income,
                  ),
                ),
              ],
            ),
          ),
          Container(width: 1, height: 50, color: AppColors.divider),
          // 我给她
          Expanded(
            child: Column(
              children: [
                const Text(
                  '我给她',
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 8),
                Text(
                  '¥1,600',
                  style: AppTextStyles.amountMedium.copyWith(
                    color: AppColors.expense,
                  ),
                ),
              ],
            ),
          ),
          Container(width: 1, height: 50, color: AppColors.divider),
          // 我还欠她
          Expanded(
            child: Column(
              children: [
                const Text(
                  '我还欠她',
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 8),
                Text(
                  '¥1,200',
                  style: AppTextStyles.amountMedium.copyWith(
                    color: AppColors.expense,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecordList(List<_RecordData> records) {
    String? currentYear;
    final widgets = <Widget>[];

    for (final record in records) {
      if (record.year != currentYear) {
        currentYear = record.year;
        widgets.add(
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
            child: Text(
              '$currentYear年',
              style: AppTextStyles.caption,
            ),
          ),
        );
      }
      widgets.add(
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
          child: _RecordItem(record: record),
        ),
      );
    }

    return Column(children: widgets);
  }
}

class _RecordItem extends StatelessWidget {
  final _RecordData record;

  const _RecordItem({required this.record});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // 指示点
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: record.isIncome ? AppColors.income : AppColors.expense,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 16),
          // 标题和日期
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record.title,
                  style: AppTextStyles.bodyMedium.copyWith(fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  record.date,
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
          // 金额
          Text(
            '${record.isIncome ? '+' : '-'}¥${record.amount}',
            style: AppTextStyles.amount.copyWith(
              fontSize: 17,
              color: record.isIncome ? AppColors.income : AppColors.expense,
            ),
          ),
        ],
      ),
    );
  }
}

class _RecordData {
  final String title;
  final String date;
  final String year;
  final int amount;
  final bool isIncome;

  const _RecordData({
    required this.title,
    required this.date,
    required this.year,
    required this.amount,
    required this.isIncome,
  });
}
