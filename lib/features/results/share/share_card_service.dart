import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Captures the on-screen score card (via its RepaintBoundary key) as a
/// PNG and hands it to the system share sheet — one tap to a story.
class ShareCardService {
  const ShareCardService();

  Future<void> shareCard(GlobalKey boundaryKey) async {
    final boundary =
        boundaryKey.currentContext?.findRenderObject()
            as RenderRepaintBoundary?;
    if (boundary == null) {
      throw StateError('score card boundary not found');
    }

    // Export at story resolution (1080 wide) regardless of the card's
    // rendered size on screen.
    final pixelRatio = 1080 / boundary.size.width;
    final image = await boundary.toImage(pixelRatio: pixelRatio);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    if (byteData == null) {
      throw StateError('could not encode score card');
    }

    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/wach_azul_score.png');
    await file.writeAsBytes(byteData.buffer.asUint8List());

    await Share.shareXFiles(
      [XFile(file.path, mimeType: 'image/png')],
      text:
          'How well do YOU really speak your mother tongue? '
          '3 minutes. Be honest.',
    );
  }
}

final shareCardServiceProvider = Provider<ShareCardService>(
  (ref) => const ShareCardService(),
);
