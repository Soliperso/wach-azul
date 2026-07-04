# Metrics — Supabase Studio SQL

> **Superseded (2026-07-03):** the product has pivoted to a kids' (3–8)
> heritage-language learning app — see [PRD.md](PRD.md). These queries track
> the pre-pivot adult quiz and will be replaced when the new schema lands.

Run these in the Supabase Studio SQL editor (Studio queries use the service
role, so RLS doesn't hide rows). This is the v1 "admin dashboard" — no in-app
dashboard gets built.

**PRD success gates:** 500+ quiz completions in 4 weeks, and ≥15% email
capture (waitlist / completions). If shares don't happen, rework the hook —
don't add features.

## Total quiz completions

Overall completion count — the 500+ gate.

```sql
select count(*) as total_completions from quiz_results;
```

## Completions in the last 7 days, by day

Daily completion trend for the past week.

```sql
select date_trunc('day', created_at)::date as day, count(*) as completions
from quiz_results
where created_at >= now() - interval '7 days'
group by 1
order by 1;
```

## Email capture rate

Waitlist signups as a percentage of completions — the ≥15% gate.

```sql
select round(
  100.0 * (select count(*) from waitlist)
        / nullif((select count(*) from quiz_results), 0), 1
) as email_capture_pct;
```

## Completions by language

Which language track (darja / kabyle / both) drives completions.

```sql
select language, count(*) as completions
from quiz_results
group by language
order by completions desc;
```

## Completions by self-rating

How takers rate themselves (0–3) before the quiz.

```sql
select self_rating, count(*) as completions
from quiz_results
group by self_rating
order by self_rating;
```

## Average final scores by language

Mean comprehension and vocab scores per language, plus production attempt rate.

```sql
select language,
       round(avg(comprehension_score), 2) as avg_comprehension,
       round(avg(vocab_score), 2)         as avg_vocab,
       round(100.0 * avg(production_attempted::int), 1) as production_attempt_pct
from quiz_results
group by language
order by language;
```

## Waitlist entries by language

Where email signups come from, by language track.

```sql
select language, count(*) as signups
from waitlist
group by language
order by signups desc;
```
