import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:fintech_wallet/core/models/models.dart';
import 'package:fintech_wallet/core/theme/app_theme.dart';

class BalanceCard extends StatefulWidget {
  final WalletCard card;

  const BalanceCard({super.key, required this.card});

  @override
  State<BalanceCard> createState() => _BalanceCardState();
}

class _BalanceCardState extends State<BalanceCard>
    with TickerProviderStateMixin {
  double _rotateX = 0;
  double _rotateY = 0;
  
  late AnimationController _shimmerController;
  late AnimationController _flipController;
  late Animation<double> _flipAnimation;

  bool _isFlipped = false;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    
    _flipAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _flipController, curve: Curves.easeInOutCubic),
    );
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    _flipController.dispose();
    super.dispose();
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (_flipController.isAnimating) return;
    setState(() {
      _rotateY = (details.localPosition.dx - 175) / 175 * 0.08;
      _rotateX = -(details.localPosition.dy - 110) / 110 * 0.08;
    });
  }

  void _onPanEnd(DragEndDetails details) {
    if (_flipController.isAnimating) return;
    setState(() {
      _rotateX = 0;
      _rotateY = 0;
    });
  }

  void _toggleFlip() {
    if (_flipController.isAnimating) return;
    if (_isFlipped) {
      _flipController.reverse();
    } else {
      _flipController.forward();
    }
    _isFlipped = !_isFlipped;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: _onPanUpdate,
      onPanEnd: _onPanEnd,
      onTap: _toggleFlip,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..rotateX(_rotateX)
          ..rotateY(_rotateY),
        transformAlignment: Alignment.center,
        child: Hero(
          tag: 'balance_card',
          child: AnimatedBuilder(
            animation: _flipAnimation,
            builder: (context, child) {
              final angle = _flipAnimation.value * math.pi;
              final isBackVisible = angle >= math.pi / 2;

              return Transform(
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..rotateY(angle),
                alignment: Alignment.center,
                child: isBackVisible
                    ? Transform(
                        transform: Matrix4.identity()..rotateY(math.pi),
                        alignment: Alignment.center,
                        child: _buildBack(),
                      )
                    : _buildFront(),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildFront() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: _cardDecoration(),
      child: Stack(
        children: [
          ..._buildDecorativeCircles(),
          _buildShimmerOverlay(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.card.cardType,
                    style: AppTypography.labelLarge.copyWith(
                      color: Colors.white.withAlpha(200),
                      letterSpacing: 3,
                      fontSize: 13,
                    ),
                  ),
                  Transform.rotate(
                    angle: math.pi / 2,
                    child: Icon(
                      Icons.wifi,
                      color: Colors.white.withAlpha(160),
                      size: 22,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              Text('Current Balance', style: AppTypography.bodySmall.copyWith(color: Colors.white.withAlpha(180))),
              const SizedBox(height: 4),
              Text(
                '\$${_formatBalance(widget.card.balance)}',
                style: AppTypography.balance,
              ),
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.card.maskedNumber,
                    style: AppTypography.cardNumber.copyWith(fontSize: 16),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'EXPIRES',
                        style: AppTypography.labelSmall.copyWith(
                          color: Colors.white.withAlpha(140),
                          fontSize: 9,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.card.expiryDate,
                        style: AppTypography.titleMedium.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBack() {
    return Container(
      width: double.infinity,
      height: 220, // matching approximate front height
      decoration: _cardDecoration(),
      child: Stack(
        children: [
          ..._buildDecorativeCircles(),
          _buildShimmerOverlay(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              // Magnetic strip
              Container(
                height: 40,
                width: double.infinity,
                color: Colors.black.withAlpha(150),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 30,
                        color: Colors.white.withAlpha(200),
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 8),
                        child: Text(
                          widget.card.cvv,
                          style: AppTypography.labelLarge.copyWith(
                            color: Colors.black,
                            letterSpacing: 2,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'CVV',
                      style: AppTypography.labelSmall.copyWith(
                        color: Colors.white.withAlpha(180),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  widget.card.holderName,
                  style: AppTypography.labelLarge.copyWith(
                    color: Colors.white.withAlpha(200),
                    letterSpacing: 2,
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(AppRadii.xl),
      gradient: AppColors.cardGradient,
      boxShadow: [
        BoxShadow(
          color: AppColors.primary.withAlpha(80),
          blurRadius: 40,
          offset: const Offset(0, 20),
          spreadRadius: -5,
        ),
        BoxShadow(
          color: AppColors.accent.withAlpha(40),
          blurRadius: 60,
          offset: const Offset(0, 30),
          spreadRadius: -10,
        ),
      ],
    );
  }

  List<Widget> _buildDecorativeCircles() {
    return [
      Positioned(
        right: -30,
        top: -30,
        child: Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withAlpha(15),
          ),
        ),
      ),
      Positioned(
        right: 20,
        top: 20,
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withAlpha(10),
          ),
        ),
      ),
    ];
  }

  Widget _buildShimmerOverlay() {
    return Positioned.fill(
      child: AnimatedBuilder(
        animation: _shimmerController,
        builder: (context, child) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.xl),
            child: ShaderMask(
              shaderCallback: (bounds) {
                return LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.transparent,
                    Colors.white.withAlpha(15),
                    Colors.transparent,
                  ],
                  stops: [
                    (_shimmerController.value - 0.3).clamp(0, 1),
                    _shimmerController.value,
                    (_shimmerController.value + 0.3).clamp(0, 1),
                  ],
                ).createShader(bounds);
              },
              blendMode: BlendMode.srcATop,
              child: Container(color: Colors.white.withAlpha(5)),
            ),
          );
        },
      ),
    );
  }

  String _formatBalance(double balance) {
    final parts = balance.toStringAsFixed(2).split('.');
    final intPart = parts[0];
    final decPart = parts[1];

    String formatted = '';
    int count = 0;
    for (int i = intPart.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) {
        formatted = ',$formatted';
      }
      formatted = '${intPart[i]}$formatted';
      count++;
    }
    return '$formatted.$decPart';
  }
}
