import 'dart:math';
import 'package:flutter/material.dart';
import '../../components/back_button.dart';

/// Gradient wave effect page with animated color transitions
class GradientEffectPage extends StatefulWidget {
  const GradientEffectPage({super.key});

  @override
  State<GradientEffectPage> createState() => _GradientEffectPageState();
}

class _GradientEffectPageState extends State<GradientEffectPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  static const List<Color> _colors = [
    Color(0xFFFF6B6B), // Coral
    Color(0xFF4ECDC4), // Teal
    Color(0xFF45B7D1), // Sky blue
    Color(0xFF96CEB4), // Sage
    Color(0xFFDDA0DD), // Plum
    Color(0xFFFF6B6B), // Back to coral for smooth loop
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<Color> _getCurrentColors(double progress) {
    final index = (progress * (_colors.length - 1)).floor();
    final nextIndex = (index + 1) % _colors.length;
    final localProgress = (progress * (_colors.length - 1)) - index;

    final color1 = Color.lerp(
      _colors[index],
      _colors[nextIndex],
      localProgress,
    )!;
    final color2 = Color.lerp(
      _colors[(index + 2) % _colors.length],
      _colors[(index + 3) % _colors.length],
      localProgress,
    )!;
    final color3 = Color.lerp(
      _colors[(index + 4) % _colors.length],
      _colors[(index + 5) % _colors.length],
      localProgress,
    )!;

    return [color1, color2, color3];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final colors = _getCurrentColors(_controller.value);
          final angle = _controller.value * 2 * pi;

          return Stack(
            children: [
              // Animated gradient background
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment(cos(angle), sin(angle)),
                    end: Alignment(-cos(angle), -sin(angle)),
                    colors: colors,
                  ),
                ),
              ),
              // Mesh gradient overlay for more complexity
              CustomPaint(
                size: MediaQuery.of(context).size,
                painter: _WavePainter(
                  progress: _controller.value,
                  colors: colors,
                ),
              ),
              // Content
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'GRADIENT',
                      style: TextStyle(
                        fontSize: 80,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 15,
                        shadows: [
                          Shadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 20,
                          ),
                        ],
                      ),
                    ),
                    Text(
                      'WAVE',
                      style: TextStyle(
                        fontSize: 60,
                        fontWeight: FontWeight.w300,
                        color: Colors.white.withValues(alpha: 0.9),
                        letterSpacing: 20,
                        shadows: [
                          Shadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 20,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 60),
                    // Color pills
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (final color in colors) _ColorPill(color: color),
                      ],
                    ),
                  ],
                ),
              ),
              // Back button
              const Positioned(
                top: 40,
                left: 40,
                child: TerminalBackButton(customRoute: '/lab', label: '< back'),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ColorPill extends StatelessWidget {
  final Color color;

  const _ColorPill({required this.color});

  String _colorToHex(Color color) {
    return '#${color.toARGB32().toRadixString(16).substring(2).toUpperCase()}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: color.withValues(alpha: 0.5), blurRadius: 8),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            _colorToHex(color),
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.9),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  final double progress;
  final List<Color> colors;

  _WavePainter({required this.progress, required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Draw multiple wave layers
    for (int i = 0; i < 3; i++) {
      final path = Path();
      final waveHeight = 50.0 + i * 20;
      final phase = progress * 2 * pi + i * pi / 3;
      final yOffset = size.height * (0.6 + i * 0.1);

      path.moveTo(0, size.height);

      for (double x = 0; x <= size.width; x += 10) {
        final y =
            yOffset +
            sin((x / size.width * 4 * pi) + phase) * waveHeight +
            sin((x / size.width * 2 * pi) + phase * 1.5) * waveHeight * 0.5;
        path.lineTo(x, y);
      }

      path.lineTo(size.width, size.height);
      path.close();

      paint.color = colors[i % colors.length].withValues(
        alpha: 0.15 - i * 0.03,
      );
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) =>
      oldDelegate.progress != progress;
}
