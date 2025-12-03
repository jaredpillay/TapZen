import 'package:flutter/material.dart';
import '../../../core/services/game_feedback_service.dart';

class BubblePopGame extends StatefulWidget {
  final Color primaryColor;
  final Color secondaryColor;
  final VoidCallback onBubblePop;

  const BubblePopGame({
    super.key,
    required this.primaryColor,
    required this.secondaryColor,
    required this.onBubblePop,
  });

  @override
  State<BubblePopGame> createState() => _BubblePopGameState();
}

class _BubblePopGameState extends State<BubblePopGame> {
  late List<bool> bubbles;
  int poppedCount = 0;
  int score = 0;

  @override
  void initState() {
    super.initState();
    bubbles = List.filled(12, false);
  }

  void _popBubble(int index) {
    if (!bubbles[index]) {
      setState(() {
        bubbles[index] = true;
        poppedCount++;
        score = poppedCount * 10;
      });

      GameFeedbackService.onBubblePop();
      widget.onBubblePop();

      // Check if all bubbles popped
      if (poppedCount == 12) {
        GameFeedbackService.onGameComplete();
        _showCompletionDialog();
      }
    }
  }

  void _resetGame() {
    setState(() {
      bubbles = List.filled(12, false);
      poppedCount = 0;
      score = 0;
    });
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Level Complete! 🎉'),
        content: Text('Final Score: $score'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _resetGame();
            },
            child: const Text('Play Again'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Score Display
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text(
                      'Popped',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$poppedCount/12',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: widget.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      'Score',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$score',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: widget.secondaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),

        // Bubble Grid
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: 12,
            itemBuilder: (context, index) {
              return BubbleWidget(
                isPopped: bubbles[index],
                primaryColor: widget.primaryColor,
                secondaryColor: widget.secondaryColor,
                onTap: () => _popBubble(index),
              );
            },
          ),
        ),

        // Reset Button
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton.icon(
            onPressed: _resetGame,
            icon: const Icon(Icons.refresh),
            label: const Text('Reset Game'),
          ),
        ),
      ],
    );
  }
}

class BubbleWidget extends StatefulWidget {
  final bool isPopped;
  final Color primaryColor;
  final Color secondaryColor;
  final VoidCallback onTap;

  const BubbleWidget({
    super.key,
    required this.isPopped,
    required this.primaryColor,
    required this.secondaryColor,
    required this.onTap,
  });

  @override
  State<BubbleWidget> createState() => _BubbleWidgetState();
}

class _BubbleWidgetState extends State<BubbleWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation =
        Tween<double>(begin: 1.0, end: 0.0).animate(_controller);
    _opacityAnimation =
        Tween<double>(begin: 1.0, end: 0.0).animate(_controller);

    if (widget.isPopped) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(BubbleWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPopped && !oldWidget.isPopped) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Opacity(
        opacity: _opacityAnimation.value,
        child: GestureDetector(
          onTap: widget.isPopped ? null : widget.onTap,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  widget.primaryColor,
                  widget.secondaryColor,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: widget.primaryColor.withOpacity(0.5),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: widget.isPopped
                ? null
                : Icon(
                  Icons.bubble_chart,
                  color: Colors.white.withOpacity(0.7),
                  size: 40,
                ),
          ),
        ),
      ),
    );
  }
}
