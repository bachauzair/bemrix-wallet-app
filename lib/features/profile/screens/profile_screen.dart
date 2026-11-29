import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:iconsax/iconsax.dart';
import 'package:fintech_wallet/core/theme/app_theme.dart';
import 'package:fintech_wallet/core/theme/theme_provider.dart';
import 'package:fintech_wallet/core/providers/providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider);

    return SafeArea(
      bottom: false,
      child: AnimationLimiter(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 100),
          child: Column(
            children: AnimationConfiguration.toStaggeredList(
              duration: const Duration(milliseconds: 500),
              childAnimationBuilder: (widget) => SlideAnimation(
                verticalOffset: 50,
                child: FadeInAnimation(child: widget),
              ),
              children: [
                // ── Header ──
                Row(
                  children: [
                    const Icon(Iconsax.user, color: AppColors.primary, size: 28),
                    const SizedBox(width: 12),
                    Text('Profile', style: AppTypography.headlineLarge),
                  ],
                ),
                const SizedBox(height: 32),

                // ── Profile Card ──
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary.withAlpha(25),
                        AppColors.surfaceDark.withAlpha(200),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.circular(AppRadii.xl),
                    border: Border.all(color: AppColors.primary.withAlpha(30)),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          gradient: AppColors.cardGradient,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withAlpha(80),
                              blurRadius: 24,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            profile.avatarInitials,
                            style: AppTypography.headlineLarge.copyWith(
                              color: Colors.white,
                              fontSize: 28,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(profile.name, style: AppTypography.headlineMedium),
                      const SizedBox(height: 4),
                      Text(
                        profile.email,
                        style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 20),
                      // ── Status Row ──
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.income.withAlpha(20),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    color: AppColors.income,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'Verified',
                                  style: AppTypography.labelSmall.copyWith(
                                    color: AppColors.income,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withAlpha(20),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'Premium',
                              style: AppTypography.labelSmall.copyWith(
                                color: AppColors.primaryLight,
                                fontWeight: FontWeight.w600,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),

                // ── Menu Items ──
                _ProfileMenuItem(
                  icon: Iconsax.user_edit,
                  title: 'Edit Profile',
                  subtitle: 'Manage your personal information',
                  iconColor: AppColors.primary,
                ),
                _ProfileMenuItem(
                  icon: Iconsax.security_safe,
                  title: 'Security',
                  subtitle: 'Password, 2FA, biometrics',
                  iconColor: AppColors.income,
                ),
                _ProfileMenuItem(
                  icon: Iconsax.card,
                  title: 'Payment Methods',
                  subtitle: 'Manage cards and accounts',
                  iconColor: AppColors.accent,
                ),
                _ProfileMenuItem(
                  icon: Iconsax.notification,
                  title: 'Notifications',
                  subtitle: 'Push, email, and SMS preferences',
                  iconColor: AppColors.warning,
                ),
                _ProfileMenuItem(
                  icon: Iconsax.color_swatch,
                  title: 'Appearance',
                  subtitle: 'Theme and display settings',
                  iconColor: const Color(0xFFFF4081),
                  trailing: Switch(
                    value: ref.watch(themeModeProvider) == ThemeMode.dark,
                    onChanged: (val) => ref.read(themeModeProvider.notifier).toggle(),
                    activeThumbColor: AppColors.primary,
                  ),
                ),
                _ProfileMenuItem(
                  icon: Iconsax.message_question,
                  title: 'Help & Support',
                  subtitle: 'FAQ, contact support',
                  iconColor: AppColors.textSecondary,
                ),
                const SizedBox(height: 16),
                // ── Logout ──
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.expense.withAlpha(15),
                    borderRadius: BorderRadius.circular(AppRadii.md),
                    border: Border.all(color: AppColors.expense.withAlpha(30)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.expense.withAlpha(25),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: Icon(Iconsax.logout, color: AppColors.expense, size: 20),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Text(
                        'Sign Out',
                        style: AppTypography.titleMedium.copyWith(
                          color: AppColors.expense,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;
  final Widget? trailing;

  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.iconColor,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark.withAlpha(180),
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: Border.all(color: AppColors.glassBorder.withAlpha(20)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconColor.withAlpha(25),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: Icon(icon, color: iconColor, size: 20)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTypography.titleMedium.copyWith(fontSize: 14)),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppTypography.bodySmall.copyWith(fontSize: 11),
                ),
              ],
            ),
          ),
          trailing ?? Icon(Iconsax.arrow_right_3, size: 18, color: AppColors.textHint),
        ],
      ),
    );
  }
}
