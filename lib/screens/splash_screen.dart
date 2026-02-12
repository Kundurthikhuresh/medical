import 'package:flutter/material.dart';
import 'login_screen.dart';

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

  void _initializeAnimations() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack),
      ),
    );

    _controller.forward();
  }

  void _navigateToLogin() {
    // Navigate to login screen after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _navigateToLogin();
  }

  @override
  void reassemble() {
    super.reassemble();
    // Reset animations and navigation on hot reload
    _controller.reset();
    _controller.forward();
    _navigateToLogin();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildLogo() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo Container
            Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFF1E88E5), // Darker blue
                    const Color(0xFF4DD0E1), // Lighter teal
                  ],
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Curved C-shaped elements
                  CustomPaint(
                    size: const Size(180, 180),
                    painter: CurvedElementsPainter(),
                  ),
                  // Medical cross
                  Container(
                    width: 50,
                    height: 50,
                    decoration: const BoxDecoration(
                      color: Color(0xFF26A69A), // Teal/turquoise
                      shape: BoxShape.rectangle,
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Vertical bar
                        Container(
                          width: 12,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        // Horizontal bar
                        Container(
                          width: 50,
                          height: 12,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            // MedicalLogo Text
            const Text(
              'MedicalLogo',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2), // Bold blue
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            // Tagline
            Text(
              'tagline goes here',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: _buildLogo(),
      ),
    );
  }
}

// Custom painter for the curved C-shaped elements
class CurvedElementsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 15;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Left curved C (embracing from left)
    final leftPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;

    final leftPath = Path()
      ..addArc(
        rect,
        2.35, // Start angle (135 degrees)
        2.35, // Arc length (135 degrees)
      );

    final leftGradient = SweepGradient(
      center: Alignment.center,
      startAngle: 2.35,
      endAngle: 4.7,
      colors: [
        const Color(0xFF1565C0), // Darker blue at outer end
        const Color(0xFF26A69A), // Lighter teal at inner curve
      ],
    );

    leftPaint.shader = leftGradient.createShader(rect);

    canvas.drawPath(leftPath, leftPaint);

    // Right curved C (embracing from right)
    final rightPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;

    final rightPath = Path()
      ..addArc(
        rect,
        0.79, // Start angle (45 degrees)
        2.35, // Arc length (135 degrees)
      );

    final rightGradient = SweepGradient(
      center: Alignment.center,
      startAngle: 0.79,
      endAngle: 3.14,
      colors: [
        const Color(0xFF1565C0), // Darker blue at outer end
        const Color(0xFF26A69A), // Lighter teal at inner curve
      ],
    );

    rightPaint.shader = rightGradient.createShader(rect);

    canvas.drawPath(rightPath, rightPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

