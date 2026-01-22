import 'dart:math';
import 'package:flutter/material.dart';
import '../../components/back_button.dart';

/// Particles floating effect page
class ParticlesEffectPage extends StatefulWidget {
  const ParticlesEffectPage({super.key});

  @override
  State<ParticlesEffectPage> createState() => _ParticlesEffectPageState();
}

class _ParticlesEffectPageState extends State<ParticlesEffectPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_Particle> _particles = [];
  final Random _random = Random();
  Size _size = Size.zero;

  static const int _particleCount = 50;
  static const Color _particleColor = Color(0xFFA371F7);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  void _initParticles() {
    _particles.clear();
    for (int i = 0; i < _particleCount; i++) {
      _particles.add(
        _Particle(
          x: _random.nextDouble() * _size.width,
          y: _random.nextDouble() * _size.height,
          size: 2 + _random.nextDouble() * 4,
          speedX: (_random.nextDouble() - 0.5) * 0.5,
          speedY: (_random.nextDouble() - 0.5) * 0.5,
          opacity: 0.3 + _random.nextDouble() * 0.4,
          phase: _random.nextDouble() * 2 * pi,
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0015),
      body: Stack(
        children: [
          // Particles background
          LayoutBuilder(
            builder: (context, constraints) {
              final newSize = Size(constraints.maxWidth, constraints.maxHeight);
              if (_size != newSize) {
                _size = newSize;
                _initParticles();
              }

              return AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  _updateParticles();
                  return CustomPaint(
                    size: _size,
                    painter: _ParticlesPainter(
                      particles: _particles,
                      color: _particleColor,
                    ),
                  );
                },
              );
            },
          ),
          // Content overlay
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'PARTICLES',
                  style: TextStyle(
                    fontSize: 72,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 10,
                    shadows: [
                      Shadow(
                        color: _particleColor.withValues(alpha: 0.6),
                        blurRadius: 30,
                      ),
                      Shadow(
                        color: _particleColor.withValues(alpha: 0.4),
                        blurRadius: 60,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Floating in the void',
                  style: TextStyle(
                    fontSize: 18,
                    color: _particleColor.withValues(alpha: 0.8),
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 60),
                // Stats bar
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _particleColor.withValues(alpha: 0.3),
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '$_particleCount Particles  |  0 JavaScript  |  ∞ Flutter Magic',
                    style: TextStyle(
                      fontSize: 14,
                      color: _particleColor.withValues(alpha: 0.7),
                    ),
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

  void _updateParticles() {
    final time = DateTime.now().millisecondsSinceEpoch / 1000;
    for (final particle in _particles) {
      // Gentle floating motion using sine waves
      particle.x += particle.speedX + sin(time + particle.phase) * 0.3;
      particle.y += particle.speedY + cos(time + particle.phase) * 0.3;

      // Wrap around edges
      if (particle.x < 0) particle.x = _size.width;
      if (particle.x > _size.width) particle.x = 0;
      if (particle.y < 0) particle.y = _size.height;
      if (particle.y > _size.height) particle.y = 0;

      // Pulsing opacity
      particle.opacity = 0.3 + sin(time * 2 + particle.phase) * 0.2;
    }
  }
}

class _Particle {
  double x;
  double y;
  final double size;
  final double speedX;
  final double speedY;
  double opacity;
  final double phase;

  _Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.speedX,
    required this.speedY,
    required this.opacity,
    required this.phase,
  });
}

class _ParticlesPainter extends CustomPainter {
  final List<_Particle> particles;
  final Color color;

  _ParticlesPainter({required this.particles, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    for (final particle in particles) {
      final paint = Paint()
        ..color = color.withValues(alpha: particle.opacity)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);

      canvas.drawCircle(Offset(particle.x, particle.y), particle.size, paint);

      // Inner glow
      final glowPaint = Paint()
        ..color = color.withValues(alpha: particle.opacity * 0.5)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, particle.size * 2);

      canvas.drawCircle(
        Offset(particle.x, particle.y),
        particle.size * 1.5,
        glowPaint,
      );
    }

    // Draw connections between nearby particles
    final linePaint = Paint()
      ..color = color.withValues(alpha: 0.1)
      ..strokeWidth = 1;

    for (int i = 0; i < particles.length; i++) {
      for (int j = i + 1; j < particles.length; j++) {
        final dx = particles[i].x - particles[j].x;
        final dy = particles[i].y - particles[j].y;
        final distance = sqrt(dx * dx + dy * dy);

        if (distance < 100) {
          final opacity = (1 - distance / 100) * 0.2;
          linePaint.color = color.withValues(alpha: opacity);
          canvas.drawLine(
            Offset(particles[i].x, particles[i].y),
            Offset(particles[j].x, particles[j].y),
            linePaint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlesPainter oldDelegate) => true;
}
