import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

/// Records a production-round attempt and immediately discards the file.
/// Hard privacy constraint (CLAUDE.md): audio is never stored or uploaded
/// in v1 — the only signal kept is "did they attempt".
class AttemptRecorder {
  AttemptRecorder(this._recorder);

  final AudioRecorder _recorder;

  Future<bool> get hasPermission => _recorder.hasPermission();

  Future<void> start() async {
    final dir = await getTemporaryDirectory();
    final path =
        '${dir.path}/attempt_${DateTime.now().millisecondsSinceEpoch}.m4a';
    await _recorder.start(const RecordConfig(), path: path);
  }

  /// Stops recording and deletes the file. Returns true if audio was
  /// actually captured (i.e. the attempt counts).
  Future<bool> stopAndDiscard() async {
    final path = await _recorder.stop();
    if (path == null) return false;
    try {
      await File(path).delete();
    } on FileSystemException catch (e) {
      // Non-fatal: temp dir is OS-purged anyway, but log it.
      debugPrint('[recorder] could not delete attempt file: $e');
    }
    return true;
  }

  Future<void> cancel() async {
    final path = await _recorder.stop();
    if (path != null) {
      try {
        await File(path).delete();
      } on FileSystemException {
        // Ignore: temp file, OS will purge.
      }
    }
  }
}

final attemptRecorderProvider = Provider<AttemptRecorder>((ref) {
  final recorder = AudioRecorder();
  ref.onDispose(recorder.dispose);
  return AttemptRecorder(recorder);
});
