import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fintech_wallet/core/theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onComplete;

  const OnboardingScreen({super.key, required this.onComplete});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  late AnimationController _floatController;
  late AnimationController _pulseController;

  final List<_OnboardingPage> _pages = const [
    _OnboardingPage(
      icon: Icons.account_balance_wallet_rounded,
      iconGradient: [Color(0xFF6C5CE7), Color(0xFF00D2FF)],
      title: 'Your Wallet,\nRedesigned.',
      subtitle:
          'Experience next-gen finance with real-time tracking, instant transfers, and intelligent insights — all in one place.',
      accentColor: Color(0xFF6C5CE7),
    ),
    _OnboardingPage(
      icon: Icons.swap_horiz_rounded,
      iconGradient: [Color(0xFF00D2FF), Color(0xFF00E676)],
      title: 'Send & Receive\nInstantly.',
      subtitle:
          'Transfer money to anyone, anywhere in the world with zero fees and lightning-fast speed. It\'s that simple.',
      accentColor: Color(0xFF00D2FF),
    ),
    _OnboardingPage(
      icon: Icons.insights_rounded,
      iconGradient: [Color(0xFF7C4DFF), Color(0xFFFF4081)],
      title: 'Smart Analytics\nat a Glance.',
      subtitle:
          'AI-powered spending insights help you understand your habits and make better financial decisions every day.',
      accentColor: Color(0xFF7C4DFF),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _floatController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        children: [
          // ── Animated background orbs ──
          ..._buildBackgroundOrbs(),

          // ── Page content ──
          PageView.builder(
            controller: _pageController,
            itemCount: _pages.length,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (context, index) {
              return _buildPage(_pages[index], index);
            },
          ),

          // ── Bottom controls ──
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildBottomControls(),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildBackgroundOrbs() {
    return [
      AnimatedBuilder(
        animation: _floatController,
        builder: (context, child) {
          final value = _floatController.value;
          return Positioned(
            top: -60 + (value * 30),
            right: -40 + (value * 20),
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    _pages[_currentPage].accentColor.withAlpha(40),
                    _pages[_currentPage].accentColor.withAlpha(0),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      AnimatedBuilder(
        animation: _floatController,
        builder: (context, child) {
          final value = 1 - _floatController.value;
          return Positioned(
            bottom: 100 + (value * 40),
            left: -60 + (value * 20),
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary.withAlpha(25),
                    AppColors.primary.withAlpha(0),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ];
  }

  Widget _buildPage(_OnboardingPage page, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 80),
          // ── Animated Icon ──
          AnimatedBuilder(
            animation: _floatController,
            builder: (context, child) {
              final floatOffset = sin(_floatController.value * pi) * 12;
              return Transform.translate(
                offset: Offset(0, floatOffset),
                child: child,
              );
            },
            child: AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                final scale = 1.0 + (_pulseController.value * 0.05);
                return Transform.scale(
                  scale: scale,
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: page.iconGradient,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: page.iconGradient[0].withAlpha(80),
                          blurRadius: 40,
                          offset: const Offset(0, 16),
                          spreadRadius: -5,
                        ),
                        BoxShadow(
                          color: page.iconGradient[1].withAlpha(40),
                          blurRadius: 60,
                          offset: const Offset(0, 30),
                          spreadRadius: -10,
                        ),
                      ],
                    ),
                    child: Icon(page.icon, size: 60, color: Colors.white),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 60),
          // ── Title ──
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: Text(
              page.title,
              key: ValueKey(page.title),
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 36,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
                height: 1.2,
                letterSpacing: -0.5,
              ),
            ),
          ),
          const SizedBox(height: 20),
          // ── Subtitle ──
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: Text(
              page.subtitle,
              key: ValueKey(page.subtitle),
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: AppColors.textSecondary,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildBottomControls() {
    final isLastPage = _currentPage == _pages.length - 1;

    return Container(
      padding: const EdgeInsets.fromLTRB(32, 20, 32, 50),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Page Indicators ──
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _pages.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutCubic,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: _currentPage == index ? 32 : 8,
                height: 8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: _currentPage == index
                      ? _pages[_currentPage].accentColor
                      : AppColors.textHint.withAlpha(60),
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          // ── CTA Button ──
          GestureDetector(
            onTap: () {
              if (isLastPage) {
                widget.onComplete();
              } else {
                _pageController.nextPage(
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOutCubic,
                );
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              width: double.infinity,
              height: 58,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isLastPage
                      ? [const Color(0xFF00E676), const Color(0xFF00D2FF)]
                      : [
                          _pages[_currentPage].accentColor,
                          _pages[_currentPage].iconGradient[1],
                        ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: _pages[_currentPage].accentColor.withAlpha(60),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  isLastPage ? 'Get Started' : 'Continue',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),
          if (!isLastPage) ...[
            const SizedBox(height: 16),
            GestureDetector(
              onTap: widget.onComplete,
              child: Text(
                'Skip',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textHint,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _OnboardingPage {
  final IconData icon;
  final List<Color> iconGradient;
  final String title;
  final String subtitle;
  final Color accentColor;

  const _OnboardingPage({
    required this.icon,
    required this.iconGradient,
    required this.title,
    required this.subtitle,
    required this.accentColor,
  });
}
