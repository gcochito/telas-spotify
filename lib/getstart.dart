import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spotify',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Circular',
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),
      home: const SpotifyOnboardingScreen(),
    );
  }
}

class SpotifyOnboardingScreen extends StatelessWidget {
  const SpotifyOnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SizedBox(
        width: screenWidth,
        height: screenHeight,
        child: Stack(
          children: [
            
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: screenHeight * 0.65,
              child: Image.asset(
                'assets/ariana.png',
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),

            
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: screenHeight * 0.65,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.0, 0.45, 1.0],
                    colors: [
                      Colors.transparent,
                      const Color(0xFF121212).withOpacity(0.3),
                      const Color(0xFF121212),
                    ],
                  ),
                ),
              ),
            ),

            
            Positioned(
              top: 52,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      
                      _SpotifyIcon(size: 36),
                      const SizedBox(width: 8),
                      const Text(
                        'Spotify',
                        style: TextStyle(
                          color: Color(0xFF1DB954),
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(28, 0, 28, 48),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Enjoy Listening\nTo Music',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        height: 1.25,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sagittis enim purus sed phasellus. Cursus ornare id scelerisque aliquam.',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 13.5,
                        fontWeight: FontWeight.w400,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 36),
                    
                    SizedBox(
                      width: double.infinity,
                      height: 58,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1DB954),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        child: const Text(
                          'Get Started',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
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
}


class _SpotifyIcon extends StatelessWidget {
  final double size;
  const _SpotifyIcon({required this.size});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _SpotifyIconPainter(),
    );
  }
}

class _SpotifyIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final greenPaint = Paint()
      ..color = const Color(0xFF1DB954)
      ..style = PaintingStyle.fill;

    final blackPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.07
      ..strokeCap = StrokeCap.round;

    
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width / 2,
      greenPaint,
    );


    final cx = size.width * 0.38;
    final cy = size.height * 0.52;

    
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(cx, cy),
        width: size.width * 0.38,
        height: size.height * 0.28,
      ),
      -0.85,
      1.6,
      false,
      blackPaint..strokeWidth = size.width * 0.065,
    );


    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(cx, cy),
        width: size.width * 0.62,
        height: size.height * 0.46,
      ),
      -0.82,
      1.55,
      false,
      blackPaint..strokeWidth = size.width * 0.065,
    );

    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(cx, cy),
        width: size.width * 0.85,
        height: size.height * 0.64,
      ),
      -0.78,
      1.5,
      false,
      blackPaint..strokeWidth = size.width * 0.065,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}