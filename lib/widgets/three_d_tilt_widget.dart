import 'dart:typed_data';
import 'package:flutter/material.dart';

class ThreeDTiltWidget extends StatefulWidget {
  final Widget child;
  final double maxTiltAngle; // Max tilt in radians
  final double perspective; // Perspective value (usually around 0.001 - 0.002)

  const ThreeDTiltWidget({
    super.key,
    required this.child,
    this.maxTiltAngle = 0.15, // Approx 8.5 degrees
    this.perspective = 0.0015,
  });

  @override
  State<ThreeDTiltWidget> createState() => _ThreeDTiltWidgetState();
}

class _ThreeDTiltWidgetState extends State<ThreeDTiltWidget> {
  double _pitch = 0.0;
  double _yaw = 0.0;
  double _glossX = 0.0;
  double _glossY = 0.0;
  bool _isHovered = false;

  void _onPointerMove(PointerEvent event, BoxConstraints constraints) {
    final width = constraints.maxWidth;
    final height = constraints.maxHeight;

    if (width == 0 || height == 0) return;

    // Calculate relative cursor position from -0.5 to 0.5
    final relativeX = (event.localPosition.dx / width) - 0.5;
    final relativeY = (event.localPosition.dy / height) - 0.5;

    setState(() {
      _isHovered = true;
      // Rotation around Y axis (horizontal rotation) comes from X movement
      _yaw = relativeX * widget.maxTiltAngle * 2;
      // Rotation around X axis (vertical rotation) comes from Y movement
      _pitch = -relativeY * widget.maxTiltAngle * 2;

      // Gloss coordinates for reflection overlay (range 0 to 1)
      _glossX = event.localPosition.dx / width;
      _glossY = event.localPosition.dy / height;
    });
  }

  void _onPointerExit() {
    setState(() {
      _isHovered = false;
      _pitch = 0.0;
      _yaw = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return MouseRegion(
          onHover: (event) => _onPointerMove(event, constraints),
          onExit: (_) => _onPointerExit(),
          child: AnimatedRotation3D(
            pitch: _pitch,
            yaw: _yaw,
            perspective: widget.perspective,
            isHovered: _isHovered,
            child: Stack(
              fit: StackFit.passthrough,
              children: [
                widget.child,
                // Sliding Gloss Overlay
                if (_isHovered)
                  PositionNotifier(
                    x: _glossX,
                    y: _glossY,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class AnimatedRotation3D extends StatelessWidget {
  final Widget child;
  final double pitch;
  final double yaw;
  final double perspective;
  final bool isHovered;

  const AnimatedRotation3D({
    super.key,
    required this.child,
    required this.pitch,
    required this.yaw,
    required this.perspective,
    required this.isHovered,
  });

  @override
  Widget build(BuildContext context) {
    // We animate the transform matrix values directly
    return TweenAnimationBuilder<Matrix4>(
      duration: Duration(milliseconds: isHovered ? 100 : 250),
      curve: Curves.easeOutCubic,
      tween: Matrix4Tween(
        begin: Matrix4.identity(),
        end: Matrix4.identity()
          ..setEntry(3, 2, perspective)
          ..rotateX(pitch)
          ..rotateY(yaw),
      ),
      builder: (context, matrix, child) {
        return Transform(
          transform: matrix,
          alignment: FractionalOffset.center,
          child: child,
        );
      },
      child: child,
    );
  }
}

class PositionNotifier extends StatelessWidget {
  final double x;
  final double y;

  const PositionNotifier({
    super.key,
    required this.x,
    required this.y,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: RadialGradient(
              center: Alignment(x * 2 - 1, y * 2 - 1),
              radius: 0.9,
              colors: [
                Colors.white.withOpacity(0.13),
                Colors.white.withOpacity(0.0),
              ],
              stops: const [0.0, 1.0],
            ),
          ),
        ),
      ),
    );
  }
}

// Custom Tween to animate Matrix4 changes smoothly
class Matrix4Tween extends Tween<Matrix4> {
  Matrix4Tween({super.begin, super.end});

  @override
  Matrix4 lerp(double t) {
    final Matrix4 beginVal = begin ?? Matrix4.identity();
    final Matrix4 endVal = end ?? Matrix4.identity();

    final Float64List beginStorage = beginVal.storage;
    final Float64List endStorage = endVal.storage;

    final Float64List lerpedStorage = Float64List(16);
    for (int i = 0; i < 16; i++) {
      lerpedStorage[i] = beginStorage[i] + (endStorage[i] - beginStorage[i]) * t;
    }
    return Matrix4.fromFloat64List(lerpedStorage);
  }
}
