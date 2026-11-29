import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:fintech_wallet/core/theme/app_theme.dart';

class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({super.key});

  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen>
    with SingleTickerProviderStateMixin {
  String _amount = '0';
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 10).animate(
      CurvedAnimation(
        parent: _shakeController,
        curve: Curves.elasticIn,
      ),
    );
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  void _onKeyPress(String value) {
    setState(() {
      if (_amount == '0' && value != '.') {
        _amount = value;
      } else if (value == '.' && _amount.contains('.')) {
        // do nothing
      } else {
        // limit to 2 decimal places
        if (_amount.contains('.')) {
          final parts = _amount.split('.');
          if (parts.length > 1 && parts[1].length >= 2) return;
        }
        
        if (_amount.length < 9) {
          _amount += value;
        }
      }
    });
  }

  void _onDelete() {
    setState(() {
      if (_amount.length > 1) {
        _amount = _amount.substring(0, _amount.length - 1);
      } else {
        _amount = '0';
      }
    });
  }

  void _onSend() {
    final amountDouble = double.tryParse(_amount) ?? 0;
    if (amountDouble > 0) {
      // Navigate to success screen or show success dialog
      showDialog(
        context: context,
        builder: (context) => const _SuccessDialog(),
      );
    } else {
      _shakeController.forward(from: 0);
    }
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
        title: const Text('Send Money'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          // User to send to
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceDark,
              borderRadius: BorderRadius.circular(AppRadii.lg),
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: AppColors.primary.withAlpha(50),
                  child: const Text('SJ', style: TextStyle(color: AppColors.primaryLight)),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Sarah Jenkins', style: AppTypography.titleMedium),
                    const SizedBox(height: 4),
                    Text('+1 234 567 8900', style: AppTypography.bodySmall),
                  ],
                ),
                const Spacer(),
                const Icon(Iconsax.edit, color: AppColors.textHint, size: 20),
              ],
            ),
          ),
          const Spacer(),
          // Amount
          AnimatedBuilder(
            animation: _shakeAnimation,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(
                  math.sin(_shakeController.value * math.pi * 4) * _shakeAnimation.value,
                  0,
                ),
                child: child,
              );
            },
            child: Column(
              children: [
                Text(
                  'Enter Amount',
                  style: AppTypography.bodyMedium,
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '\$',
                      style: AppTypography.headlineMedium.copyWith(
                        color: AppColors.primaryLight,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _amount,
                      style: AppTypography.displayLarge.copyWith(
                        fontSize: 56,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Spacer(),
          // Keypad
          SafeArea(
            bottom: true,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              decoration: const BoxDecoration(
                color: AppColors.surfaceDark,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppRadii.xxl),
                  topRight: Radius.circular(AppRadii.xxl),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _KeypadButton(text: '1', onTap: () => _onKeyPress('1')),
                      _KeypadButton(text: '2', onTap: () => _onKeyPress('2')),
                      _KeypadButton(text: '3', onTap: () => _onKeyPress('3')),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _KeypadButton(text: '4', onTap: () => _onKeyPress('4')),
                      _KeypadButton(text: '5', onTap: () => _onKeyPress('5')),
                      _KeypadButton(text: '6', onTap: () => _onKeyPress('6')),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _KeypadButton(text: '7', onTap: () => _onKeyPress('7')),
                      _KeypadButton(text: '8', onTap: () => _onKeyPress('8')),
                      _KeypadButton(text: '9', onTap: () => _onKeyPress('9')),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _KeypadButton(text: '.', onTap: () => _onKeyPress('.')),
                      _KeypadButton(text: '0', onTap: () => _onKeyPress('0')),
                      _KeypadButton(
                        icon: Icons.backspace,
                        onTap: _onDelete,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Send Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _onSend,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadii.md),
                        ),
                      ),
                      child: Text(
                        'Send Money',
                        style: AppTypography.titleMedium.copyWith(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KeypadButton extends StatelessWidget {
  final String? text;
  final IconData? icon;
  final VoidCallback onTap;

  const _KeypadButton({
    this.text,
    this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 70,
        height: 70,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
        ),
        child: text != null
            ? Text(
                text!,
                style: AppTypography.headlineLarge.copyWith(fontSize: 28),
              )
            : Icon(icon, color: AppColors.textPrimary, size: 28),
      ),
    );
  }
}

class _SuccessDialog extends StatelessWidget {
  const _SuccessDialog();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: AppColors.surfaceDark,
          borderRadius: BorderRadius.circular(AppRadii.xl),
          border: Border.all(color: AppColors.primary.withAlpha(50)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.income.withAlpha(20),
                shape: BoxShape.circle,
              ),
              child: const Icon(Iconsax.tick_circle, color: AppColors.income, size: 48),
            ),
            const SizedBox(height: 24),
            Text('Success!', style: AppTypography.headlineLarge),
            const SizedBox(height: 8),
            Text(
              'Your transfer has been processed successfully.',
              textAlign: TextAlign.center,
              style: AppTypography.bodyMedium,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  context.pop(); // pop dialog
                  context.pop(); // pop screen
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadii.md),
                  ),
                ),
                child: const Text('Done', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
