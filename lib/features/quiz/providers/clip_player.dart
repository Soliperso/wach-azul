import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Thin wrapper over [AudioPlayer] for the bundled comprehension clips.
class ClipPlayer {
  ClipPlayer(this._player);

  final AudioPlayer _player;

  /// [assetPath] is the pubspec-style path, e.g. `assets/audio/darja/comp_1.wav`.
  Future<void> play(String assetPath) async {
    await _player.stop();
    // AssetSource is relative to the `assets/` root.
    await _player.play(AssetSource(assetPath.replaceFirst('assets/', '')));
  }

  Future<void> stop() => _player.stop();

  Stream<void> get onComplete => _player.onPlayerComplete;
}

final clipPlayerProvider = Provider<ClipPlayer>((ref) {
  // Playback category: routes to the speaker and — critically for a quiz
  // people open from social feeds — keeps playing when the phone's mute
  // switch is on. Without this iOS playback can be silent.
  AudioPlayer.global.setAudioContext(
    AudioContext(
      iOS: AudioContextIOS(
        category: AVAudioSessionCategory.playback,
        options: const {},
      ),
    ),
  );
  final player = AudioPlayer();
  ref.onDispose(player.dispose);
  return ClipPlayer(player);
});
