import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/portfolio_colors.dart';

class Particle3D {
  double x, y, z;
  double vx, vy, vz;
  double ox, oy, oz; // Original positions to drift back to

  Particle3D({
    required this.x,
    required this.y,
    required this.z,
    required this.vx,
    required this.vy,
    required this.vz,
  })  : ox = x,
        oy = y,
        oz = z;
}

class ThreeDParticleBg extends StatefulWidget {
  final Widget? child;
  const ThreeDParticleBg({super.key, this.child});

  @override
  State<ThreeDParticleBg> createState() => _ThreeDParticleBgState();
}

class _ThreeDParticleBgState extends State<ThreeDParticleBg>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Particle3D> _particles = [];
  final int _particleCount = 55;
  
  double _angleX = 0.002;
  double _angleY = 0.003;
  
  double _targetSpeedX = 0.002;
  double _targetSpeedY = 0.003;

  Offset _mousePos = Offset.zero;
  Offset _dragStart = Offset.zero;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _generateParticles();
    
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..addListener(() {
        setState(() {
          // Smoothly interpolate rotation speed
          _angleX += (_targetSpeedX - _angleX) * 0.05;
          _angleY += (_targetSpeedY - _angleY) * 0.05;
          
          // Apply automatic friction/drift back to standard speeds
          _targetSpeedX += (0.002 - _targetSpeedX) * 0.02;
          _targetSpeedY += (0.003 - _targetSpeedY) * 0.02;
        });
      });
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _generateParticles() {
    final random = math.Random();
    for (int i = 0; i < _particleCount; i++) {
      // Generate in a sphere or cylinder configuration
      final double theta = random.nextDouble() * 2 * math.pi;
      final double phi = math.acos(2 * random.nextDouble() - 1);
      final double r = 100 + random.nextDouble() * 250;

      final double x = r * math.sin(phi) * math.cos(theta);
      final double y = r * math.sin(phi) * math.sin(theta);
      final double z = r * math.cos(phi);

      _particles.add(Particle3D(
        x: x,
        y: y,
        z: z,
        vx: (random.nextDouble() - 0.5) * 0.4,
        vy: (random.nextDouble() - 0.5) * 0.4,
        vz: (random.nextDouble() - 0.5) * 0.4,
      ));
    }
  }

  void _onPointerMove(PointerEvent event) {
    _mousePos = event.localPosition;
    
    // Tilt the rotation velocity slightly based on cursor deviation from center
    final size = MediaQuery.of(context).size;
    final dx = (event.localPosition.dx - size.width / 2) / size.width;
    final dy = (event.localPosition.dy - size.height / 2) / size.height;
    
    _targetSpeedY = dx * 0.015;
    _targetSpeedX = -dy * 0.015;
  }

  void _onPanStart(DragStartDetails details) {
    _dragStart = details.localPosition;
    _isDragging = true;
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (!_isDragging) return;
    final dx = details.localPosition.dx - _dragStart.dx;
    final dy = details.localPosition.dy - _dragStart.dy;
    
    _targetSpeedY = dx * 0.0005;
    _targetSpeedX = -dy * 0.0005;
    
    _dragStart = details.localPosition;
  }

  void _onPanEnd(DragEndDetails details) {
    _isDragging = false;
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerHover: _onPointerMove,
      onPointerMove: _onPointerMove,
      child: GestureDetector(
        onPanStart: _onPanStart,
        onPanUpdate: _onPanUpdate,
        onPanEnd: _onPanEnd,
        child: Stack(
          children: [
            RepaintBoundary(
              child: CustomPaint(
                size: Size.infinite,
                painter: Particle3DPainter(
                  particles: _particles,
                  angleX: _angleX,
                  angleY: _angleY,
                  mousePos: _mousePos,
                ),
              ),
            ),
            if (widget.child != null) widget.child!,
          ],
        ),
      ),
    );
  }
}

class Particle3DPainter extends CustomPainter {
  final List<Particle3D> particles;
  final double angleX;
  final double angleY;
  final Offset mousePos;

