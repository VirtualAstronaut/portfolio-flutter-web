import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../components/back_button.dart';

/// Matrix rain effect page with falling characters
class MatrixEffectPage extends StatefulWidget {
  const MatrixEffectPage({super.key});

  @override
  State<MatrixEffectPage> createState() => _MatrixEffectPageState();
}

class _MatrixEffectPageState extends State<MatrixEffectPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Matrix rain background
          const Positioned.fill(child: MatrixRain()),
          // Content overlay
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'MATRIX RAIN',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF00FF00),
                    letterSpacing: 8,
                    shadows: [
                      Shadow(
                        color: const Color(0xFF00FF00).withValues(alpha: 0.8),
                        blurRadius: 20,
                      ),
                      Shadow(
                        color: const Color(0xFF00FF00).withValues(alpha: 0.5),
                        blurRadius: 40,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Wake up, Neo...',
                  style: TextStyle(
                    fontSize: 18,
                    color: const Color(0xFF00FF00).withValues(alpha: 0.7),
                    fontStyle: FontStyle.italic,
                  ),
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

/// Matrix rain animation using CustomPainter
class MatrixRain extends StatefulWidget {
  const MatrixRain({super.key});

  @override
  State<MatrixRain> createState() => _MatrixRainState();
}

class _MatrixRainState extends State<MatrixRain>
    with SingleTickerProviderStateMixin {
  late Timer _timer;
  final List<_RainColumn> _columns = [];
  final Random _random = Random();
  Size _size = Size.zero;

  static const String _characters = 'アイウエオカキクケコサシスセソタチツテト0123456789';
  static const double _fontSize = 16;
  static const double _columnWidth = 20;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 50), (_) {
      if (mounted) {
        setState(() {
          _updateColumns();
        });
      }
    });
  }

  void _initColumns() {
    _columns.clear();
    final columnCount = (_size.width / _columnWidth).ceil();
    for (int i = 0; i < columnCount; i++) {
      _columns.add(
        _RainColumn(
          x: i * _columnWidth,
          y: _random.nextDouble() * _size.height * -2,
          speed: 3 + _random.nextDouble() * 5,
          length: 10 + _random.nextInt(20),
        ),
      );
    }
  }

  void _updateColumns() {
    for (final column in _columns) {
      column.y += column.speed;
      if (column.y > _size.height + column.length * _fontSize) {
        column.y = _random.nextDouble() * _size.height * -1;
        column.speed = 3 + _random.nextDouble() * 5;
        column.length = 10 + _random.nextInt(20);
      }
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final newSize = Size(constraints.maxWidth, constraints.maxHeight);
        if (_size != newSize) {
          _size = newSize;
          _initColumns();
        }

        return CustomPaint(
          size: _size,
          painter: _MatrixPainter(
            columns: _columns,
            characters: _characters,
            fontSize: _fontSize,
            random: _random,
          ),
        );
      },
    );
  }
}

class _RainColumn {
  double x;
  double y;
  double speed;
  int length;

  _RainColumn({
    required this.x,
    required this.y,
    required this.speed,
    required this.length,
  });
}

class _MatrixPainter extends CustomPainter {
  final List<_RainColumn> columns;
  final String characters;
  final double fontSize;
  final Random random;

  _MatrixPainter({
    required this.columns,
    required this.characters,
    required this.fontSize,
    required this.random,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (final column in columns) {
      for (int i = 0; i < column.length; i++) {
        final charY = column.y - i * fontSize;
        if (charY < -fontSize || charY > size.height + fontSize) continue;

        final opacity = 1.0 - (i / column.length);
        final color = i == 0
            ? const Color(0xFFFFFFFF) // Lead character is white
            : Color.lerp(
                const Color(0xFF00FF00),
                const Color(0xFF003300),
                i / column.length,
              )!;

        final char = characters[random.nextInt(characters.length)];

        final textPainter = TextPainter(
          text: TextSpan(
            text: char,
            style: TextStyle(
              color: color.withValues(alpha: opacity * 0.9),
              fontSize: fontSize,
              fontFamily: 'JetBrains Mono',
              fontWeight: FontWeight.w500,
            ),
          ),
          textDirection: TextDirection.ltr,
        );

        textPainter.layout();
        textPainter.paint(canvas, Offset(column.x, charY));
      }
    }
  }

  @override
  bool shouldRepaint(covariant _MatrixPainter oldDelegate) => true;
}
