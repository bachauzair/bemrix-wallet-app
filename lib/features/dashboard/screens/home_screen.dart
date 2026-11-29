import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:fintech_wallet/core/theme/app_theme.dart';
import 'package:fintech_wallet/core/providers/providers.dart';
import 'package:fintech_wallet/features/dashboard/widgets/balance_card.dart';
import 'package:fintech_wallet/features/dashboard/widgets/quick_actions.dart';
import 'package:fintech_wallet/features/dashboard/widgets/transaction_tile.dart';
import 'package:fintech_wallet/features/dashboard/widgets/section_header.dart';
import 'package:fintech_wallet/features/dashboard/widgets/currency_converter.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider);
    final card = ref.watch(walletCardProvider);
    final transactions = ref.watch(transactionsProvider);

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── App Bar ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Row(
                children: [
                  // ── Avatar ──
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      gradient: AppColors.cardGradient,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withAlpha(60),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        profile.avatarInitials,
                        style: AppTypography.labelLarge.copyWith(
                          color: Colors.white,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  // ── Greeting ──
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Good Morning 👋',
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          profile.name.split(' ').first,
                          style: AppTypography.titleLarge,
                        ),
                      ],
                    ),
                  ),
                  // ── Notification bell ──
                  GestureDetector(
                    onTap: () => context.push('/notifications'),
                    child: GlassContainer(
                      borderRadius: 14,
                      padding: const EdgeInsets.all(10),
                      blur: 10,
                      child: Stack(
                        children: [
                          const Icon(
                            Iconsax.notification,
                            color: AppColors.textPrimary,
                            size: 22,
                          ),
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: AppColors.expense,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Balance Card ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
              child: BalanceCard(card: card),
            ),
          ),

          // ── Quick Actions ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(title: 'Quick Actions'),
                  const SizedBox(height: 20),
                  const QuickActions(),
                ],
              ),
            ),
          ),

          // ── Currency Converter ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
              child: const CurrencyConverter(),
            ),
          ),

          // ── Recent Transactions Header ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
              child: SectionHeader(
                title: 'Recent Transactions',
                actionText: 'See All',
                onAction: () {
                  ref.read(bottomNavIndexProvider.notifier).state = 2;
                  context.go('/transactions');
                },
              ),
            ),
          ),

          // ── Transaction List (Staggered Animation) ──
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 100),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final tx = transactions[index];
                  return AnimationConfiguration.staggeredList(
                    position: index,
                    duration: const Duration(milliseconds: 500),
                    child: SlideAnimation(
                      verticalOffset: 50.0,
                      child: FadeInAnimation(
                        child: TransactionTile(
                          transaction: tx,
                          index: index,
                        ),
                      ),
                    ),
                  );
                },
                childCount: transactions.length > 6 ? 6 : transactions.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
