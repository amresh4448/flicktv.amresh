import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'core/utils/app_text_style.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _walletController;
  late AnimationController _confettiController;
  late AnimationController _textController;

  late Animation<double> _walletScale;
  late Animation<double> _walletRotation;
  late Animation<Offset> _walletPosition;
  late Animation<double> _textFade;
  late Animation<double> _textScale;

  final List<ConfettiParticle> _particles = [];
  final math.Random _random = math.Random();

  @override
  void initState() {
    super.initState();

    for (int i = 0; i < 40; i++) {
      _particles.add(
        ConfettiParticle(
          x: _random.nextDouble(),
          y: _random.nextDouble() * 0.6,
          color: _confettiColors[_random.nextInt(_confettiColors.length)],
          size: _random.nextDouble() * 8 + 4,
          rotation: _random.nextDouble() * math.pi * 2,
          isRect: _random.nextBool(),
        ),
      );
    }

    _walletController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _walletScale = TweenSequence([
      TweenSequenceItem(
        tween: Tween(
          begin: 0.3,
          end: 1.15,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 60,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.15,
          end: 0.95,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 20,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.95,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 20,
      ),
    ]).animate(_walletController);

    _walletRotation = TweenSequence([
      TweenSequenceItem(
        tween: Tween(
          begin: -0.3,
          end: 0.1,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.1,
          end: 0.0,
        ).chain(CurveTween(curve: Curves.elasticOut)),
        weight: 50,
      ),
    ]).animate(_walletController);

    _walletPosition = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).chain(CurveTween(curve: Curves.easeOutBack)).animate(_walletController);

    _textController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _textFade = Tween(
      begin: 0.0,
      end: 1.0,
    ).chain(CurveTween(curve: Curves.easeIn)).animate(_textController);

    _textScale = Tween(
      begin: 0.8,
      end: 1.0,
    ).chain(CurveTween(curve: Curves.easeOut)).animate(_textController);

    _confettiController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _walletController.forward().then((_) {
      _confettiController.forward();
      _textController.forward();
    });

    Future.delayed(const Duration(milliseconds: 3500), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => const HomeScreen(),
            transitionsBuilder: (_, anim, __, child) =>
                FadeTransition(opacity: anim, child: child),
            transitionDuration: const Duration(milliseconds: 500),
          ),
        );
      }
    });
  }

  static const List<Color> _confettiColors = [
    Color(0xFFFF4081),
    Color(0xFF40C4FF),
    Color(0xFFFFD740),
    Color(0xFF69F0AE),
    Color(0xFFFF6D00),
    Color(0xFFEA80FC),
  ];

  @override
  void dispose() {
    _walletController.dispose();
    _confettiController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fitHeight,
                alignment: Alignment.topCenter,
                image: AssetImage('assets/png/app_bg.png'),
              ),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF2A2410),
                  Color(0xFF1A1A1A),
                  Color(0xFF111111),
                ],
              ),
            ),
          ),
          AnimatedBuilder(
            animation: _confettiController,
            builder: (_, __) {
              return CustomPaint(
                size: Size(size.width, size.height),
                painter: ConfettiPainter(
                  particles: _particles,
                  progress: _confettiController.value,
                ),
              );
            },
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            left: 16,
            child: _CircleButton(
              icon: Icons.arrow_back_ios_new_rounded,
              onTap: () {},
            ),
          ),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                SlideTransition(
                  position: _walletPosition,
                  child: AnimatedBuilder(
                    animation: _walletController,
                    builder: (_, __) {
                      return Transform.rotate(
                        angle: _walletRotation.value,
                        child: Transform.scale(
                          scale: _walletScale.value,
                          child: const _WalletIcon(size: 120),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
                AnimatedBuilder(
                  animation: _textController,
                  builder: (_, __) => Opacity(
                    opacity: _textFade.value,
                    child: Transform.scale(
                      scale: _textScale.value,
                      child: Column(
                        children: [
                          const Text(
                            'blinkit',
                            style: TextStyle(
                              fontFamily: AppTextStyle.fontFamily,
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 1,
                            ),
                          ),
                          const Text(
                            'MONEY',
                            style: TextStyle(
                              fontFamily: AppTextStyle.fontFamily,
                              color: Colors.white,
                              fontSize: 52,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2,
                              height: 1.1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ConfettiParticle {
  final double x;
  final double y;
  final Color color;
  final double size;
  final double rotation;
  final bool isRect;

  ConfettiParticle({
    required this.x,
    required this.y,
    required this.color,
    required this.size,
    required this.rotation,
    required this.isRect,
  });
}

class ConfettiPainter extends CustomPainter {
  final List<ConfettiParticle> particles;
  final double progress;
  ConfettiPainter({required this.particles, required this.progress});
  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      final paint = Paint()..color = p.color.withOpacity(1 - progress * 0.3);
      final cx = p.x * size.width;
      final cy = (p.y + progress * 0.4) * size.height;

      canvas.save();
      canvas.translate(cx, cy);
      canvas.rotate(p.rotation + progress * math.pi);
      if (p.isRect) {
        canvas.drawRect(
          Rect.fromCenter(
            center: Offset.zero,
            width: p.size,
            height: p.size * 0.5,
          ),
          paint,
        );
      } else {
        canvas.drawCircle(Offset.zero, p.size / 2, paint);
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(ConfettiPainter old) => old.progress != progress;
}

class _WalletIcon extends StatelessWidget {
  final double size;
  const _WalletIcon({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size * 0.9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFD000), Color(0xFFF5A800), Color(0xFFD4860A)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF5A800).withOpacity(0.4),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: 8,
            left: 0,
            right: 0,
            child: Container(
              height: size * 0.22,
              decoration: BoxDecoration(
                color: const Color(0xFF2D5A1B),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(size * 0.18),
                  topRight: Radius.circular(size * 0.18),
                  bottomLeft: const Radius.circular(4),
                  bottomRight: const Radius.circular(4),
                ),
              ),
            ),
          ),
          Center(
            child: Text(
              '₹',
              style: TextStyle(
                fontFamily: AppTextStyle.fontFamily,
                color: Colors.white,
                fontSize: size * 0.42,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CircleButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}
