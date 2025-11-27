import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme.dart';
import '../../models/event.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 模拟数据
    final events = [
      _EventData(
        id: 1,
        title: '我和老婆的婚礼',
        type: EventType.wedding,
        date: DateTime(2022, 10, 1),
        totalAmount: 86800,
        count: 68,
        isOwn: true,
      ),
      _EventData(
        id: 2,
        title: '宝宝满月酒',
        type: EventType.babyMonth,
        date: DateTime(2024, 12, 15),
        totalAmount: 32000,
        count: 28,
        isOwn: true,
      ),
      _EventData(
        id: 3,
        title: '王磊婚礼',
        type: EventType.wedding,
        date: DateTime(2024, 11, 20),
        totalAmount: 600,
        count: 1,
        isOwn: false,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // 标题
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('事件', style: AppTextStyles.headline),
                    Text(
                      '共 ${events.length} 个',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
            ),

            // 事件列表
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final event = events[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _EventCard(
                        event: event,
                        onTap: () => context.push('/event/${event.id}'),
                      ),
                    );
                  },
                  childCount: events.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  final _EventData event;
  final VoidCallback? onTap;

  const _EventCard({required this.event, this.onTap});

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
            // 类型图标
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: event.isOwn ? AppColors.tagRed : AppColors.tagGreen,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: Text(
                event.type.emoji,
                style: const TextStyle(fontSize: 22),
              ),
            ),
            const SizedBox(width: 12),
            // 标题和日期
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: AppTextStyles.bodyMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${event.date.year}年${event.date.month}月${event.date.day}日 · ${event.isOwn ? '收' : '送'}${event.count}笔',
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ),
            // 金额和箭头
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${event.isOwn ? '+' : '-'}¥${_formatAmount(event.totalAmount)}',
                  style: AppTextStyles.amount.copyWith(
                    color: event.isOwn ? AppColors.income : AppColors.expense,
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

  String _formatAmount(int amount) {
    return amount.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
  }
}

class _EventData {
  final int id;
  final String title;
  final EventType type;
  final DateTime date;
  final int totalAmount;
  final int count;
  final bool isOwn;

  const _EventData({
    required this.id,
    required this.title,
    required this.type,
    required this.date,
    required this.totalAmount,
    required this.count,
    required this.isOwn,
  });
}
