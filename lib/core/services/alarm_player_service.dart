import 'package:just_audio/just_audio.dart';

class AlarmPlayerService {
  static final _player = AudioPlayer();

  static Future<void> startAlarm() async {
    await _player.setAsset('assets/sounds/alarm.mp3');
    _player.setLoopMode(LoopMode.one);
    await _player.play();
  }

  static Future<void> stopAlarm() async {
    await _player.stop();
  }
}
