import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme.dart';
import 'widgets/summary_card.dart';
import 'widgets/reminder_card.dart';
import 'widgets/recent_record_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // 标题区域
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 16, 24, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '人情账本',
                      style: AppTextStyles.headline,
                    ),
                    SizedBox(height: 4),
                    Text(
                      '有来有往，心中有数',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
            ),

            // 人情汇总卡片
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 16, 20, 12),
                child: SummaryCard(
                  iOwe: 12600,
                  iOweCount: 8,
                  theyOwe: 8200,
                  theyOweCount: 5,
                ),
              ),
            ),

            // 提醒卡片
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                child: ReminderCard(
                  title: '刘洋下月结婚',
                  subtitle: '2022年你婚礼他随了 ¥500，建议还礼',
                  onTap: () {
                    // 跳转到人物详情
                  },
                ),
              ),
            ),

            // 最近往来标题
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '最近往来',
                      style: AppTextStyles.sectionTitle,
                    ),
                    GestureDetector(
                      onTap: () => context.go('/contacts'),
                      child: const Text(
                        '全部 ›',
                        style: AppTextStyles.caption,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 最近往来列表
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  RecentRecordItem(
                    name: '王磊',
                    avatarText: '王',
                    avatarColor: AppColors.tagRed,
                    textColor: AppColors.expense,
                    reason: '婚礼随礼',
                    timeAgo: '3天前',
                    amount: 600,
                    isExpense: true,
                    onTap: () => context.push('/person/1'),
                  ),
                  const SizedBox(height: 10),
                  RecentRecordItem(
                    name: '李婷（表姐）',
                    avatarText: '李',
                    avatarColor: AppColors.tagGreen,
                    textColor: AppColors.income,
                    reason: '满月红包',
                    timeAgo: '1周前',
                    amount: 800,
                    isExpense: false,
                    onTap: () => context.push('/person/2'),
                  ),
                  const SizedBox(height: 10),
                  RecentRecordItem(
                    name: '张伟（同事）',
                    avatarText: '张',
                    avatarColor: AppColors.tagOrange,
                    textColor: AppColors.warning,
                    reason: '乔迁送礼',
                    timeAgo: '2周前',
                    amount: 500,
                    isExpense: true,
                    onTap: () => context.push('/person/3'),
                  ),
                  const SizedBox(height: 100), // 底部留白
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
