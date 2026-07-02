import '../models/quiz_items.dart';

/// ── DRAFT CONTENT — AHMED MUST REVIEW BEFORE LAUNCH ──────────────────
/// Written as plausible Kabyle (Taqbaylit, Latin script per CLAUDE.md) by
/// the build tooling, not a native speaker. Swap wording freely; keep list
/// lengths (5 / 7 / 3) and update the audio clips in assets/audio/kabyle/.

const List<ComprehensionItem> kabyleComprehension = [
  ComprehensionItem(
    audioAsset: 'assets/audio/kabyle/comp_1.wav',
    transcript: 'Azul, amek telliḍ?',
    options: [
      'Hello, how are you?',
      'Where is the bus stop?',
      'What is your name?',
      'Good night, sleep well.',
    ],
    correctIndex: 0,
  ),
  ComprehensionItem(
    audioAsset: 'assets/audio/kabyle/comp_2.wav',
    transcript: 'Eyya-d ad nečč imensi.',
    options: [
      'Go wash your hands.',
      'Come, let’s eat dinner.',
      'The coffee is ready.',
      'Bring me the keys.',
    ],
    correctIndex: 1,
  ),
  ComprehensionItem(
    audioAsset: 'assets/audio/kabyle/comp_3.wav',
    transcript: 'Mdel tawwurt, semmeḍ lḥal.',
    options: [
      'Open the window, it’s warm.',
      'Turn on the light, it’s dark.',
      'Close the door, it’s cold.',
      'Be quiet, the baby is sleeping.',
    ],
    correctIndex: 2,
  ),
  ComprehensionItem(
    audioAsset: 'assets/audio/kabyle/comp_4.wav',
    transcript: 'Azekka ad nruḥ ɣer ssuq.',
    options: [
      'Yesterday it rained a lot.',
      'Tomorrow we’re going to the market.',
      'The village is far from here.',
      'We are waiting for grandpa.',
    ],
    correctIndex: 1,
  ),
  ComprehensionItem(
    audioAsset: 'assets/audio/kabyle/comp_5.wav',
    transcript: 'Yemma tessewway seksu.',
    options: [
      'Mom is calling your name.',
      'Grandma lost her glasses.',
      'Mom is angry with you.',
      'Mom is cooking couscous.',
    ],
    correctIndex: 3,
  ),
];

const List<VocabItem> kabyleVocab = [
  VocabItem(
    prompt: 'water',
    options: ['aɣrum', 'aman', 'akal', 'afus'],
    correctIndex: 1,
  ),
  VocabItem(
    prompt: 'bread',
    options: ['aɣrum', 'tament', 'udi', 'lqahwa'],
    correctIndex: 0,
  ),
  VocabItem(
    prompt: 'my mother',
    options: ['baba', 'jeddi', 'yemma', 'xalti'],
    correctIndex: 2,
  ),
  VocabItem(
    prompt: '“Come here!”',
    options: ['Eyya-d!', 'Ruḥ!', 'Qim!', 'Ečč!'],
    correctIndex: 0,
  ),
  VocabItem(
    prompt: 'the house',
    options: ['abrid', 'adrar', 'asif', 'axxam'],
    correctIndex: 3,
  ),
  VocabItem(
    prompt: '“Eat!”',
    options: ['Sew!', 'Ečč!', 'Ddu!', 'Ini!'],
    correctIndex: 1,
  ),
  VocabItem(
    prompt: 'the heart',
    options: ['ul', 'allen', 'afus', 'aqerruy'],
    correctIndex: 0,
  ),
];

const List<ProductionPrompt> kabyleProduction = [
  ProductionPrompt(
    instruction: 'Say hello and ask how someone is doing.',
    example: '“Azul! Amek telliḍ?”',
  ),
  ProductionPrompt(
    instruction: 'Tell yemma the dinner was delicious.',
    example: '“Yemma, imensi yelha aṭas!”',
  ),
  ProductionPrompt(
    instruction: 'Admit you don’t speak Kabyle well… yet.',
    example: '“Ur ssawaleɣ ara taqbaylit mliḥ… ar tura.”',
  ),
];
