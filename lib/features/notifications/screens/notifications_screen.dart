import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:fintech_wallet/core/theme/app_theme.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<_NotificationItem> _payments = const [
    _NotificationItem(
      title: 'Payment Received',
      message: 'You received \$1,200.00 from Alex M.',
      time: '2 hours ago',
      icon: Iconsax.receive_square_2,
      color: AppColors.income,
      isUnread: true,
    ),
    _NotificationItem(
      title: 'Subscription Renewed',
      message: 'Your Netflix subscription of \$15.99 was successfully paid.',
      time: '1 day ago',
      icon: Iconsax.card,
      color: AppColors.accent,
      isUnread: false,
    ),
  ];

  final List<_NotificationItem> _security = const [
    _NotificationItem(
      title: 'New Login Detected',
      message: 'A new login was detected from a Mac in San Francisco.',
      time: '5 hours ago',
      icon: Iconsax.security_safe,
      color: AppColors.warning,
      isUnread: true,
    ),
  ];

  final List<_NotificationItem> _promotions = const [
    _NotificationItem(
      title: 'Cashback Offer!',
      message: 'Earn up to 5% cashback on all grocery purchases this weekend.',
      time: '2 days ago',
      icon: Iconsax.presention_chart,
      color: Color(0xFFFF4081),
      isUnread: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Iconsax.arrow_left_2),
          onPressed: () => context.pop(),
        ),
        title: const Text('Notifications'),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.primary,
          labelColor: AppColors.primaryLight,
          unselectedLabelColor: AppColors.textSecondary,
          labelStyle: AppTypography.labelLarge,
          tabs: const [
            Tab(text: 'Payments'),
            Tab(text: 'Security'),
            Tab(text: 'Promos'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildList(_payments),
          _buildList(_security),
          _buildList(_promotions),
        ],
      ),
    );
  }

  Widget _buildList(List<_NotificationItem> items) {
    if (items.isEmpty) {
      return Center(
        child: Text(
          'No notifications',
          style: AppTypography.bodyMedium,
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: item.isUnread ? AppColors.surfaceLight.withAlpha(200) : AppColors.surfaceDark.withAlpha(150),
            borderRadius: BorderRadius.circular(AppRadii.md),
            border: Border.all(
              color: item.isUnread ? AppColors.primary.withAlpha(50) : AppColors.glassBorder.withAlpha(20),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: item.color.withAlpha(30),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(item.icon, color: item.color, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(item.title, style: AppTypography.titleMedium),
                        if (item.isUnread)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.message,
                      style: AppTypography.bodySmall,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      item.time,
                      style: AppTypography.labelSmall.copyWith(color: AppColors.textHint),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _NotificationItem {
  final String title;
  final String message;
  final String time;
  final IconData icon;
  final Color color;
  final bool isUnread;

  const _NotificationItem({
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    required this.color,
    required this.isUnread,
  });
}
