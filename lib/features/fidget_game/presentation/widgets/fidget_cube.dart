import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/services/game_feedback_service.dart';

class FidgetCube extends StatefulWidget {
  final Color primaryColor;
  final Color secondaryColor;
  final VoidCallback onInteract;

  const FidgetCube({
    super.key,
    required this.primaryColor,
    required this.secondaryColor,
    required this.onInteract,
  });

  @override
  State<FidgetCube> createState() => _FidgetCubeState();
}

class _FidgetCubeState extends State<FidgetCube> {
  List<bool> toggleStates = List.filled(6, false);
  int interactionCount = 0;

  void _onSideTap(int index) {
    HapticFeedback.lightImpact();
    GameFeedbackService.onCubeTap();
    setState(() {
      interactionCount++;
    });
    widget.onInteract();
  }

  void _onToggleSide(int index) {
    HapticFeedback.mediumImpact();
    GameFeedbackService.onCubeToggle();
    setState(() {
      toggleStates[index] = !toggleStates[index];
      interactionCount++;
    });
    widget.onInteract();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Interaction Counter
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(
                  'Total Interactions',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  '$interactionCount',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: widget.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),

        // Cube Sides Grid
        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              // Tap sides (0, 2, 5)
              CubeSideWidget(
                label: 'Tap',
                sideNumber: 1,
                isToggleable: false,
                isToggled: false,
                primaryColor: widget.primaryColor,
                secondaryColor: widget.secondaryColor,
                onTap: () => _onSideTap(0),
              ),
              CubeSideWidget(
                label: 'Tap',
                sideNumber: 3,
                isToggleable: false,
                isToggled: false,
                primaryColor: widget.primaryColor,
                secondaryColor: widget.secondaryColor,
                onTap: () => _onSideTap(2),
              ),

              // Toggle sides (1, 4)
              CubeSideWidget(
                label: 'Toggle',
                sideNumber: 2,
                isToggleable: true,
                isToggled: toggleStates[1],
                primaryColor: widget.primaryColor,
                secondaryColor: widget.secondaryColor,
                onTap: () => _onToggleSide(1),
              ),
              CubeSideWidget(
                label: 'Toggle',
                sideNumber: 5,
                isToggleable: true,
                isToggled: toggleStates[4],
                primaryColor: widget.primaryColor,
                secondaryColor: widget.secondaryColor,
                onTap: () => _onToggleSide(4),
              ),

              // Slide side (3) - spans full width
              CubeSideWidget(
                label: 'Slide',
                sideNumber: 4,
                isToggleable: false,
                isToggled: false,
                primaryColor: widget.primaryColor,
                secondaryColor: widget.secondaryColor,
                onTap: () => _onSideTap(3),
              ),

              // Last tap side (5)
              CubeSideWidget(
                label: 'Tap',
                sideNumber: 6,
                isToggleable: false,
                isToggled: false,
                primaryColor: widget.primaryColor,
                secondaryColor: widget.secondaryColor,
                onTap: () => _onSideTap(5),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class CubeSideWidget extends StatefulWidget {
  final String label;
  final int sideNumber;
  final bool isToggleable;
  final bool isToggled;
  final Color primaryColor;
  final Color secondaryColor;
  final VoidCallback onTap;

  const CubeSideWidget({
    super.key,
    required this.label,
    required this.sideNumber,
    required this.isToggleable,
    required this.isToggled,
    required this.primaryColor,
    required this.secondaryColor,
    required this.onTap,
  });

  @override
  State<CubeSideWidget> createState() => _CubeSideWidgetState();
}

class _CubeSideWidgetState extends State<CubeSideWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _pressController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _pressController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pressController.dispose();
    super.dispose();
  }

  void _handlePress() {
    _pressController.forward().then((_) {
      _pressController.reverse();
    });
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handlePress,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Card(
          color: widget.isToggleable && widget.isToggled
              ? widget.secondaryColor
              : widget.primaryColor,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                widget.label == 'Tap'
                    ? Icons.touch_app
                    : widget.label == 'Toggle'
                        ? Icons.toggle_on
                        : Icons.pan_tool,
                color: Colors.white,
                size: 40,
              ),
              const SizedBox(height: 12),
              Text(
                widget.label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Side ${widget.sideNumber}',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
