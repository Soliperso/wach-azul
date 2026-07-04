# Product Requirements Document (PRD)

## Product Name
**Wach/Azul** (working title — final kids branding TBD; the product needs a
friendlier name and a mascot character)

> **Pivot note (2026-07-03):** this PRD supersedes the original adult
> "3-minute shareable quiz" concept. The code currently in this repo is that
> quiz — treat it as a prototype whose foundations (Flutter/Supabase stack,
> theme tokens, audio + recording infrastructure, repository pattern) are
> reused or reworked for the product described here. The old quiz docs are
> [ROADMAP.md](ROADMAP.md) and [METRICS.md](METRICS.md).
>
> This document describes the **full product vision**. The Release Plan
> (§9) maps it onto phases; only Phase 1 is committed scope today. Expect
> this file to be tweaked as the product evolves.

---

## 1. Vision & Goals

### Vision
Diaspora kids grow up understanding, speaking — and eventually reading —
their heritage languages: Algerian **Darja** and **Kabyle (Taqbaylit)**.
The app is the bridge between generations: play for the child, a mission for
the parent, a stage for the grandparents' voices. The goal is emotional
attachment to the roots, not just vocabulary.

### Founder motivation
Ahmed's daughter is almost four and doesn't speak Taqbaylit or Darja yet.
The app is built for families like his: parents who worry their kids will
grow up disconnected from the language, and who want a way to pass it on
that doesn't depend on formal lessons or trips back home.

### Goals
- Build the definitive kids' app for Darja and Kabyle — **two languages,
  deep**, rather than many languages shallow.
- Serve children from **age 3 to 12**: audio-first play for pre-readers,
  growing into reading, writing, and real conversation for older kids.
- A **structured curriculum** that parents can trust, wrapped in games,
  videos, voice play, and an AI conversation buddy the child loves.
- Make the family part of the product: grandparent voices, sibling
  profiles, progress shared across the family.
- Support the ecosystem that already teaches these languages — weekend
  heritage schools and cultural associations — with a classroom mode.
- Sustainable **freemium subscription** business, fully compliant with
  kids-app rules (COPPA / GDPR-K / Apple Kids Category) from day one.

### Explicitly out of scope
- Other languages or diasporas — no Moroccan Darija, no generic language
  platform. Depth over breadth is the strategy.
- Adult learners as a target audience (parents co-play and will absorb
  plenty, but the product is designed for the child).
- Any ad-based monetization (prohibited in practice by Kids Category rules,
  and wrong for the product anyway).

---

## 2. Target Users

- **Kids 3–5 (pre-readers)** — the launch focus. Zero assumed exposure;
  everything works through audio, images, and touch. The app must work for
  a nearly-four-year-old.
- **Kids 6–8 (early readers)** — same play patterns with harder content,
  light written reinforcement, and beginning speech feedback.
- **Kids 9–12 (growing speakers)** — reading and writing (Latin script,
  **Tifinagh** for Kabyle, Arabic script for Darja), longer stories, and
  real conversation practice with the AI buddy. Kids don't age out right
  as they get good.
- **Parents** — buyers, supervisors, co-players. They pick the track,
  follow progress, manage time limits, and hold the subscription.
- **Grandparents & family** — content heroes: their recorded voices become
  stories and word packs; they see the child's progress from afar.
- **Teachers & associations** — weekend heritage-language schools running
  group sessions with the classroom mode.

---

## 3. Core Features (full product)

### 3.1 Parent Zone & Accounts
- Parent onboarding: language track (Darja / Kabyle / both), kid profiles
  (nickname + age band only), co-play guidance.
- **Sibling profiles** under one family account, each with its own path
  and age band.
- Progress dashboard per child: sessions, words heard, words spoken,
  curriculum position, streaks.
- Session time limits with a gentle in-app wind-down for the child.
- **Parental gate** (adult-verification screen) guarding settings,
  subscriptions, external links, and family-sharing features.
- Subscription management (family plan covers all sibling profiles).

### 3.2 Structured Curriculum
- A **leveled learning path** — a world/journey map the child walks
  through (villages, markets, mountains: Algerian and Kabyle scenery),
  not a loose pile of games.
- Units built around real life: family, greetings, food, animals, numbers,
  body, house, feelings, weather, celebrations (Yennayer, Eid, weddings).
