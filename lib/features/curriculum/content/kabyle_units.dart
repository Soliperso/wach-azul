import '../models/curriculum.dart';

/// ── DRAFT CONTENT — AHMED MUST REVIEW BEFORE LAUNCH ──────────────────
/// Written by build tooling, not a native speaker. Latin spellings avoid
/// special characters (gh for ɣ, plain d/z for emphatics) so parents can
/// read them; audio clips are macOS TTS placeholders (must not ship).
/// Concept ids are shared with darja_units.dart — keep them in sync.
const List<CurriculumUnit> kabyleUnits = [
  CurriculumUnit(
    id: 'kabyle_family',
    language: HeritageLanguage.kabyle,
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
        latin: 'Setti',
      ),
      VocabWord(
        id: 'family_brother',
        emoji: '👦',
        english: 'Brother',
        latin: 'Gma',
      ),
      VocabWord(
        id: 'family_sister',
        emoji: '👧',
        english: 'Sister',
        latin: 'Weltma',
      ),
    ],
  ),
  CurriculumUnit(
    id: 'kabyle_greetings',
    language: HeritageLanguage.kabyle,
    title: 'Greetings',
    emoji: '👋',
    accent: UnitAccent.yellow,
    words: [
      VocabWord(
        id: 'greetings_hello',
        emoji: '👋',
        english: 'Hello',
        latin: 'Azul',
      ),
      VocabWord(
        id: 'greetings_welcome',
        emoji: '🤗',
        english: 'Welcome',
        latin: 'Ansuf',
      ),
      VocabWord(
        id: 'greetings_thanks',
        emoji: '🙏',
        english: 'Thank you',
        latin: 'Tanemmirt',
      ),
      VocabWord(id: 'greetings_yes', emoji: '👍', english: 'Yes', latin: 'Ih'),
      VocabWord(id: 'greetings_no', emoji: '🙅', english: 'No', latin: 'Uhu'),
      VocabWord(
        id: 'greetings_goodbye',
        emoji: '🚪',
        english: 'Goodbye',
        latin: 'Ar tufat',
      ),
    ],
  ),
  CurriculumUnit(
    id: 'kabyle_food',
    language: HeritageLanguage.kabyle,
    title: 'Food',
    emoji: '🍽️',
    accent: UnitAccent.grass,
    words: [
      VocabWord(
        id: 'food_bread',
        emoji: '🍞',
        english: 'Bread',
        latin: 'Aghrum',
      ),
      VocabWord(id: 'food_water', emoji: '💧', english: 'Water', latin: 'Aman'),
      VocabWord(id: 'food_milk', emoji: '🥛', english: 'Milk', latin: 'Ayefki'),
      VocabWord(
        id: 'food_couscous',
        emoji: '🥘',
        english: 'Couscous',
        latin: 'Seksu',
      ),
      VocabWord(
        id: 'food_apple',
        emoji: '🍎',
        english: 'Apple',
        latin: 'Tateffaht',
      ),
      VocabWord(id: 'food_dates', emoji: '🌴', english: 'Dates', latin: 'Tini'),
    ],
  ),
  CurriculumUnit(
    id: 'kabyle_animals',
    language: HeritageLanguage.kabyle,
    title: 'Animals',
    emoji: '🐑',
    accent: UnitAccent.sky,
    words: [
      VocabWord(id: 'animals_cat', emoji: '🐱', english: 'Cat', latin: 'Amcic'),
      VocabWord(id: 'animals_dog', emoji: '🐶', english: 'Dog', latin: 'Aydi'),
      VocabWord(
        id: 'animals_bird',
        emoji: '🐦',
        english: 'Bird',
        latin: 'Agdid',
      ),
      VocabWord(
        id: 'animals_sheep',
        emoji: '🐑',
        english: 'Sheep',
        latin: 'Ikerri',
      ),
      VocabWord(
        id: 'animals_fish',
        emoji: '🐟',
        english: 'Fish',
        latin: 'Aslem',
      ),
      VocabWord(
        id: 'animals_rabbit',
        emoji: '🐰',
        english: 'Rabbit',
        latin: 'Awtul',
      ),
    ],
  ),
  CurriculumUnit(
    id: 'kabyle_numbers',
    language: HeritageLanguage.kabyle,
    title: 'Numbers',
    emoji: '🎈',
    accent: UnitAccent.grape,
    words: [
      VocabWord(id: 'numbers_one', emoji: '1️⃣', english: 'One', latin: 'Yiwen'),
      VocabWord(id: 'numbers_two', emoji: '2️⃣', english: 'Two', latin: 'Sin'),
      VocabWord(
        id: 'numbers_three',
        emoji: '3️⃣',
        english: 'Three',
        latin: 'Krad',
      ),
      VocabWord(id: 'numbers_four', emoji: '4️⃣', english: 'Four', latin: 'Kuz'),
      VocabWord(
        id: 'numbers_five',
        emoji: '5️⃣',
        english: 'Five',
        latin: 'Semmus',
      ),
      VocabWord(id: 'numbers_six', emoji: '6️⃣', english: 'Six', latin: 'Sdis'),
    ],
  ),
];
