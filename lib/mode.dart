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
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),
      home: const SpotifyChooseModeScreen(),
    );
  }
}

class SpotifyChooseModeScreen extends StatefulWidget {
  const SpotifyChooseModeScreen({super.key});

  @override
  State<SpotifyChooseModeScreen> createState() =>
      _SpotifyChooseModeScreenState();
}

class _SpotifyChooseModeScreenState extends State<SpotifyChooseModeScreen> {
  int _selectedMode = 1;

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
              height: screenHeight * 0.75,
              child: Image.asset(
                'assets/dualipa.png',
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: screenHeight * 0.75,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.0, 0.4, 1.0],
                    colors: [
                      Colors.transparent,
                      const Color(0xFF121212).withOpacity(0.2),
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
              child: Row(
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
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(28, 0, 28, 44),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Choose Mode',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _ModeOption(
                          icon: Icons.nightlight_round,
                          label: 'Dark Mode',
                          isSelected: _selectedMode == 0,
                          onTap: () => setState(() => _selectedMode = 0),
                        ),
                        const SizedBox(width: 32),
                        _ModeOption(
                          icon: Icons.wb_sunny_outlined,
                          label: 'Light Mode',
                          isSelected: _selectedMode == 1,
                          onTap: () => setState(() => _selectedMode = 1),
                        ),
                      ],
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
                          'Continue',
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

class _ModeOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ModeOption({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? const Color(0xFF2A2A2A) : Colors.transparent,
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF1DB954)
                    : Colors.white.withOpacity(0.25),
                width: isSelected ? 2.5 : 1.5,
              ),
            ),
            child: Icon(
              icon,
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.6),
              size: 28,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: TextStyle(
              color:
                  isSelected ? Colors.white : Colors.white.withOpacity(0.55),
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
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