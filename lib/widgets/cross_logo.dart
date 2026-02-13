import 'package:flutter/material.dart';

class CrossLogo extends StatelessWidget {
  final double size;
  final Color color;

  const CrossLogo({
    super.key,
    this.size = 60,
    this.color = const Color(0xFF8B0000),
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _CrossPainter(color: color),
    );
  }
}

class _CrossPainter extends CustomPainter {
  final Color color;

  _CrossPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final centerX = size.width / 2;
    final centerY = size.height / 2;

    // Cross dimensions
    final crossWidth = size.width * 0.25;
    final crossHeight = size.height * 0.85;
    final armWidth = size.width * 0.7;
    final armHeight = crossWidth;

    // Vertical bar of cross
    final verticalRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(centerX, centerY + size.height * 0.08),
        width: crossWidth,
        height: crossHeight,
      ),
      const Radius.circular(4),
    );
    canvas.drawRRect(verticalRect, paint);

    // Horizontal bar of cross (arms)
    final horizontalRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(centerX, centerY - size.height * 0.12),
        width: armWidth,
        height: armHeight,
      ),
      const Radius.circular(4),
    );
    canvas.drawRRect(horizontalRect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
