import 'package:flutter/material.dart';
import 'dart:async';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _textController;
  late AnimationController _floatingController1;
  late AnimationController _floatingController2;
  late AnimationController _floatingController3;

  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoOpacityAnimation;
  late Animation<Offset> _textSlideAnimation;
  late Animation<double> _textOpacityAnimation;

  @override
  void initState() {
    super.initState();

    // Logo animation controller
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _logoScaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );

    _logoOpacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    // Text animation controller
    _textController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _textSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _textController, curve: Curves.easeOut));

    _textOpacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _textController, curve: Curves.easeIn));

    // Floating elements controllers
    _floatingController1 = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);

    _floatingController2 = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    )..repeat(reverse: true);

    _floatingController3 = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    )..repeat(reverse: true);

    // Start animations
    _startAnimations();

    // Auto navigate to login after 3 seconds
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/login');
      }
    });
  }

  void _startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _logoController.forward();
    await Future.delayed(const Duration(milliseconds: 600));
    _textController.forward();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    _floatingController1.dispose();
    _floatingController2.dispose();
    _floatingController3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1FA3B7), // Primary teal
              Color(0xFF0D7C8A), // Darker teal
            ],
          ),
        ),
        child: Stack(
          children: [
            // Floating background elements
            _buildFloatingElements(),

            // Main content
            SafeArea(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo animation
                    AnimatedBuilder(
                      animation: _logoController,
                      builder: (context, child) {
                        return Opacity(
                          opacity: _logoOpacityAnimation.value,
                          child: Transform.scale(
                            scale: _logoScaleAnimation.value,
                            child: child,
                          ),
                        );
                      },
                      child: _buildLogo(),
                    ),

                    const SizedBox(height: 40),

                    // Text animation
                    SlideTransition(
                      position: _textSlideAnimation,
                      child: FadeTransition(
                        opacity: _textOpacityAnimation,
                        child: _buildTextContent(),
                      ),
                    ),

                    const SizedBox(height: 60),

                    // Loading indicator
                    FadeTransition(
                      opacity: _textOpacityAnimation,
                      child: _buildLoadingIndicator(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingElements() {
    return Stack(
      children: [
        // Circle 1 - Top Right
        Positioned(
          top: -100,
          right: -100,
          child: AnimatedBuilder(
            animation: _floatingController1,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(
                  _floatingController1.value * 20,
                  _floatingController1.value * 30,
                ),
                child: Transform.rotate(
                  angle: _floatingController1.value * 0.5,
                  child: child,
                ),
              );
            },
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.1),
                    Colors.white.withOpacity(0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),

        // Circle 2 - Bottom Left
        Positioned(
          bottom: -80,
          left: -80,
          child: AnimatedBuilder(
            animation: _floatingController2,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(
                  -_floatingController2.value * 15,
                  -_floatingController2.value * 25,
                ),
                child: Transform.rotate(
                  angle: -_floatingController2.value * 0.3,
                  child: child,
                ),
              );
            },
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.08),
                    Colors.white.withOpacity(0.04),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),

        // Circle 3 - Center Right
        Positioned(
          top: MediaQuery.of(context).size.height * 0.4,
          right: -50,
          child: AnimatedBuilder(
            animation: _floatingController3,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(
                  _floatingController3.value * 10,
                  _floatingController3.value * 20,
                ),
                child: Transform.scale(
                  scale: 1 + (_floatingController3.value * 0.1),
                  child: child,
                ),
              );
            },
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.12),
                    Colors.white.withOpacity(0.06),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),

        // Small dots decoration
        _buildDots(),
      ],
    );
  }

  Widget _buildDots() {
    return Stack(
      children: [
        // Dot 1
        Positioned(
          top: 120,
          left: 40,
          child: AnimatedBuilder(
            animation: _floatingController1,
            builder: (context, child) {
              return Opacity(
                opacity: 0.3 + (_floatingController1.value * 0.4),
                child: child,
              );
            },
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
          ),
        ),

        // Dot 2
        Positioned(
          top: 200,
          right: 60,
          child: AnimatedBuilder(
            animation: _floatingController2,
            builder: (context, child) {
              return Opacity(
                opacity: 0.3 + (_floatingController2.value * 0.4),
                child: child,
              );
            },
            child: Container(
              width: 6,
              height: 6,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
          ),
        ),

        // Dot 3
        Positioned(
          bottom: 150,
          left: 80,
          child: AnimatedBuilder(
            animation: _floatingController3,
            builder: (context, child) {
              return Opacity(
                opacity: 0.3 + (_floatingController3.value * 0.4),
                child: child,
              );
            },
            child: Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
          ),
        ),

        // Dot 4
        Positioned(
          bottom: 200,
          right: 50,
          child: AnimatedBuilder(
            animation: _floatingController1,
            builder: (context, child) {
              return Opacity(
                opacity: 0.3 + (_floatingController1.value * 0.4),
                child: child,
              );
            },
            child: Container(
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo icon or text
            const Icon(Icons.eco_outlined, size: 60, color: Color(0xFF1FA3B7)),
            const SizedBox(height: 8),
            const Text(
              'SICANTING',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D7C8A),
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextContent() {
    return Column(
      children: [
        const Text(
          'Selamat Datang',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Text(
            'Sistem Informasi Canting\nPengelolaan Data Terpadu',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withOpacity(0.9),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingIndicator() {
    return Column(
      children: [
        SizedBox(
          width: 40,
          height: 40,
          child: CircularProgressIndicator(
            strokeWidth: 3,
            valueColor: AlwaysStoppedAnimation<Color>(
              Colors.white.withOpacity(0.8),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Memuat aplikasi...',
          style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.8)),
        ),
      ],
    );
  }
}
