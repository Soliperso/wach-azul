import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'kid_profile.dart';

/// Everything the app persists locally. One kid profile in v1 (sibling
/// profiles are PRD Phase 2); progress lives on-device only — no child
/// data leaves the phone (PRD §7).
@immutable
class AppProgress {
  const AppProgress({
    this.profile,
    this.completedUnitIds = const {},
    this.stickers = const [],
    this.wordsHeard = 0,
    this.wordsAttempted = 0,
    this.dailyLimitMinutes,
    this.playDate,
    this.minutesToday = 0,
  });

  final KidProfile? profile;
  final Set<String> completedUnitIds;

  /// Emoji stickers earned, in the order they were won.
  final List<String> stickers;
  final int wordsHeard;
  final int wordsAttempted;

  /// null = no limit set.
  final int? dailyLimitMinutes;

  /// yyyy-MM-dd the minutes counter belongs to (daily rollover).
  final String? playDate;
  final int minutesToday;

  bool get hasProfile => profile != null;

  bool get limitReached =>
      dailyLimitMinutes != null && minutesToday >= dailyLimitMinutes!;

  AppProgress copyWith({
    KidProfile? profile,
    Set<String>? completedUnitIds,
    List<String>? stickers,
    int? wordsHeard,
    int? wordsAttempted,
    int? Function()? dailyLimitMinutes,
    String? playDate,
    int? minutesToday,
  }) {
    return AppProgress(
      profile: profile ?? this.profile,
      completedUnitIds: completedUnitIds ?? this.completedUnitIds,
      stickers: stickers ?? this.stickers,
      wordsHeard: wordsHeard ?? this.wordsHeard,
      wordsAttempted: wordsAttempted ?? this.wordsAttempted,
      dailyLimitMinutes: dailyLimitMinutes != null
          ? dailyLimitMinutes()
          : this.dailyLimitMinutes,
      playDate: playDate ?? this.playDate,
      minutesToday: minutesToday ?? this.minutesToday,
    );
  }

  Map<String, Object?> toJson() => {
    'profile': profile?.toJson(),
    'completedUnitIds': completedUnitIds.toList(),
    'stickers': stickers,
    'wordsHeard': wordsHeard,
    'wordsAttempted': wordsAttempted,
    'dailyLimitMinutes': dailyLimitMinutes,
    'playDate': playDate,
    'minutesToday': minutesToday,
  };

  static AppProgress fromJson(Map<String, Object?> json) {
    return AppProgress(
      profile: KidProfile.fromJson(
        (json['profile'] as Map?)?.cast<String, Object?>(),
      ),
      completedUnitIds: ((json['completedUnitIds'] as List?) ?? const [])
          .whereType<String>()
          .toSet(),
      stickers: ((json['stickers'] as List?) ?? const [])
          .whereType<String>()
          .toList(),
      wordsHeard: (json['wordsHeard'] as num?)?.toInt() ?? 0,
      wordsAttempted: (json['wordsAttempted'] as num?)?.toInt() ?? 0,
      dailyLimitMinutes: (json['dailyLimitMinutes'] as num?)?.toInt(),
      playDate: json['playDate'] as String?,
      minutesToday: (json['minutesToday'] as num?)?.toInt() ?? 0,
    );
  }
}

/// Persistent store: a single JSON file in the app documents directory.
/// Opened once in bootstrap and injected via provider override, so tests
/// can point it at a temp directory.
class ProgressStore extends StateNotifier<AppProgress> {
  ProgressStore(this._file, super.initial);

  final File _file;

  static Future<ProgressStore> open(Directory dir) async {
    final file = File('${dir.path}/wach_azul_progress.json');
    var initial = const AppProgress();
    try {
      if (file.existsSync()) {
        final json = jsonDecode(await file.readAsString());
        if (json is Map) initial = AppProgress.fromJson(json.cast());
      }
    } on Exception catch (e) {
      // Corrupt or unreadable file: start fresh rather than crash a kid app.
      debugPrint('[progress] could not read store, starting fresh: $e');
    }
    return ProgressStore(file, initial);
  }

  Future<void> _persist() async {
    try {
      await _file.writeAsString(jsonEncode(state.toJson()));
    } on FileSystemException catch (e) {
      debugPrint('[progress] persist failed: $e');
    }
  }

  Future<void> saveProfile(KidProfile profile) {
    state = state.copyWith(profile: profile);
    return _persist();
  }

  /// Marks a unit done and awards its sticker (repeat plays don't
  /// duplicate stickers).
  Future<void> completeUnit(String unitId, {required String sticker}) {
    final isNew = !state.completedUnitIds.contains(unitId);
    state = state.copyWith(
      completedUnitIds: {...state.completedUnitIds, unitId},
      stickers: isNew ? [...state.stickers, sticker] : null,
    );
    return _persist();
  }

  Future<void> addWordsHeard(int count) {
    state = state.copyWith(wordsHeard: state.wordsHeard + count);
    return _persist();
  }

  Future<void> addWordAttempt() {
    state = state.copyWith(wordsAttempted: state.wordsAttempted + 1);
    return _persist();
  }

  Future<void> setDailyLimit(int? minutes) {
    state = state.copyWith(dailyLimitMinutes: () => minutes);
    return _persist();
  }

  /// Adds play time, rolling the counter over on a new day.
  /// [today] is injectable for tests; defaults to now.
  Future<void> addPlayMinutes(int minutes, {DateTime? today}) {
    final date = _dateKey(today ?? DateTime.now());
    final sameDay = state.playDate == date;
    state = state.copyWith(
      playDate: date,
      minutesToday: (sameDay ? state.minutesToday : 0) + minutes,
    );
    return _persist();
  }

  /// Wipes progress and stickers but keeps the profile.
  Future<void> resetProgress() {
    state = AppProgress(
      profile: state.profile,
      dailyLimitMinutes: state.dailyLimitMinutes,
    );
    return _persist();
  }

  static String _dateKey(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}

/// Overridden in bootstrap with an opened store (see main.dart).
final progressStoreProvider =
    StateNotifierProvider<ProgressStore, AppProgress>(
      (ref) => throw UnimplementedError(
        'progressStoreProvider must be overridden in bootstrap',
      ),
    );
