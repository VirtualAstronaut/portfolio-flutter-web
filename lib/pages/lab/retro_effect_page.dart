import 'dart:async';
import 'package:flutter/material.dart';
import '../../components/back_button.dart';

/// Retro CRT monitor effect page
class RetroEffectPage extends StatefulWidget {
  const RetroEffectPage({super.key});

  @override
  State<RetroEffectPage> createState() => _RetroEffectPageState();
}

class _RetroEffectPageState extends State<RetroEffectPage> {
  static const Color _amberColor = Color(0xFFFFB000);

  int _bootLine = 0;
  bool _showCursor = true;
  Timer? _bootTimer;
  Timer? _cursorTimer;

  final List<String> _bootSequence = [
    '╔══════════════════════════════════════╗',
    '║    SUJAL OS v1.0                     ║',
    '║    (C) 2024 ABHANI SYSTEMS           ║',
    '║                                      ║',
    '║    > Memory: 640K OK                 ║',
    '║    > Display: CRT AMBER              ║',
    '║    > Status: READY                   ║',
    '╚══════════════════════════════════════╝',
    '',
    'C:\\> _',
  ];

  @override
  void initState() {
    super.initState();
    _startBootSequence();
    _startCursorBlink();
  }

  void _startBootSequence() {
    _bootTimer = Timer.periodic(const Duration(milliseconds: 200), (timer) {
      if (mounted && _bootLine < _bootSequence.length - 1) {
        setState(() {
          _bootLine++;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _startCursorBlink() {
    _cursorTimer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      if (mounted) {
        setState(() {
          _showCursor = !_showCursor;
        });
      }
    });
  }

  @override
  void dispose() {
    _bootTimer?.cancel();
    _cursorTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      body: Stack(
        children: [
          Center(
            child: Container(
              margin: const EdgeInsets.all(40),
              constraints: const BoxConstraints(maxWidth: 600),
              child: AspectRatio(
                aspectRatio: 4 / 3,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2A2A),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: const Color(0xFF3A3A3A),
                      width: 8,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.5),
                        blurRadius: 30,
                        offset: const Offset(0, 15),
                      ),
                      BoxShadow(
                        color: _amberColor.withValues(alpha: 0.1),
                        blurRadius: 60,
                        spreadRadius: 10,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      children: [
                        // Screen background
                        Container(color: const Color(0xFF0A0A08)),
                        // CRT content
                        Padding(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              for (
                                int i = 0;
                                i <= _bootLine && i < _bootSequence.length;
                                i++
                              )
                                _buildBootLine(
                                  _bootSequence[i],
                                  i == _bootLine,
                                ),
                            ],
                          ),
                        ),
                        // CRT overlay effects
                        const Positioned.fill(child: _CRTOverlay()),
                        // Curvature vignette
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: RadialGradient(
                                center: Alignment.center,
                                radius: 1.2,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.3),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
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

  Widget _buildBootLine(String text, bool isCurrentLine) {
    String displayText = text;

    // Replace underscore with blinking cursor on last line
    if (isCurrentLine && text.endsWith('_')) {
      displayText = text.substring(0, text.length - 1);
      if (_showCursor) {
        displayText += '█';
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Text(
        displayText,
        style: TextStyle(
          fontFamily: 'JetBrains Mono',
          fontSize: 14,
          color: _amberColor,
          shadows: [
            Shadow(color: _amberColor.withValues(alpha: 0.8), blurRadius: 8),
          ],
        ),
      ),
    );
  }
}

class _CRTOverlay extends StatelessWidget {
  const _CRTOverlay();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _CRTOverlayPainter());
  }
}

class _CRTOverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Scanlines
    final scanlinePaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.15)
      ..strokeWidth = 1;

    for (double y = 0; y < size.height; y += 3) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), scanlinePaint);
    }

    // RGB pixel effect (subtle)
    final pixelPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.02)
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += 3) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), pixelPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
