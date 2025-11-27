import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme.dart';

enum GiftFilter { all, family, friend, colleague }

class EventDetailScreen extends StatefulWidget {
  final int eventId;

  const EventDetailScreen({super.key, required this.eventId});

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  GiftFilter _filter = GiftFilter.all;

  // 模拟数据
  final _gifts = [
    const _GiftData(
      name: '大舅',
      avatarText: '舅',
      avatarColor: AppColors.tagRed,
      textColor: AppColors.expense,
      relation: '亲戚',
      amount: 5000,
    ),
    const _GiftData(
      name: '李婷（表姐）',
      avatarText: '李',
      avatarColor: AppColors.tagGreen,
      textColor: AppColors.income,
      relation: '亲戚',
      amount: 2000,
    ),
    const _GiftData(
      name: '王磊',
      avatarText: '王',
      avatarColor: AppColors.tagBlue,
      textColor: AppColors.info,
      relation: '发小',
      amount: 1000,
    ),
    const _GiftData(
      name: '张经理',
      avatarText: '张',
      avatarColor: AppColors.tagOrange,
      textColor: AppColors.warning,
      relation: '领导',
      amount: 800,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // 红色顶部区域
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primaryLight, AppColors.primaryDark],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 导航栏
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: () => context.pop(),
                            child: const Text(
                              '‹ 返回',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              // TODO: 编辑
                            },
                            child: Text(
                              '编辑',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // 事件信息
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
                      child: Text(
                        '💒 婚礼',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.fromLTRB(24, 8, 24, 0),
                      child: Text(
                        '我和老婆的婚礼',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                      child: Text(
                        '2022年10月1日 · 收礼 68 笔',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 汇总卡片（悬浮）
          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -30),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      '共收礼金',
                      style: AppTextStyles.caption.copyWith(fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '¥86,800',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w700,
                        color: AppColors.expense,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 筛选标签
          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -15),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChip(
                        label: '全部',
                        isSelected: _filter == GiftFilter.all,
                        onTap: () => setState(() => _filter = GiftFilter.all),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: '亲戚',
                        isSelected: _filter == GiftFilter.family,
                        onTap: () =>
                            setState(() => _filter = GiftFilter.family),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: '朋友',
                        isSelected: _filter == GiftFilter.friend,
                        onTap: () =>
                            setState(() => _filter = GiftFilter.friend),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: '同事',
                        isSelected: _filter == GiftFilter.colleague,
                        onTap: () =>
                            setState(() => _filter = GiftFilter.colleague),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: '金额 ↓',
                        isSelected: false,
                        onTap: () {
                          // TODO: 排序
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 收礼明细标题
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
              child: Text(
                '收礼明细',
                style: AppTextStyles.sectionTitle.copyWith(fontSize: 17),
              ),
            ),
          ),

          // 收礼列表
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final gift = _gifts[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _GiftItem(gift: gift),
                  );
                },
                childCount: _gifts.length,
              ),
            ),
          ),

          // 更多提示
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: Text(
                  '上滑查看更多 · 共68笔',
                  style: AppTextStyles.caption,
                ),
              ),
            ),
          ),

          // 底部留白
          const SliverToBoxAdapter(
            child: SizedBox(height: 40),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
            color: isSelected ? Colors.white : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _GiftItem extends StatelessWidget {
  final _GiftData gift;

  const _GiftItem({required this.gift});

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
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          // 头像
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: gift.avatarColor,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              gift.avatarText,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: gift.textColor,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // 名字和关系
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  gift.name,
                  style: AppTextStyles.bodyMedium,
                ),
                const SizedBox(height: 2),
                Text(
                  gift.relation,
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
          // 金额
          Text(
            '¥${gift.amount}',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.expense,
            ),
          ),
        ],
      ),
    );
  }
}

class _GiftData {
  final String name;
  final String avatarText;
  final Color avatarColor;
  final Color textColor;
  final String relation;
  final int amount;

  const _GiftData({
    required this.name,
    required this.avatarText,
    required this.avatarColor,
    required this.textColor,
    required this.relation,
    required this.amount,
  });
}
