import 'package:just_audio/just_audio.dart';

class AudioService {
  static final AudioPlayer _audioPlayer = AudioPlayer();
  static bool _isInitialized = false;

  static Future<void> initialize() async {
    if (!_isInitialized) {
      _isInitialized = true;
      // Initialize audio player settings
      try {
        await _audioPlayer.setLoopMode(LoopMode.off);
      } catch (e) {
        print('Error initializing audio: $e');
      }
    }
  }

  static Future<void> playTapSound() async {
    try {
      // Load and play tap sound
      await _audioPlayer.setAsset('assets/sounds/tap.mp3');
      await _audioPlayer.play().catchError((_) {
        // Fallback if asset not found
      });
    } catch (e) {
      print('Error playing tap sound: $e');
    }
  }

  static Future<void> playPopSound() async {
    try {
      await _audioPlayer.setAsset('assets/sounds/pop.mp3');
      await _audioPlayer.play().catchError((_) {
        // Fallback if asset not found
      });
    } catch (e) {
      print('Error playing pop sound: $e');
    }
  }

  static Future<void> playSpinSound() async {
    try {
      await _audioPlayer.setAsset('assets/sounds/spin.mp3');
      await _audioPlayer.play().catchError((_) {
        // Fallback if asset not found
      });
    } catch (e) {
      print('Error playing spin sound: $e');
    }
  }

  static Future<void> playToggleSound() async {
    try {
      await _audioPlayer.setAsset('assets/sounds/toggle.mp3');
      await _audioPlayer.play().catchError((_) {
        // Fallback if asset not found
      });
    } catch (e) {
      print('Error playing toggle sound: $e');
    }
  }

  static Future<void> setVolume(double volume) async {
    try {
      await _audioPlayer.setVolume(volume.clamp(0.0, 1.0));
    } catch (e) {
      print('Error setting volume: $e');
    }
  }

  static Future<void> stop() async {
    try {
      await _audioPlayer.stop();
    } catch (e) {
      print('Error stopping audio: $e');
    }
  }

  static Future<void> dispose() async {
    try {
      await _audioPlayer.dispose();
    } catch (e) {
      print('Error disposing audio: $e');
    }
  }
}
