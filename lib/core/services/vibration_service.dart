import 'package:vibration/vibration.dart';

class VibrationService {
  Future<void> vibrateShort() async {
    if (await Vibration.hasVibrator() ) {
      Vibration.vibrate(duration: 60, amplitude: 128);
    }
  }
}