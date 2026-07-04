import '../../features/curriculum/models/curriculum.dart';

/// The kid profile a parent creates at onboarding (PRD §3.1).
/// Privacy rule (PRD §7): a nickname and an age band — nothing else, ever.
class KidProfile {
  const KidProfile({
    required this.nickname,
    required this.ageBand,
    required this.track,
  });

  final String nickname;
  final AgeBand ageBand;
  final LanguageTrack track;

  KidProfile copyWith({
    String? nickname,
    AgeBand? ageBand,
    LanguageTrack? track,
  }) {
    return KidProfile(
      nickname: nickname ?? this.nickname,
      ageBand: ageBand ?? this.ageBand,
      track: track ?? this.track,
    );
  }

  Map<String, Object?> toJson() => {
    'nickname': nickname,
    'ageBand': ageBand.name,
    'track': track.name,
  };

  static KidProfile? fromJson(Map<String, Object?>? json) {
    if (json == null) return null;
    final nickname = json['nickname'];
    if (nickname is! String || nickname.isEmpty) return null;
    return KidProfile(
      nickname: nickname,
      ageBand: AgeBand.values.asNameMap()[json['ageBand']] ??
          AgeBand.preReader,
      track: LanguageTrack.values.asNameMap()[json['track']] ??
          LanguageTrack.both,
    );
  }
}
