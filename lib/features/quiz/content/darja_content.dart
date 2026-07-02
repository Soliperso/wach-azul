import '../models/quiz_items.dart';

/// ── DRAFT CONTENT — AHMED MUST REVIEW BEFORE LAUNCH ──────────────────
/// Written as plausible Algerian Darja by the build tooling, not a native
/// speaker. Swap wording freely; keep list lengths (5 / 7 / 3) and update
/// the matching audio clips in assets/audio/darja/.

const List<ComprehensionItem> darjaComprehension = [
  ComprehensionItem(
    audioAsset: 'assets/audio/darja/comp_1.wav',
    transcript: 'Wesh rak? Labas?',
    options: [
      'How are you? All good?',
      'Where are you going?',
      'What time is it?',
      'Are you hungry?',
    ],
    correctIndex: 0,
  ),
  ComprehensionItem(
    audioAsset: 'assets/audio/darja/comp_2.wav',
    transcript: 'Arwah l’dar, el makla wejdet.',
    options: [
      'Clean your room right now.',
      'Come home, the food is ready.',
      'The neighbors are visiting.',
      'Bring bread on your way back.',
    ],
    correctIndex: 1,
  ),
  ComprehensionItem(
    audioAsset: 'assets/audio/darja/comp_3.wav',
    transcript: 'Sekker el bab, rah el berd.',
    options: [
      'Open the window, it’s hot.',
      'Turn off the TV, it’s late.',
      'Close the door, it’s cold.',
      'Answer the phone, it’s ringing.',
    ],
    correctIndex: 2,
  ),
  ComprehensionItem(
    audioAsset: 'assets/audio/darja/comp_4.wav',
    transcript: 'Ghedwa nrouhou l’souq.',
    options: [
      'Yesterday we were at the beach.',
      'The market was closed today.',
      'Tomorrow we’re going to the market.',
      'We need to visit your aunt.',
    ],
    correctIndex: 2,
  ),
  ComprehensionItem(
    audioAsset: 'assets/audio/darja/comp_5.wav',
    transcript: 'Yema rahi ttayeb couscous.',
    options: [
      'Mom is cooking couscous.',
      'Mom wants you to call her.',
      'Grandma is coming for lunch.',
      'Mom burned the couscous.',
    ],
    correctIndex: 0,
  ),
];

const List<VocabItem> darjaVocab = [
  VocabItem(
    prompt: 'the kitchen',
    options: ['taxi', 'kouzina', 'zerbiya', 'meftah'],
    correctIndex: 1,
  ),
  VocabItem(
    prompt: 'the spoon',
    options: ['tebsi', 'kas', 'm3elqa', 'qedra'],
    correctIndex: 2,
  ),
  VocabItem(
    prompt: 'your aunt (mom’s sister)',
    options: ['khalti', '3emti', 'jedda', 'nsiba'],
    correctIndex: 0,
  ),
  VocabItem(
    prompt: '“Come eat!”',
    options: ['Ruh teqra!', 'Sekker el bab!', 'Arwah takul!', 'Jib el ma!'],
    correctIndex: 2,
  ),
  VocabItem(
    prompt: 'the broom',
    options: ['mekensa', 'mtarqa', 'mqass', 'mekwa'],
    correctIndex: 0,
  ),
  VocabItem(
    prompt: '“Turn off the light”',
    options: ['Hell el bab', 'Atfi edaw', 'Sekket chwiya', 'Jib el khobz'],
    correctIndex: 1,
  ),
  VocabItem(
    prompt: 'the pot (yema’s couscous pot)',
    options: ['ferchita', 'tawa', 'gamila', 'gharraf'],
    correctIndex: 2,
  ),
];

const List<ProductionPrompt> darjaProduction = [
  ProductionPrompt(
    instruction: 'Greet someone and ask how they’re doing.',
    example: '“Salam! Wesh rak? Labas?”',
  ),
  ProductionPrompt(
    instruction: 'Tell yema the food was amazing.',
    example: '“Yema, el makla bnina bezzaf!”',
  ),
  ProductionPrompt(
    instruction: 'Admit you don’t speak Darja well… yet.',
    example: '“Ma nehdarch darja mlih… mazal.”',
  ),
];
