import '../models/curriculum.dart';

/// ── DRAFT CONTENT — AHMED MUST REVIEW BEFORE LAUNCH ──────────────────
/// Written by build tooling, not a native speaker. Latin spellings are
/// kid/parent-friendly approximations; audio clips are macOS TTS
/// placeholders (see assets/audio/README.md — must not ship).
/// Concept ids are shared with kabyle_units.dart — keep them in sync.
const List<CurriculumUnit> darjaUnits = [
  CurriculumUnit(
    id: 'darja_family',
    language: HeritageLanguage.darja,
    title: 'Family',
    emoji: '🏠',
    accent: UnitAccent.terracotta,
    words: [
      VocabWord(id: 'family_mom', emoji: '👩', english: 'Mom', latin: 'Yemma'),
      VocabWord(id: 'family_dad', emoji: '👨', english: 'Dad', latin: 'Baba'),
      VocabWord(
        id: 'family_grandpa',
        emoji: '👴',
        english: 'Grandpa',
        latin: 'Jeddi',
      ),
      VocabWord(
        id: 'family_grandma',
        emoji: '👵',
        english: 'Grandma',
        latin: 'Jedda',
      ),
      VocabWord(
        id: 'family_brother',
        emoji: '👦',
        english: 'Brother',
        latin: 'Khouya',
      ),
      VocabWord(
        id: 'family_sister',
        emoji: '👧',
        english: 'Sister',
        latin: 'Khti',
      ),
    ],
  ),
  CurriculumUnit(
    id: 'darja_greetings',
    language: HeritageLanguage.darja,
    title: 'Greetings',
    emoji: '👋',
    accent: UnitAccent.yellow,
    words: [
      VocabWord(
        id: 'greetings_hello',
        emoji: '👋',
        english: 'Hello',
        latin: 'Salam',
      ),
      VocabWord(
        id: 'greetings_welcome',
        emoji: '🤗',
        english: 'Welcome',
        latin: 'Marhba',
      ),
      VocabWord(
        id: 'greetings_thanks',
        emoji: '🙏',
        english: 'Thank you',
        latin: 'Saha',
      ),
      VocabWord(id: 'greetings_yes', emoji: '👍', english: 'Yes', latin: 'Ih'),
      VocabWord(id: 'greetings_no', emoji: '🙅', english: 'No', latin: 'Lala'),
      VocabWord(
        id: 'greetings_goodbye',
        emoji: '🚪',
        english: 'Goodbye',
        latin: 'Bslama',
      ),
    ],
  ),
  CurriculumUnit(
    id: 'darja_food',
    language: HeritageLanguage.darja,
    title: 'Food',
    emoji: '🍽️',
    accent: UnitAccent.grass,
    words: [
      VocabWord(id: 'food_bread', emoji: '🍞', english: 'Bread', latin: 'Khobz'),
      VocabWord(id: 'food_water', emoji: '💧', english: 'Water', latin: 'El ma'),
      VocabWord(id: 'food_milk', emoji: '🥛', english: 'Milk', latin: 'Hlib'),
      VocabWord(
        id: 'food_couscous',
        emoji: '🥘',
        english: 'Couscous',
        latin: 'Couscous',
      ),
      VocabWord(
        id: 'food_apple',
        emoji: '🍎',
        english: 'Apple',
        latin: 'Teffah',
      ),
      VocabWord(id: 'food_dates', emoji: '🌴', english: 'Dates', latin: 'Tmer'),
    ],
  ),
  CurriculumUnit(
    id: 'darja_animals',
    language: HeritageLanguage.darja,
    title: 'Animals',
    emoji: '🐑',
    accent: UnitAccent.sky,
    words: [
      VocabWord(id: 'animals_cat', emoji: '🐱', english: 'Cat', latin: 'Qett'),
      VocabWord(id: 'animals_dog', emoji: '🐶', english: 'Dog', latin: 'Kelb'),
      VocabWord(
        id: 'animals_bird',
        emoji: '🐦',
        english: 'Bird',
        latin: 'Asfour',
      ),
      VocabWord(
        id: 'animals_sheep',
        emoji: '🐑',
        english: 'Sheep',
        latin: 'Kebch',
      ),
      VocabWord(
        id: 'animals_fish',
        emoji: '🐟',
        english: 'Fish',
        latin: 'Houta',
      ),
      VocabWord(
        id: 'animals_rabbit',
        emoji: '🐰',
        english: 'Rabbit',
        latin: 'Qniya',
      ),
    ],
  ),
  CurriculumUnit(
    id: 'darja_numbers',
    language: HeritageLanguage.darja,
    title: 'Numbers',
    emoji: '🎈',
    accent: UnitAccent.grape,
    words: [
      VocabWord(id: 'numbers_one', emoji: '1️⃣', english: 'One', latin: 'Wahed'),
      VocabWord(id: 'numbers_two', emoji: '2️⃣', english: 'Two', latin: 'Zouj'),
      VocabWord(
        id: 'numbers_three',
        emoji: '3️⃣',
        english: 'Three',
        latin: 'Tlata',
      ),
      VocabWord(
        id: 'numbers_four',
        emoji: '4️⃣',
        english: 'Four',
        latin: 'Rab3a',
      ),
      VocabWord(
        id: 'numbers_five',
        emoji: '5️⃣',
        english: 'Five',
        latin: 'Khamsa',
      ),
      VocabWord(id: 'numbers_six', emoji: '6️⃣', english: 'Six', latin: 'Setta'),
    ],
  ),
];
