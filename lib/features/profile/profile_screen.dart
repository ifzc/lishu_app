import 'package:flutter/material.dart';
import '../../app/theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 24),
              // 头像和名称
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primaryLight, AppColors.primaryDark],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.person,
                  size: 40,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                '点击登录',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                '登录后可云端同步数据',
                style: AppTextStyles.caption,
              ),
              const SizedBox(height: 32),

              // 功能列表
              _buildSection(
                title: '数据管理',
                items: [
                  const _MenuItem(
                    icon: Icons.cloud_upload_outlined,
                    title: '云端备份',
                    subtitle: '未登录',
                  ),
                  const _MenuItem(
                    icon: Icons.file_download_outlined,
                    title: '导出Excel',
                  ),
                  const _MenuItem(
                    icon: Icons.restore,
                    title: '恢复数据',
                  ),
                ],
              ),

              const SizedBox(height: 16),

              _buildSection(
                title: '设置',
                items: [
                  const _MenuItem(
                    icon: Icons.notifications_outlined,
                    title: '提醒设置',
                  ),
                  const _MenuItem(
                    icon: Icons.lock_outline,
                    title: '应用锁',
                  ),
                  const _MenuItem(
                    icon: Icons.palette_outlined,
                    title: '主题设置',
                  ),
                ],
              ),

              const SizedBox(height: 16),

              _buildSection(
                title: '关于',
                items: [
                  const _MenuItem(
                    icon: Icons.help_outline,
                    title: '帮助与反馈',
                  ),
                  const _MenuItem(
                    icon: Icons.info_outline,
                    title: '关于礼数',
                    subtitle: 'v1.0.0',
                  ),
                  const _MenuItem(
                    icon: Icons.star_outline,
                    title: '给个好评',
                  ),
                ],
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<_MenuItem> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Text(
            title,
            style: AppTextStyles.caption.copyWith(fontSize: 13),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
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
          child: Column(
            children: [
              for (int i = 0; i < items.length; i++) ...[
                _buildMenuItem(items[i]),
                if (i < items.length - 1) const Divider(height: 1, indent: 56),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem(_MenuItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.tagRed.withOpacity(0.5),
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Icon(
              item.icon,
              size: 20,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              item.title,
              style: AppTextStyles.bodyMedium,
            ),
          ),
          if (item.subtitle != null) ...[
            Text(
              item.subtitle!,
              style: AppTextStyles.caption,
            ),
            const SizedBox(width: 4),
          ],
          const Icon(
            Icons.chevron_right,
            size: 20,
            color: AppColors.textHint,
          ),
        ],
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String title;
  final String? subtitle;

  const _MenuItem({
    required this.icon,
    required this.title,
    this.subtitle,
  });
}
