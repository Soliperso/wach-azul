// score-production — Supabase Edge Function STUB (not wired to anything).
//
// In v1 the production round is scored on-device as attempt vs. skip; audio
// is never uploaded and results are labeled "estimated". This stub exists so
// the future Claude-API transcription/scoring call has a home server-side —
// the Flutter app never holds an API key (hard constraint in CLAUDE.md).
//
// When (and only if) the quiz validates, this handler will:
//   1. Receive short audio from the production round.
//   2. Transcribe and score it via the Claude API (key from env, never client).
//   3. Return a score; the audio is discarded, never stored.
//
// Until then it returns 501 so any accidental call fails loudly and safely.

Deno.serve((_req: Request): Response => {
  return new Response(
    JSON.stringify({ error: "speech scoring not implemented in v1" }),
    {
      status: 501, // Not Implemented
      headers: { "Content-Type": "application/json" },
    },
  );
});
