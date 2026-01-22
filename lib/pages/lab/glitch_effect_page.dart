import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../constants/theme.dart';
import '../../components/back_button.dart';

/// Glitch effect page with cyberpunk text distortion
class GlitchEffectPage extends StatefulWidget {
  const GlitchEffectPage({super.key});

  @override
  State<GlitchEffectPage> createState() => _GlitchEffectPageState();
}

class _GlitchEffectPageState extends State<GlitchEffectPage>
    with SingleTickerProviderStateMixin {
  late Timer _glitchTimer;
  bool _isGlitching = false;
  double _offsetX = 0;
  double _offsetY = 0;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _startGlitchEffect();
  }

  void _startGlitchEffect() {
    _glitchTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (mounted) {
        setState(() {
          // Random glitch chance
          _isGlitching = _random.nextDouble() < 0.3;
          if (_isGlitching) {
            _offsetX = (_random.nextDouble() - 0.5) * 10;
            _offsetY = (_random.nextDouble() - 0.5) * 5;
          } else {
            _offsetX = 0;
            _offsetY = 0;
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _glitchTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: Stack(
        children: [
          // Scanlines overlay
          const Positioned.fill(child: _Scanlines()),
          // Main content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Glitch text
                Stack(
                  children: [
                    // Red layer (offset left)
                    if (_isGlitching)
                      Transform.translate(
                        offset: Offset(-3 + _offsetX, _offsetY),
                        child: Text(
                          'GLITCH',
                          style: TextStyle(
                            fontSize: 100,
                            fontWeight: FontWeight.bold,
                            color: Colors.red.withValues(alpha: 0.8),
                            letterSpacing: 15,
                          ),
                        ),
                      ),
                    // Cyan layer (offset right)
                    if (_isGlitching)
                      Transform.translate(
                        offset: Offset(3 + _offsetX, -_offsetY),
                        child: Text(
                          'GLITCH',
                          style: TextStyle(
                            fontSize: 100,
                            fontWeight: FontWeight.bold,
                            color: Colors.cyan.withValues(alpha: 0.8),
                            letterSpacing: 15,
                          ),
                        ),
                      ),
                    // Main white text
                    Transform.translate(
                      offset: Offset(
                        _isGlitching ? _offsetX : 0,
                        _isGlitching ? _offsetY : 0,
                      ),
                      child: const Text(
                        'GLITCH',
                        style: TextStyle(
                          fontSize: 100,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 15,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Subtitle
                _GlitchText(
                  text: 'SYSTEM_ERROR://AESTHETIC',
                  isGlitching: _isGlitching,
                  color: AppColors.accentRed,
                ),
                const SizedBox(height: 60),
                // Stats
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _StatBox(
                      label: 'ERRORS',
                      value: _random.nextInt(999).toString().padLeft(3, '0'),
                    ),
                    const SizedBox(width: 40),
                    _StatBox(
                      label: 'CORRUPT',
                      value:
                          '${(_random.nextDouble() * 100).toStringAsFixed(1)}%',
                    ),
                    const SizedBox(width: 40),
                    const _StatBox(
                      label: 'STATUS',
                      value: 'UNSTABLE',
                      valueColor: AppColors.accentRed,
                    ),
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
      ),
    );
  }
}

class _GlitchText extends StatelessWidget {
  final String text;
  final bool isGlitching;
  final Color color;

  const _GlitchText({
    required this.text,
    required this.isGlitching,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    if (!isGlitching) {
      return Text(
        text,
        style: TextStyle(fontSize: 18, color: color, letterSpacing: 4),
      );
    }

    // Scramble some characters when glitching
    final random = Random();
    final chars = text.split('');
    for (int i = 0; i < chars.length; i++) {
      if (random.nextDouble() < 0.2) {
        chars[i] = String.fromCharCode(33 + random.nextInt(94));
      }
    }

    return Text(
      chars.join(),
      style: TextStyle(fontSize: 18, color: color, letterSpacing: 4),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _StatBox({required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.dimText,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: valueColor ?? AppColors.primaryText,
          ),
        ),
      ],
    );
  }
}

class _Scanlines extends StatelessWidget {
  const _Scanlines();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _ScanlinesPainter());
  }
}

class _ScanlinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withValues(alpha: 0.1)
      ..strokeWidth = 1;

    for (double y = 0; y < size.height; y += 4) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
