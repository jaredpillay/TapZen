import 'package:flutter/material.dart';

class StressMeterWidget extends StatefulWidget {
  final int stressLevel; // 0-100
  final VoidCallback? onStressLevelChanged;

  const StressMeterWidget({
    super.key,
    required this.stressLevel,
    this.onStressLevelChanged,
  });

  @override
  State<StressMeterWidget> createState() => _StressMeterWidgetState();
}

class _StressMeterWidgetState extends State<StressMeterWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: widget.stressLevel / 100)
        .animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.forward();
  }

  @override
  void didUpdateWidget(StressMeterWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.stressLevel != widget.stressLevel) {
      _animation = Tween<double>(begin: _animation.value, end: widget.stressLevel / 100)
          .animate(CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ));
      _animationController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  String _getStressCategory() {
    if (widget.stressLevel < 25) return 'Relaxed 😌';
    if (widget.stressLevel < 50) return 'Calm 🙂';
    if (widget.stressLevel < 75) return 'Stressed 😟';
    return 'Very Stressed 😰';
  }

  Color _getStressColor() {
    if (widget.stressLevel < 25) return Colors.green;
    if (widget.stressLevel < 50) return Colors.blue;
    if (widget.stressLevel < 75) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Title
            Text(
              'Stress Level',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Circular Progress
            SizedBox(
              height: 200,
              width: 200,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Background circle
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: 1.0,
                      strokeWidth: 12,
                      color: Colors.grey.shade300,
                      backgroundColor: Colors.transparent,
                    ),
                  ),
                  // Progress circle
                  SizedBox.expand(
                    child: AnimatedBuilder(
                      animation: _animation,
                      builder: (context, child) {
                        return CircularProgressIndicator(
                          value: _animation.value,
                          strokeWidth: 12,
                          color: _getStressColor(),
                          backgroundColor: Colors.transparent,
                        );
                      },
                    ),
                  ),
                  // Center text
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedBuilder(
                        animation: _animation,
                        builder: (context, child) {
                          return Text(
                            '${(_animation.value * 100).toStringAsFixed(0)}',
                            style: Theme.of(context)
                                .textTheme
                                .displayMedium
                                ?.copyWith(
                                  color: _getStressColor(),
                                  fontWeight: FontWeight.bold,
                                ),
                          );
                        },
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Out of 100',
                        style:
                            Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Status text
            Text(
              _getStressCategory(),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: _getStressColor(),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Status bar
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                minHeight: 12,
                value: widget.stressLevel / 100,
                backgroundColor: Colors.grey.shade300,
                valueColor:
                    AlwaysStoppedAnimation<Color>(_getStressColor()),
              ),
            ),
            const SizedBox(height: 16),

            // Helpful message
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _getStressColor().withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                widget.stressLevel < 25
                    ? 'Keep up the good work! You\'re doing great! 🌟'
                    : widget.stressLevel < 50
                        ? 'Continue playing to maintain your calm state.'
                        : widget.stressLevel < 75
                            ? 'Time to fidget! Play a game to reduce stress.'
                            : 'Your stress is high. Take a fidget break now!',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
