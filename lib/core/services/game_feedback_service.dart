import 'haptics_service.dart';
import 'audio_service.dart';

/// Provides convenient game interaction feedback
/// Combines haptics and audio for a satisfying user experience
class GameFeedbackService {
  static Future<void> onBubblePop() async {
    await HapticsService.heavyTap();
    await AudioService.playPopSound();
  }

  static Future<void> onCubeTap() async {
    await HapticsService.mediumTap();
    await AudioService.playTapSound();
  }

  static Future<void> onCubeToggle() async {
    await HapticsService.lightTap();
    await AudioService.playToggleSound();
  }

  static Future<void> onSpinnerStart() async {
    await HapticsService.selectionClick();
    await AudioService.playSpinSound();
  }

  static Future<void> onStressDecrease() async {
    await HapticsService.lightTap();
  }

  static Future<void> onGameComplete() async {
    await HapticsService.mediumTap();
    await Future.delayed(const Duration(milliseconds: 100));
    await HapticsService.mediumTap();
  }
}
