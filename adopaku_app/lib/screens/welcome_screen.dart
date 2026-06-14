import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../widgets/adopaku_logo.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Background gradient (green top, cream bottom)
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.center,
                colors: [
                  Color(0xFFD6E8DD),
                  Color(0xFFFDF8EE),
                ],
              ),
            ),
          ),

          // White bottom card with curved top
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              height: size.height * 0.42,
              decoration: const BoxDecoration(
                color: Color(0xFFFDF8EE),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
            ),
          ),

          // Illustration (woman holding cat) - placeholder
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SizedBox(
              height: size.height * 0.62,
              child: Center(
                child: _WomanCatIllustration(size: size),
              ),
            ),
          ),

          // Bottom content
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(
                left: 28,
                right: 28,
                bottom: MediaQuery.of(context).padding.bottom + 32,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo + App name
                  AdopakuLogo(size: 60),
                  const SizedBox(height: 8),
                  Text(
                    'Adopaku',
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Ketemu Kucing Idamanmu',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: AppColors.textMedium,
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Mulai Sekarang button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SignUpScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Mulai Sekarang',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Sudah punya akun? Login
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Sudah punya akun? ',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: AppColors.textMedium,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginScreen(),
                            ),
                          );
                        },
                        child: Text(
                          'Login',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Social login
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'atau masuk dengan',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: AppColors.textMedium,
                        ),
                      ),
                      const SizedBox(width: 12),
                      _SocialButton(
                        color: AppColors.facebook,
                        icon: Icons.facebook,
                        onTap: () {},
                      ),
                      const SizedBox(width: 8),
                      _SocialButton(
                        color: Colors.white,
                        iconWidget: const _GoogleIcon(),
                        onTap: () {},
                      ),
                    ],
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

class _SocialButton extends StatelessWidget {
  final Color color;
  final IconData? icon;
  final Widget? iconWidget;
  final VoidCallback onTap;

  const _SocialButton({
    required this.color,
    this.icon,
    this.iconWidget,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFDDDDDD)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: iconWidget ??
              Icon(icon, color: Colors.white, size: 22),
        ),
      ),
    );
  }
}

class _GoogleIcon extends StatelessWidget {
  const _GoogleIcon();

  @override
  Widget build(BuildContext context) {
    return const Text(
      'G',
      style: TextStyle(
        color: Color(0xFFDB4437),
        fontWeight: FontWeight.bold,
        fontSize: 18,
      ),
    );
  }
}

class _WomanCatIllustration extends StatelessWidget {
  final Size size;
  const _WomanCatIllustration({required this.size});

  @override
  Widget build(BuildContext context) {
    // Placeholder illustration - in production, replace with actual image asset
    return CustomPaint(
      size: Size(size.width * 0.7, size.height * 0.55),
      painter: _IllustrationPainter(),
    );
  }
}

class _IllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final cx = size.width / 2;

    // Body (simplified silhouette as placeholder)
    // Woman body
    paint.color = const Color(0xFFE91E63).withOpacity(0.85); // red shirt
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx - 10, size.height * 0.55),
        width: size.width * 0.38,
        height: size.height * 0.38,
      ),
      paint,
    );

    // Head
    paint.color = const Color(0xFFFFCC80);
    canvas.drawCircle(
      Offset(cx - 10, size.height * 0.28),
      size.width * 0.12,
      paint,
    );

    // Hair
    paint.color = const Color(0xFF4E2700);
    final hairPath = Path();
    hairPath.addOval(Rect.fromCenter(
      center: Offset(cx - 10, size.height * 0.25),
      width: size.width * 0.28,
      height: size.height * 0.22,
    ));
    canvas.drawPath(hairPath, paint);

    // Arm raised holding cat
    paint.color = const Color(0xFFFFCC80);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx + size.width * 0.18, size.height * 0.38),
        width: size.width * 0.12,
        height: size.height * 0.22,
      ),
      paint,
    );

    // Cat (simple)
    paint.color = const Color(0xFF212121);
    canvas.drawCircle(
      Offset(cx + size.width * 0.24, size.height * 0.22),
      size.width * 0.09,
      paint,
    );
    // Cat ears
    final earPath = Path();
    earPath.moveTo(cx + size.width * 0.17, size.height * 0.15);
    earPath.lineTo(cx + size.width * 0.13, size.height * 0.07);
    earPath.lineTo(cx + size.width * 0.21, size.height * 0.12);
    earPath.close();
    canvas.drawPath(earPath, paint);

    final earPath2 = Path();
    earPath2.moveTo(cx + size.width * 0.31, size.height * 0.15);
    earPath2.lineTo(cx + size.width * 0.35, size.height * 0.07);
    earPath2.lineTo(cx + size.width * 0.27, size.height * 0.12);
    earPath2.close();
    canvas.drawPath(earPath2, paint);

    // Cat eyes (white)
    paint.color = Colors.white;
    canvas.drawCircle(
      Offset(cx + size.width * 0.20, size.height * 0.21),
      size.width * 0.025,
      paint,
    );
    canvas.drawCircle(
      Offset(cx + size.width * 0.28, size.height * 0.21),
      size.width * 0.025,
      paint,
    );

    // Cat collar (yellow)
    paint.color = const Color(0xFFFFC107);
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(cx + size.width * 0.24, size.height * 0.22),
        width: size.width * 0.18,
        height: size.height * 0.10,
      ),
      0.3,
      2.5,
      false,
      Paint()
        ..color = const Color(0xFFFFC107)
        ..strokeWidth = 4
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
