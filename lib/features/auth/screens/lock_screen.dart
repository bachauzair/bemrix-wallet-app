import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:fintech_wallet/core/theme/app_theme.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _scanController;
  bool _isAuthenticated = false;

  @override
  void initState() {
    super.initState();
    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _scanController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() => _isAuthenticated = true);
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) context.go('/home');
        });
      }
    });
  }

  @override
  void dispose() {
    _scanController.dispose();
    super.dispose();
  }

  void _startScan() {
    if (!_scanController.isAnimating && !_isAuthenticated) {
      _scanController.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        children: [
          // Background Gradient Orbs
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary.withAlpha(40),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.accent.withAlpha(40),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          // Content
          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  // Logo / Welcome Text
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: AppColors.cardGradient,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withAlpha(60),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(Iconsax.wallet_3, color: Colors.white, size: 40),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'BEMRIX',
                    style: AppTypography.displayLarge.copyWith(letterSpacing: 2),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Welcome back, Alexander',
                    style: AppTypography.bodyMedium,
                  ),
                  const Spacer(),
                  // Fingerprint scanner
                  GestureDetector(
                    onLongPressStart: (_) => _startScan(),
                    onLongPressEnd: (_) {
                      if (!_isAuthenticated) {
                        _scanController.reverse();
                      }
                    },
                    child: AnimatedBuilder(
                      animation: _scanController,
                      builder: (context, child) {
                        final scanValue = _scanController.value;
                        return Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: _isAuthenticated
                                  ? AppColors.income
                                  : AppColors.primary.withAlpha((100 + (scanValue * 155)).toInt()),
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: _isAuthenticated
                                    ? AppColors.income.withAlpha(40)
                                    : AppColors.primary.withAlpha((scanValue * 60).toInt()),
                                blurRadius: 30,
                                spreadRadius: scanValue * 10,
                              ),
                            ],
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Icon(
                                _isAuthenticated ? Iconsax.tick_circle : Iconsax.finger_scan,
                                size: 50,
                                color: _isAuthenticated
                                    ? AppColors.income
                                    : AppColors.primary.withAlpha((150 + (scanValue * 105)).toInt()),
                              ),
                              if (!_isAuthenticated && scanValue > 0)
                                Positioned(
                                  top: 10 + (100 * scanValue),
                                  child: Container(
                                    width: 60,
                                    height: 3,
                                    decoration: BoxDecoration(
                                      color: AppColors.accent,
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.accent,
                                          blurRadius: 10,
                                          spreadRadius: 2,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    _isAuthenticated ? 'Authenticated' : 'Press and hold to unlock',
                    style: AppTypography.labelLarge.copyWith(
                      color: _isAuthenticated ? AppColors.income : AppColors.textSecondary,
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
