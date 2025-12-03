import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:flutter/services.dart';
import '../../../core/services/game_feedback_service.dart';

class FidgetSpinner extends StatefulWidget {
  final Color primaryColor;
  final Color secondaryColor;
  final VoidCallback onSpun;

  const FidgetSpinner({
    super.key,
    required this.primaryColor,
    required this.secondaryColor,
    required this.onSpun,
  });

  @override
  State<FidgetSpinner> createState() => _FidgetSpinnerState();
}

class _FidgetSpinnerState extends State<FidgetSpinner>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  double _currentRotation = 0;
  double _velocity = 0;
  bool _isSpinning = false;
  Offset _lastPosition = Offset.zero;
  DateTime _lastUpdateTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    );
    _rotationAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _rotationAnimation.addListener(_updateRotation);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _updateRotation() {
    setState(() {
      _currentRotation += _velocity * 0.016; // ~60fps delta
      _velocity *= 0.98; // Friction

      if (_velocity.abs() < 0.01) {
        _isSpinning = false;
        _velocity = 0;
      }
    });
  }

  void _onDragUpdate(DragUpdateDetails details) {
    final now = DateTime.now();
    final timeDelta =
        now.difference(_lastUpdateTime).inMilliseconds / 1000.0;
    _lastUpdateTime = now;

    final dragVector = details.globalPosition - _lastPosition;
    final distance = dragVector.distance;
    _velocity = distance / timeDelta.clamp(0.01, 1.0);

    _lastPosition = details.globalPosition;

    if (_velocity > 2.0) {
      _isSpinning = true;
      GameFeedbackService.onSpinnerStart();
      widget.onSpun();
    }
  }

  void _onDragEnd(DragEndDetails details) {
    if (_isSpinning) {
      _controller.forward(from: 0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: _onDragUpdate,
      onPanEnd: _onDragEnd,
      child: Transform.rotate(
        angle: _currentRotation,
        child: CustomPaint(
          size: const Size(300, 300),
          painter: SpinnerPainter(
            primaryColor: widget.primaryColor,
            secondaryColor: widget.secondaryColor,
            rotation: _currentRotation,
            isSpinning: _isSpinning,
          ),
        ),
      ),
    );
  }
}

class SpinnerPainter extends CustomPainter {
  final Color primaryColor;
  final Color secondaryColor;
  final double rotation;
  final bool isSpinning;

  SpinnerPainter({
    required this.primaryColor,
    required this.secondaryColor,
    required this.rotation,
    required this.isSpinning,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Outer ring
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill,
    );

    // Glowing effect (trails)
    if (isSpinning) {
      for (int i = 0; i < 3; i++) {
        canvas.drawCircle(
          center,
          radius - (i * 15),
          Paint()
            ..color = secondaryColor.withOpacity(0.3 - (i * 0.1))
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      }
    }

    // Three bearing circles
    const angles = [0, 2.094, 4.188]; // 120 degrees apart
    for (double angle in angles) {
      final x = center.dx + 100 * math.cos(angle + rotation);
      final y = center.dy + 100 * math.sin(angle + rotation);
      canvas.drawCircle(
        Offset(x, y),
        20,
        Paint()
          ..color = secondaryColor
          ..style = PaintingStyle.fill,
      );
    }

    // Center circle
    canvas.drawCircle(
      center,
      25,
      Paint()
        ..color = Colors.grey.shade800
        ..style = PaintingStyle.fill,
    );

    canvas.drawCircle(
      center,
      25,
      Paint()
        ..color = secondaryColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(SpinnerPainter oldDelegate) {
    return oldDelegate.rotation != rotation || oldDelegate.isSpinning != isSpinning;
  }
}
