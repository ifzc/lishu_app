import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme.dart';
import 'widgets/contact_list_item.dart';

enum ContactFilter { all, iOwe, theyOwe, even }

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  ContactFilter _filter = ContactFilter.all;
  final _searchController = TextEditingController();

  // 模拟数据
  final List<_ContactData> _contacts = [
    const _ContactData(
      id: 1,
      name: '李婷',
      nickname: '表姐',
      avatarColor: AppColors.tagGreen,
      textColor: AppColors.income,
      relation: '表姐',
      relationColor: AppColors.tagGreen,
      relationTextColor: AppColors.income,
      dealCount: 6,
      balance: -1200,
    ),
    const _ContactData(
      id: 2,
      name: '大舅',
      avatarColor: AppColors.tagRed,
      textColor: AppColors.expense,
      relation: '亲戚',
      relationColor: AppColors.tagRed,
      relationTextColor: AppColors.expense,
      dealCount: 3,
      balance: -5000,
    ),
    const _ContactData(
      id: 3,
      name: '王磊',
      avatarColor: AppColors.tagBlue,
      textColor: AppColors.info,
      relation: '发小',
      relationColor: AppColors.tagBlue,
      relationTextColor: AppColors.info,
      dealCount: 4,
      balance: 400,
    ),
    const _ContactData(
      id: 4,
      name: '张伟',
      nickname: '同事',
      avatarColor: AppColors.tagOrange,
      textColor: AppColors.warning,
      relation: '同事',
      relationColor: AppColors.tagOrange,
      relationTextColor: AppColors.warning,
      dealCount: 2,
      balance: 0,
    ),
  ];

  List<_ContactData> get _filteredContacts {
    switch (_filter) {
      case ContactFilter.iOwe:
        return _contacts.where((c) => c.balance < 0).toList();
      case ContactFilter.theyOwe:
        return _contacts.where((c) => c.balance > 0).toList();
      case ContactFilter.even:
        return _contacts.where((c) => c.balance == 0).toList();
      case ContactFilter.all:
        return _contacts;
    }
  }

  List<_ContactData> get _iOweList =>
      _contacts.where((c) => c.balance < 0).toList();
  List<_ContactData> get _theyOweList =>
      _contacts.where((c) => c.balance > 0).toList();
  List<_ContactData> get _evenList =>
      _contacts.where((c) => c.balance == 0).toList();

  @override
  Widget build(BuildContext context) {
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
                    const Text('往来人', style: AppTextStyles.headline),
                    Text(
                      '共 ${_contacts.length} 人',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
            ),

            // 搜索框
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: '🔍 搜索姓名...',
                      hintStyle: AppTextStyles.body.copyWith(
                        color: AppColors.textHint,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // 筛选标签
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChip(
                        label: '全部',
                        isSelected: _filter == ContactFilter.all,
                        onTap: () =>
                            setState(() => _filter = ContactFilter.all),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: '我欠的 ${_iOweList.length}',
                        isSelected: _filter == ContactFilter.iOwe,
                        onTap: () =>
                            setState(() => _filter = ContactFilter.iOwe),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: '欠我的 ${_theyOweList.length}',
                        isSelected: _filter == ContactFilter.theyOwe,
                        onTap: () =>
                            setState(() => _filter = ContactFilter.theyOwe),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: '两清 ${_evenList.length}',
                        isSelected: _filter == ContactFilter.even,
                        onTap: () =>
                            setState(() => _filter = ContactFilter.even),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // 分组列表
            if (_filter == ContactFilter.all) ...[
              // 我欠的
              if (_iOweList.isNotEmpty) ...[
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
                    child: Text(
                      '我欠的',
                      style: AppTextStyles.label.copyWith(
                        color: AppColors.expense,
                      ),
                    ),
                  ),
                ),
                _buildContactList(_iOweList),
              ],
              // 欠我的
              if (_theyOweList.isNotEmpty) ...[
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
                    child: Text(
                      '欠我的',
                      style: AppTextStyles.label.copyWith(
                        color: AppColors.income,
                      ),
                    ),
                  ),
                ),
                _buildContactList(_theyOweList),
              ],
              // 两清
              if (_evenList.isNotEmpty) ...[
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
                    child: Text(
                      '两清',
                      style: AppTextStyles.label.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ),
                ),
                _buildContactList(_evenList),
              ],
            ] else
              _buildContactList(_filteredContacts),

            // 底部留白
            const SliverToBoxAdapter(
              child: SizedBox(height: 100),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactList(List<_ContactData> contacts) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final contact = contacts[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ContactListItem(
                name: contact.name,
                nickname: contact.nickname,
                avatarText: contact.nickname?[0] ?? contact.name[0],
                avatarColor: contact.avatarColor,
                textColor: contact.textColor,
                relation: contact.relation,
                relationColor: contact.relationColor,
                relationTextColor: contact.relationTextColor,
                dealCount: contact.dealCount,
                balance: contact.balance,
                onTap: () => context.push('/person/${contact.id}'),
              ),
            );
          },
          childCount: contacts.length,
        ),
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(17),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
            color: isSelected ? Colors.white : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _ContactData {
  final int id;
  final String name;
  final String? nickname;
  final Color avatarColor;
  final Color textColor;
  final String relation;
  final Color relationColor;
  final Color relationTextColor;
  final int dealCount;
  final int balance; // 正数=别人欠我，负数=我欠别人

  const _ContactData({
    required this.id,
    required this.name,
    this.nickname,
    required this.avatarColor,
    required this.textColor,
    required this.relation,
    required this.relationColor,
    required this.relationTextColor,
    required this.dealCount,
    required this.balance,
  });
}
