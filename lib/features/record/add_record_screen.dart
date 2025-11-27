import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme.dart';
import '../../models/event.dart';

class AddRecordScreen extends StatefulWidget {
  const AddRecordScreen({super.key});

  @override
  State<AddRecordScreen> createState() => _AddRecordScreenState();
}

class _AddRecordScreenState extends State<AddRecordScreen> {
  bool _isReceived = true; // true=收到, false=送出
  final _amountController = TextEditingController(text: '800');
  final String? _selectedPerson = '李婷（表姐）';
  EventType? _selectedEventType = EventType.babyMonth;
  DateTime _selectedDate = DateTime.now();
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _save() {
    // TODO: 保存逻辑
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: TextButton(
          onPressed: () => context.pop(),
          child: const Text(
            '取消',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
            ),
          ),
        ),
        title: const Text('记一笔'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: TextButton(
              onPressed: _save,
              style: TextButton.styleFrom(
                backgroundColor: AppColors.income,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                '保存',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            // 收/支切换
            _buildToggle(),
            const SizedBox(height: 20),
            // 金额卡片
            _buildAmountCard(),
            const SizedBox(height: 12),
            // 联系人
            _buildContactRow(),
            const SizedBox(height: 8),
            // 事由
            _buildReasonRow(),
            const SizedBox(height: 12),
            // 快捷事由标签
            _buildEventTypeTags(),
            const SizedBox(height: 12),
            // 日期
            _buildDateRow(),
            const SizedBox(height: 8),
            // 备注
            _buildNoteRow(),
          ],
        ),
      ),
    );
  }

  Widget _buildToggle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: AppColors.divider,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              left: _isReceived ? 4 : null,
              right: _isReceived ? null : 4,
              top: 4,
              bottom: 4,
              width: MediaQuery.of(context).size.width / 2 - 24,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: _isReceived
                        ? [const Color(0xFF66BB6A), AppColors.income]
                        : [AppColors.primaryLight, AppColors.primaryDark],
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _isReceived = true),
                    behavior: HitTestBehavior.opaque,
                    child: Center(
                      child: Text(
                        '收到 💰',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: _isReceived
                              ? Colors.white
                              : AppColors.textTertiary,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _isReceived = false),
                    behavior: HitTestBehavior.opaque,
                    child: Center(
                      child: Text(
                        '送出 🎁',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: !_isReceived
                              ? Colors.white
                              : AppColors.textTertiary,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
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
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '金额',
              style: AppTextStyles.caption.copyWith(fontSize: 14),
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                const Text(
                  '¥ ',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                Expanded(
                  child: TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildContactRow() {
    return _buildRow(
      label: '谁',
      child: Row(
        children: [
          if (_selectedPerson != null) ...[
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppColors.tagGreen,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Text(
                '李',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.income,
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Text(
            _selectedPerson ?? '选择联系人',
            style: AppTextStyles.bodyMedium.copyWith(
              color: _selectedPerson != null
                  ? AppColors.textPrimary
                  : AppColors.textHint,
            ),
          ),
        ],
      ),
      onTap: () {
        // TODO: 选择联系人
      },
    );
  }

  Widget _buildReasonRow() {
    return _buildRow(
      label: '事由',
      child: _selectedEventType != null
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.tagOrange,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                _selectedEventType!.label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.warning,
                ),
              ),
            )
          : Text(
              '选择事由',
              style: AppTextStyles.body.copyWith(color: AppColors.textHint),
            ),
      onTap: () {
        // TODO: 选择事由
      },
    );
  }

  Widget _buildEventTypeTags() {
    final types = [
      (EventType.wedding, AppColors.tagRed, AppColors.expense),
      (EventType.babyMonth, AppColors.tagOrange, AppColors.warning),
      (EventType.newYear, AppColors.tagGreen, AppColors.income),
      (EventType.birthday, AppColors.tagBlue, AppColors.info),
      (EventType.housewarming, AppColors.tagPink, const Color(0xFFE91E63)),
      (EventType.funeral, AppColors.tagPurple, const Color(0xFF673AB7)),
      (EventType.loan, AppColors.tagGrey, const Color(0xFF607D8B)),
      (EventType.other, const Color(0xFFF5F5F5), AppColors.textTertiary),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: types.map((t) {
          final (type, bgColor, textColor) = t;
          final isSelected = _selectedEventType == type;
          return GestureDetector(
            onTap: () => setState(() => _selectedEventType = type),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(20),
                border:
                    isSelected ? Border.all(color: textColor, width: 2) : null,
              ),
              child: Text(
                type.label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDateRow() {
    final dateStr =
        '${_selectedDate.year}年${_selectedDate.month}月${_selectedDate.day}日';
    return _buildRow(
      label: '日期',
      child: Text(dateStr, style: AppTextStyles.body),
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: _selectedDate,
          firstDate: DateTime(2000),
          lastDate: DateTime.now(),
        );
        if (date != null) {
          setState(() => _selectedDate = date);
        }
      },
    );
  }

  Widget _buildNoteRow() {
    return _buildRow(
      label: '备注',
      child: Expanded(
        child: TextField(
          controller: _noteController,
          style: AppTextStyles.body,
          decoration: InputDecoration(
            hintText: '选填，如：双满月酒...',
            hintStyle: AppTextStyles.body.copyWith(color: AppColors.textHint),
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
            isDense: true,
          ),
        ),
      ),
      showArrow: false,
    );
  }

  Widget _buildRow({
    required String label,
    required Widget child,
    VoidCallback? onTap,
    bool showArrow = true,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(
              width: 50,
              child: Text(
                label,
                style: AppTextStyles.caption.copyWith(fontSize: 14),
              ),
            ),
            child is Expanded ? child : Expanded(child: child),
            if (showArrow)
              const Text(
                '›',
                style: TextStyle(
                  fontSize: 18,
                  color: AppColors.textHint,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