- Each unit follows a **watch → play → speak** loop: a video introduces
  words, games reinforce them, voice play gets them said aloud.
- **Mastery review**: previously learned words resurface in later units
  (spaced repetition dressed as play).
- Age-banded difficulty: the same unit plays differently at 3–5, 6–8,
  and 9–12.
- Parallel but culturally distinct tracks for Darja and Kabyle — shared
  engine, native content each.

### 3.3 Interactive Games
- Audio-led mini-games requiring no reading: tap-what-you-hear,
  picture–word matching, memory pairs, simple sorting, listen-and-order,
  color-by-word.
- Older bands add reading/writing games: word building, script tracing
  (Tifinagh / Arabic script), sentence assembly.
- Every item narrated by a native speaker; wrong answers get a warm retry,
  never a buzzer.
- Content is culturally grounded — real dishes, real greetings, the words
  a family actually uses.

### 3.4 Voice Play & Speech Feedback
- **Listen-and-repeat**: the app says a word or phrase, the child repeats,
  the mascot reacts playfully to any attempt.
- Feedback matures with the child and the product:
  1. **Attempt-vs-skip** (launch): trying is winning; no judgment at 3–5.
  2. **Encouragement-grade feedback**: gentle "say it with me again"
     guidance, never a red X on a child's pronunciation.
  3. **Conversation practice** (9–12): short real exchanges with the AI
     buddy (§3.5).
- Recordings are processed and **deleted immediately** — never stored,
  never used for training. This carries over from the quiz prototype's
  privacy pattern and `record` integration.

### 3.5 AI Conversation Buddy
- The mascot becomes someone the child can actually **talk with** in Darja
  or Kabyle: age-safe, voice-first AI conversations — asking about their
  day, playing pretend (shopkeeper at the souk, grandmother on the phone),
  telling interactive stories.
- **Strictly sandboxed for kids**: closed topic domains, curated
  vocabulary aligned with the curriculum, no open internet, no free-form
  generation outside guardrails, refusal-to-redirect on anything off-path.
- **Parent transparency**: parents can review conversation summaries; the
  feature is opt-in behind the parental gate and age-gated (not available
  in the 3–5 band).
- Voice in, voice out — the buddy speaks with a native-quality voice, and
  understands child speech in the target language.

### 3.6 Videos & Stories
- A growing library of short (1–3 min) songs, rhymes, and stories per
  language — nursery-rhyme energy, native voices, simple visuals.
- Longer illustrated stories for 6–8 and 9–12, with read-along
  highlighting as reading is introduced.
- Watch-then-play: every video feeds words into the games that follow.
- Download-for-offline — a child in the car with no signal is a core
  scenario.

### 3.7 Family Features
- **Grandparent recordings**: family members record words, stories, or
  songs in their own voice from a simple flow (or a web link); the app
  turns them into playable content for the child. "That's Jeddi's voice"
  is the strongest attachment feature the product has.
- **Family sharing of progress**: grandparents and relatives can receive
  milestone moments (parent-controlled, parental gate, off by default).
