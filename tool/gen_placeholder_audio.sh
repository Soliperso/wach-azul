#!/bin/bash
# Generates PLACEHOLDER word clips with macOS TTS (must not ship — see
# assets/audio/README.md). Darja: Arabic voice "Majed" reading Arabic
# script. Kabyle: French voice "Thomas" reading French-phonetic spellings.
# Word ids must match VocabWord.id in lib/features/curriculum/content/.
set -euo pipefail

cd "$(dirname "$0")/.."
mkdir -p assets/audio/darja assets/audio/kabyle

if ! say -v '?' | grep -q Majed; then echo "voice Majed missing" >&2; exit 1; fi
if ! say -v '?' | grep -q Thomas; then echo "voice Thomas missing" >&2; exit 1; fi

gen() { # gen <voice> <outfile> <text>
  local tmp
  tmp=$(mktemp /tmp/wach_azul_tts_XXXX).aiff
  say -v "$1" -o "$tmp" "$3"
  afconvert -f WAVE -d LEI16@22050 "$tmp" "$2"
  rm -f "$tmp"
  echo "wrote $2"
}

# ── Darja (Majed, Arabic script) ─────────────────────────────────────
while IFS='|' read -r id text; do
  gen Majed "assets/audio/darja/${id}.wav" "$text"
done <<'EOF'
family_mom|يما
family_dad|بابا
family_grandpa|جدي
family_grandma|جدة
family_brother|خويا
family_sister|ختي
greetings_hello|سلام
greetings_welcome|مرحبا
greetings_thanks|صحة
greetings_yes|ايه
greetings_no|لالا
greetings_goodbye|بسلامة
food_bread|خبز
food_water|الما
food_milk|حليب
food_couscous|كسكس
food_apple|تفاح
food_dates|تمر
animals_cat|قط
animals_dog|كلب
animals_bird|عصفور
animals_sheep|كبش
animals_fish|حوتة
animals_rabbit|قنية
numbers_one|واحد
numbers_two|زوج
numbers_three|تلاتة
numbers_four|ربعة
numbers_five|خمسة
numbers_six|ستة
EOF

# ── Kabyle (Thomas, French-phonetic spellings) ───────────────────────
while IFS='|' read -r id text; do
  gen Thomas "assets/audio/kabyle/${id}.wav" "$text"
done <<'EOF'
family_mom|yemma
family_dad|baba
family_grandpa|jeddi
family_grandma|setti
family_brother|egma
family_sister|weltma
greetings_hello|azoul
greetings_welcome|ansouf
greetings_thanks|tanemirte
greetings_yes|ihe
greetings_no|ouhou
greetings_goodbye|ar toufate
food_bread|aghroum
food_water|amane
food_milk|ayefki
food_couscous|seksou
food_apple|tateffahte
food_dates|tini
animals_cat|amchiche
animals_dog|aydi
animals_bird|agdide
animals_sheep|ikerri
animals_fish|asleme
animals_rabbit|awtoule
numbers_one|yiwene
numbers_two|sine
numbers_three|krad
numbers_four|kouze
numbers_five|semmousse
numbers_six|sdisse
EOF

echo "done: $(ls assets/audio/darja | wc -l) darja, $(ls assets/audio/kabyle | wc -l) kabyle"
