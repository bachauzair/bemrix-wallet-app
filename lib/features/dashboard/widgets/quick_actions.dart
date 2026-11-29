import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:fintech_wallet/core/theme/app_theme.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  static const _actions = [
    _QuickActionData(icon: Iconsax.send_2, label: 'Send', color: Color(0xFF6C5CE7), path: '/send'),
    _QuickActionData(icon: Iconsax.receive_square_2, label: 'Receive', color: Color(0xFF00D2FF)),
    _QuickActionData(icon: Iconsax.wallet_add_1, label: 'Top Up', color: Color(0xFF00E676)),
    _QuickActionData(icon: Iconsax.scan_barcode, label: 'Pay', color: Color(0xFFFFAB40)),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: _actions.map((action) => _QuickActionButton(data: action)).toList(),
    );
  }
}

class _QuickActionButton extends StatefulWidget {
  final _QuickActionData data;

  const _QuickActionButton({required this.data});

  @override
  State<_QuickActionButton> createState() => _QuickActionButtonState();
}

class _QuickActionButtonState extends State<_QuickActionButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        _controller.forward();
      },
      onTapUp: (_) {
        _controller.reverse();
        if (widget.data.path != null) {
          context.push(widget.data.path!);
        }
      },
      onTapCancel: () {
        _controller.reverse();
      },
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: widget.data.color.withAlpha(50),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipOval(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.data.color.withAlpha(20),
                      border: Border.all(
                        color: widget.data.color.withAlpha(60),
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        widget.data.icon,
                        color: widget.data.color,
                        size: 24,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.data.label,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionData {
  final IconData icon;
  final String label;
  final Color color;
  final String? path;

  const _QuickActionData({
    required this.icon,
    required this.label,
    required this.color,
    this.path,
  });
}
