import 'package:audioplayers/audioplayers.dart';

class RingtoneService {
  static final RingtoneService _instance = RingtoneService._internal();
  factory RingtoneService() => _instance;
  RingtoneService._internal();

  final AudioPlayer _audioPlayer = AudioPlayer();

  Future<void> playRingtone() async {
    // You can bundle a ringtone mp3 in assets and play it repeatedly
    await _audioPlayer.setReleaseMode(ReleaseMode.loop);
    await _audioPlayer.play(AssetSource('sounds/alarm.mp3'));
  }

  Future<void> stopRingtone() async {
    await _audioPlayer.stop();
  }
}
