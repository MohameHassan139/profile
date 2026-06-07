import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/portfolio_colors.dart';

class Tag3D {
  final String text;
  double x, y, z;
  double projX = 0;
  double projY = 0;
  double scale = 0;

  Tag3D({required this.text, required this.x, required this.y, required this.z});
}

class ThreeDTagCloud extends StatefulWidget {
  final List<String> tags;
  final double radius;

  const ThreeDTagCloud({
    super.key,
    required this.tags,
    this.radius = 160.0,
  });

  @override
  State<ThreeDTagCloud> createState() => _ThreeDTagCloudState();
}

class _ThreeDTagCloudState extends State<ThreeDTagCloud>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Tag3D> _tags3d = [];
  
  double _rotationX = 0.003;
  double _rotationY = 0.004;
  
  double _targetRotX = 0.003;
  double _targetRotY = 0.004;

  Offset _dragStart = Offset.zero;
  bool _isDragging = false;
  String? _hoveredTag;

  @override
  void initState() {
    super.initState();
    _initTags();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..addListener(() {
        if (_hoveredTag == null || _isDragging) {
          _rotateTags();
        }
      });
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _initTags() {
    final int count = widget.tags.length;
    final double radius = widget.radius;

    // Fibonacci sphere distribution for even spacing in 3D
    for (int i = 0; i < count; i++) {
      final double phi = math.acos(1 - 2 * (i + 0.5) / count);
      final double theta = math.pi * (1 + math.sqrt(5)) * i;

      final double x = radius * math.sin(phi) * math.cos(theta);
      final double y = radius * math.sin(phi) * math.sin(theta);
      final double z = radius * math.cos(phi);

      _tags3d.add(Tag3D(text: widget.tags[i], x: x, y: y, z: z));
    }
    _projectTags();
  }

  void _rotateTags() {
    // Smoothly transition speeds
    _rotationX += (_targetRotX - _rotationX) * 0.05;
    _rotationY += (_targetRotY - _rotationY) * 0.05;

    // Apply friction to drag speeds so it returns to normal rotation
    if (!_isDragging) {
      _targetRotX += (0.003 - _targetRotX) * 0.02;
      _targetRotY += (0.004 - _targetRotY) * 0.02;
    }

    final double cosX = math.cos(_rotationX);
    final double sinX = math.sin(_rotationX);
    final double cosY = math.cos(_rotationY);
    final double sinY = math.sin(_rotationY);

    for (var tag in _tags3d) {
      // Rotate around X-axis
      final double y1 = tag.y * cosX - tag.z * sinX;
      final double z1 = tag.y * sinX + tag.z * cosX;

      // Rotate around Y-axis
      final double x2 = tag.x * cosY + z1 * sinY;
      final double z2 = -tag.x * sinY + z1 * cosY;

      tag.x = x2;
      tag.y = y1;
      tag.z = z2;
    }

    _projectTags();
    setState(() {});
  }

  void _projectTags() {
    final double radius = widget.radius;
    final double fov = radius * 2.0;

    for (var tag in _tags3d) {
      // Perspective scale calculation
      tag.scale = fov / (fov + tag.z + radius);
      
      // Project to 2D
      tag.projX = tag.x * tag.scale;
      tag.projY = tag.y * tag.scale;
    }
  }

  void _onPanStart(DragStartDetails details) {
    _dragStart = details.localPosition;
    _isDragging = true;
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (!_isDragging) return;
    final dx = details.localPosition.dx - _dragStart.dx;
    final dy = details.localPosition.dy - _dragStart.dy;

    // Adjust rotation speed depending on drag delta
    _targetRotY = dx * 0.001;
    _targetRotX = -dy * 0.001;

    _dragStart = details.localPosition;
    _rotateTags();
  }

  void _onPanEnd(DragEndDetails details) {
    _isDragging = false;
  }

  @override
  Widget build(BuildContext context) {
    // Sort tags by depth so back tags are rendered first (z-buffering style)
    final sortedTags = List<Tag3D>.from(_tags3d)
      ..sort((a, b) => a.z.compareTo(b.z));

    return RepaintBoundary(
      child: GestureDetector(
        onPanStart: _onPanStart,
        onPanUpdate: _onPanUpdate,
        onPanEnd: _onPanEnd,
        child: Container(
        width: widget.radius * 2.5,
        height: widget.radius * 2.5,
        decoration: const BoxDecoration(
          color: Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: sortedTags.map((tag) {
            final isHovered = _hoveredTag == tag.text;
            final double fontSize = (11 + 6 * tag.scale) * (isHovered ? 1.25 : 1.0);
            
            // Map depth to transparency (tags in front are bright, tags in back are dim)
            final double opacity = (tag.scale * 0.95).clamp(0.25, 1.0);

            // Lerp color based on depth
            final tagColor = Color.lerp(
              PortfolioColors.neonIndigo.withOpacity(0.5),
              isHovered ? Colors.white : PortfolioColors.neonCyan,
              tag.scale,
            )!.withOpacity(opacity);

            return Positioned(
              left: widget.radius * 1.25 + tag.projX - 50,
              top: widget.radius * 1.25 + tag.projY - 15,
              child: MouseRegion(
                onEnter: (_) => setState(() => _hoveredTag = tag.text),
                onExit: (_) => setState(() => _hoveredTag = null),
                cursor: SystemMouseCursors.click,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isHovered 
                        ? PortfolioColors.neonCyan.withOpacity(0.15) 
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isHovered 
                          ? PortfolioColors.neonCyan.withOpacity(0.3) 
                          : Colors.transparent,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      tag.text,
                      style: TextStyle(
                        color: tagColor,
                        fontSize: fontSize,
                        fontWeight: isHovered || tag.scale > 0.7 
                            ? FontWeight.bold 
                            : FontWeight.w500,
                        shadows: isHovered
                            ? [
                                BoxShadow(
                                  color: PortfolioColors.neonCyan.withOpacity(0.6),
                                  blurRadius: 8,
                                )
                              ]
                            : [],
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    ),
  );
}
}