  Particle3DPainter({
    required this.particles,
    required this.angleX,
    required this.angleY,
    required this.mousePos,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = PortfolioColors.neonCyan
      ..style = PaintingStyle.fill;

    final linePaint = Paint()
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    final double cosX = math.cos(angleX);
    final double sinX = math.sin(angleX);
    final double cosY = math.cos(angleY);
    final double sinY = math.sin(angleY);

    final List<Offset> projectedPoints = List.filled(particles.length, Offset.zero);
    final List<double> projectedScales = List.filled(particles.length, 0.0);
    final List<double> zCoords = List.filled(particles.length, 0.0);

    const double fov = 350.0; // Field of View (Distance parameter)

    // 1. Rotate, apply velocity drift, and project 3D points to 2D
    for (int i = 0; i < particles.length; i++) {
      final p = particles[i];

      // Add slight orbital drift
      p.x += p.vx;
      p.y += p.vy;
      p.z += p.vz;

      // Bound particles inside a virtual box
      const double bound = 300;
      if (p.x.abs() > bound) p.vx *= -1;
      if (p.y.abs() > bound) p.vy *= -1;
      if (p.z.abs() > bound) p.vz *= -1;

      // Rotate around X-axis
      double y1 = p.y * cosX - p.z * sinX;
      double z1 = p.y * sinX + p.z * cosX;

      // Rotate around Y-axis
      double x2 = p.x * cosY + z1 * sinY;
      double z2 = -p.x * sinY + z1 * cosY;

      p.x = x2;
      p.y = y1;
      p.z = z2;

      // Perspective Projection
      final double zDepth = z2;
      final double scale = fov / (fov + zDepth + 350); // Offset to avoid division by zero
      
      double projX = center.dx + x2 * scale * 1.5;
      double projY = center.dy + y1 * scale * 1.5;

      projectedPoints[i] = Offset(projX, projY);
      projectedScales[i] = scale;
      zCoords[i] = zDepth;
    }

    // 2. Draw connections (lines) between nodes that are close to each other
    for (int i = 0; i < particles.length; i++) {
      final p1 = projectedPoints[i];
      final z1 = zCoords[i];
      
      for (int j = i + 1; j < particles.length; j++) {
        final p2 = projectedPoints[j];
        final z2 = zCoords[j];
        
        // Calculate 3D distance between points to draw connections
        final dx = particles[i].x - particles[j].x;
        final dy = particles[i].y - particles[j].y;
        final dz = particles[i].z - particles[j].z;
        final distSq = dx * dx + dy * dy + dz * dz;

        if (distSq < 12100) {
          final dist3D = math.sqrt(distSq);
          // Calculate opacity based on distance and average depth
          final double distFactor = 1.0 - (dist3D / 110);
          final double avgZ = (z1 + z2) / 2.0;
          // Deeper links are more transparent
          final double depthFactor = ((avgZ + 300) / 600).clamp(0.05, 0.95);
          final double lineOpacity = distFactor * depthFactor * 0.22;

          linePaint.color = Color.lerp(
            PortfolioColors.neonIndigo,
            PortfolioColors.neonCyan,
            (avgZ + 300) / 600,
          )!.withOpacity(lineOpacity);

          canvas.drawLine(p1, p2, linePaint);
        }
      }
    }

    // 3. Draw particles (dots)
    for (int i = 0; i < particles.length; i++) {
      final p = projectedPoints[i];
      final scale = projectedScales[i];
      final z = zCoords[i];

      final double radius = (scale * 2.8).clamp(0.5, 6.0);
      final double opacity = ((z + 300) / 600).clamp(0.1, 0.95);

      // Lerp color: closer points are Cyan, farther points are Slate/Purple
      paint.color = Color.lerp(
        PortfolioColors.neonIndigo,
        PortfolioColors.neonCyan,
        (z + 300) / 600,
      )!.withOpacity(opacity);

      // Radial mouse repulsion force representation
      final double distToMouse = (p - mousePos).distance;
      if (distToMouse < 90) {
        // Draw a tiny secondary glow ring
        final glowPaint = Paint()
          ..color = PortfolioColors.neonCyan.withOpacity((1.0 - (distToMouse / 90)) * 0.15)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0;
        canvas.drawCircle(p, radius * 3.0 * (1.5 - (distToMouse / 90)), glowPaint);
      }

      canvas.drawCircle(p, radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant Particle3DPainter oldDelegate) {
    return true; // Continuously animate
  }
}