- **Family challenges**: light co-op goals ("learn the food words before
  Yennayer") that siblings and cousins can share.

### 3.8 Reading & Writing (9–12)
- Script introduction: Latin transcription first, **Tifinagh** for Kabyle
  and Arabic script for Darja as celebrated milestones, not obstacles.
- Tracing, word building, read-along stories, first written sentences.
- Designed so a child who started at 4 reaches reading readiness inside
  the same app.

### 3.9 Classroom Mode
- For weekend heritage schools and cultural associations: teacher account,
  group/class management, assigning units, seeing group progress.
- Class-friendly activities (group play on one screen, call-and-response).
- **Printables**: coloring pages, flashcards, and worksheets tied to units
  — for classrooms and homes alike.
- Institution pricing separate from family subscriptions.

### 3.10 Rewards & Progress (kid-facing)
- Stickers, badges, celebration animations for finishing games and for
  **attempting** words aloud (effort is rewarded, not just accuracy).
- Gentle streaks framed as "come play again" — **no dark patterns**: no
  loss-aversion mechanics, no competitive leaderboards between children,
  no notifications aimed at the child.
- A visible journey map so the child feels how far they've come.

---

## 4. Monetization

- **Freemium family subscription** (monthly / annual, one price covering
  all sibling profiles):
  - **Free tier**: first curriculum units in both languages, a rotating
    selection of videos, basic voice play — enough to prove value and form
    a habit.
  - **Premium**: full curriculum, full video/story library, AI buddy,
    grandparent recordings, family features, offline downloads.
- **Classroom licenses** for schools/associations, priced per class.
- All purchases behind the parental gate; no ads, no in-game consumables,
  no third-party offers — ever.
- Validation period may run fully free (see Open Questions).

---

## 5. Visual Design Guidelines

### Principles
- **Playful, warm, attractive** — a world a small child wants to return
  to, rooted in Algerian/Amazigh visual identity (patterns, landscapes,
  the yaz ⵣ motif) rather than generic kid-app pastels.
- A **mascot character** carries the whole experience: guide, game host,
  voice-play partner, and eventually the AI buddy. Design once, use
  everywhere.
- **Audio-first navigation**: minimal on-screen text, every button and
  instruction narrated, oversized touch targets for small fingers.
- **Celebratory motion** for effort, not just success; motion budget grows
  with Rive/Lottie as the product matures.
- Accessibility: high contrast, generous hit areas, no time pressure in
  the 3–5 band, dyslexia-conscious type choices when reading arrives.

### Palette & Components
- Evolve the existing token palette (sand, terracotta, amazighYellow,
  night) toward brighter kid-friendly accents — keep the cultural base.
- **Keep the tokens-only rule** from the prototype: raw hex only in
  `app_colors.dart`, font sizes only in `app_typography.dart`.
- The journey map, unit cards, and reward assets form a consistent
  illustrated system (commission a style guide early — see Risks).

---

## 6. Tech Stack

### Reused foundation (already in this repo)
- **Flutter** (iOS-first, portrait), **Riverpod**, **GoRouter**.
- **Supabase**: parent auth, Postgres with inline RLS, Edge Functions,
  Storage for the media library.
- **audioplayers** (playback), **record** (voice play,
  delete-immediately), **flutter_animate**; repository pattern with a
  **local stub backend** so the full app runs offline in development.

### New building blocks for the full product
- **Curriculum engine**: units/lessons/mastery state modeled in Postgres,
  content shipped as versioned packs (bundle first, Storage-downloaded
  later) so new units don't require app releases.
- **Media pipeline**: bundle starter content; stream/download the growing
  video library from Supabase Storage with offline caching and a per-release
  install-size budget.
- **Speech & AI**: on-device or privacy-reviewed speech processing for
  feedback; the AI buddy backed by a safety-tuned LLM (e.g. Claude) behind
  an Edge Function proxy with hard guardrails — the client never talks to
  the model directly.
- **Subscriptions**: StoreKit 2 via a purchases layer (e.g. RevenueCat or
  a Supabase-verified receipt flow) — decided when monetization turns on.
- **Platforms**: iOS first; Android and web follow (web degrades voice
  features gracefully) per the Release Plan.

---

## 7. Security, Privacy & Compliance

A first-class requirement, not a checklist afterthought:

- **COPPA / GDPR-K**: no personal data collected from the child. Kid
  profiles hold a nickname and age band only, and hang off the **parent's**
  account — there are no child accounts, ever.
- **Apple Kids Category**: no third-party ads, no third-party
  analytics/tracking SDKs, parental gate before external links, purchases,
  and any family-sharing feature.
- **Voice**: recordings processed for feedback and **deleted immediately**;
  never stored, never used to train models.
- **AI buddy safety**: closed domains, curated curriculum-aligned content,
  server-side guardrails, no conversation storage beyond parent-visible
  summaries, opt-in via parental gate, age-gated to 6+ (conversation
  practice 9+). Kid-directed AI is the highest-scrutiny feature in the
  app — it ships only when the safety bar is met.
- **Family features**: sharing is off by default and parent-controlled;
  grandparent uploads are moderated before becoming kid-visible content.
- **RLS per family account**; classroom data isolated per institution.
- No secrets in source; keys via gitignored `env.json` dart-defines
  (existing setup).

---

## 8. Metrics for Success (KPIs)

### Engagement & habit
- Weekly active families; sessions per kid per week.
- Average session length **within a healthy band** (e.g. 5–15 min) — the
  target is bounded, not maximized.
- Watch-then-play loop completion; return rate after 1/4/12 weeks.

### Learning
- Distinct words heard and words attempted aloud per kid.
- Curriculum progression (units mastered) and mastery-review success.
- Reading milestones reached in the 9–12 band.

### Family & attachment
- Grandparent recordings created per family; family features adoption.
- Parent NPS and qualitative interviews ("does your child use words at
  home?") — attachment is the real goal and word counts are only a proxy.

### Business
- Free → premium conversion, subscription retention/churn, family plan
  size, classroom licenses active.

> [METRICS.md](METRICS.md) contains the SQL for the pre-pivot quiz gates;
> kid-app metrics queries replace it as the new schema lands.

---

## 9. Release Plan

Only Phase 1 is committed scope today; later phases are direction, not
promises, and get re-planned from real usage.

### Phase 1 — playable core (validation)
- Content pipeline first: native-speaker scripts and **real recordings**
  for the starter units in both languages (placeholder TTS must never
  ship to kids).
- First curriculum units (family, greetings, food, animals, numbers) with
  the watch → play → speak loop; 2–3 game types; attempt-only voice play;
  one starter video per language.
- Parent zone with parental gate, kid profile, time limits.
- TestFlight with diaspora families (Ahmed's daughter as user zero);
  iterate on what a 4-year-old actually taps. Free during validation.

### Phase 2 — curriculum depth & family
- Full 3–5 and 6–8 curriculum arcs; remaining game types; mastery review.
- Video/story library growth; offline downloads.
- Encouragement-grade speech feedback.
- Grandparent recordings pilot + sibling profiles.
- Subscription turns on (free tier + premium).

### Phase 3 — the buddy & the older band
- AI conversation buddy (guardrails first, 6+ story-play, 9+ conversation).
- 9–12 band: reading & writing (Latin → Tifinagh / Arabic script),
  longer stories, conversation practice.
- Family challenges and progress sharing.

### Phase 4 — reach & classroom
- Android and web builds.
- Classroom mode + printables + institution licensing.

> [ROADMAP.md](ROADMAP.md) is the pre-pivot quiz roadmap, kept for
> history; a new kid-app roadmap replaces it once Phase 1 scope is
> committed in detail.

---

## 10. Risks & Mitigations

- **Content production is the critical path.** Two languages × three age
  bands × curriculum + video is a lot of native-speaker content. Mitigate:
  audio-first (cheap) before video (expensive); a reusable content-pack
  pipeline; grandparent/family recordings extend the library authentically;
  partner with associations for review.
- **Kid-directed AI is high-risk/high-scrutiny** (Apple review, parent
  trust, genuine safety). Mitigate: ship it last (Phase 3), server-side
  guardrails, closed domains, parent opt-in and transparency, and be ready
  to cut it without harming the core product.
- **Kids Category review risk** generally. Mitigate: design compliance in
  from day one (§7), not retrofitted.
- **3–12 is a wide range.** Mitigate: strict age-banding; launch focused
  on 3–5 and grow upward with the earliest users.
- **Which Darja? Which Kabyle?** Dialect variation can alienate users
  ("that's not how we say it"). Mitigate: pick a mainstream baseline per
  language, flag regional variants as flavor content, and credit native
  reviewers.
- **Parent-supervision assumption.** Design for co-play but don't depend
  on it — the app must be safe and navigable if the child is alone with it.
- **Subscription fatigue / price sensitivity in the diaspora market.**
  Mitigate: generous free tier, family-wide pricing, annual discount, and
  a mission-driven brand parents want to support.
- **Attachment is hard to measure.** Word counts are a proxy; mitigate
  with qualitative parent interviews at every phase.

---

## 11. Open Questions

- Final product name and mascot design (commission when?).
- Dialect baselines: which Darja (Algiers? Oran?) and which Kabyle
  variety anchor the curriculum?
- Free-tier size: how many units free is generous but still converts?
- AI stack: which model/provider for the buddy; how much speech processing
  can run on-device vs. server?
- Grandparent recording flow: in-app only, or a web link relatives can
  use without installing?
- Classroom pricing and go-to-market (direct to associations? via cultural
  federations?).
- Fate of the adult quiz: kill it, keep it as a parent-facing marketing
  funnel, or archive the code?
- Script pedagogy for Darja at 9–12: Arabic script, Latin-only, or both?
