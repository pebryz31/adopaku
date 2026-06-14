import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import 'welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _controller.forward();

    Future.delayed(const Duration(seconds: 2, milliseconds: 500), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => const WelcomeScreen(),
            transitionsBuilder: (_, anim, __, child) =>
                FadeTransition(opacity: anim, child: child),
            transitionDuration: const Duration(milliseconds: 500),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topLeft,
            radius: 1.5,
            colors: [
              Color(0xFFD6E8DD),
              Color(0xFFFDF8EE),
              Color(0xFFFDF8EE),
            ],
            stops: [0.0, 0.4, 1.0],
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Paw + House Logo
                  _AdopakuLogo(size: 100),
                  const SizedBox(height: 20),
                  Text(
                    'Adopaku',
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Ketemu Kucing Idamanmu',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColors.textMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AdopakuLogo extends StatelessWidget {
  final double size;
  const _AdopakuLogo({required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _PawLogoPainter(),
      ),
    );
  }
}

class _PawLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.fill;

    final cx = size.width / 2;
    final cy = size.height / 2;

    // Main paw pad (large oval)
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, cy + size.height * 0.12),
        width: size.width * 0.62,
        height: size.height * 0.52,
      ),
      paint,
    );

    // Top center toe
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, cy - size.height * 0.30),
        width: size.width * 0.22,
        height: size.height * 0.28,
      ),
      paint,
    );

    // Top left toe
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx - size.width * 0.24, cy - size.height * 0.22),
        width: size.width * 0.19,
        height: size.height * 0.25,
      ),
      paint,
    );

    // Top right toe
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx + size.width * 0.24, cy - size.height * 0.22),
        width: size.width * 0.19,
        height: size.height * 0.25,
      ),
      paint,
    );

    // House cutout inside paw
    final housePaint = Paint()
      ..color = AppColors.background
      ..style = PaintingStyle.fill;

    // House body
    final houseLeft = cx - size.width * 0.17;
    final houseRight = cx + size.width * 0.17;
    final houseTop = cy + size.height * 0.04;
    final houseBottom = cy + size.height * 0.32;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(houseLeft, houseTop, houseRight, houseBottom),
        const Radius.circular(3),
      ),
      housePaint,
    );

    // House roof (triangle)
    final roofPath = Path();
    roofPath.moveTo(cx, cy - size.height * 0.08);
    roofPath.lineTo(houseLeft - size.width * 0.04, houseTop + size.height * 0.01);
    roofPath.lineTo(houseRight + size.width * 0.04, houseTop + size.height * 0.01);
    roofPath.close();
    canvas.drawPath(roofPath, housePaint);

    // Door cutout (draw primary color back)
    final doorPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.fill;
    final doorW = size.width * 0.09;
    final doorH = size.height * 0.14;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cx, houseBottom - doorH / 2),
          width: doorW,
          height: doorH,
        ),
        const Radius.circular(3),
      ),
      doorPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
