# Plant Tracker

Web app for tracking hydroponic + soil home growing across four environments: Aerogarden (AG), clay-pebble Kratky mason jar (CMJ), Aerogarden-pod-in-mason-jar passive Kratky (APMJ), traditional pot (POT). Differentiators: plant-combination compatibility checker + post-log actionable-insight engine. Competitor analysis in `docs/competitor-research.md`. Plant knowledge base in `docs/plant-knowledge.md`.

## Stack (locked)

- Next.js 15 App Router · TypeScript · Tailwind · shadcn/ui · Recharts
- Supabase: Postgres · Auth (magic link) · Edge Functions
- Claude API for insight fallback — `claude-haiku-4-5` classifies free text, escalate to `claude-sonnet-4-6` only when depth needed. Prompt-cache plant knowledge.
- Hosted on Netlify
- Single working branch: `claude/busy-ramanujan-LSF7o`

## Design tokens

```
--green:      #2F4F3E   primary
--green-soft: #6B8A75   accent
--oat:        #E8DDC9   secondary
--cream:      #F7F3EB   background
--terracotta: #B96F4C   warning (no red)
--charcoal:   #2A2A2A   body text
--muted:      #8A857A   secondary text
```

Type: serif for plant names + headers (humanizing), geometric sans for numbers/data. Max two families. IA: three-tab — `Setups` / `Log` / `Insights & Tasks`.

## Schema (locked)

```
plant_species (~41 rows, seeded from docs/plant-knowledge.md)
  id, name, scientific_name, category ENUM(herb|pepper|fruit|vegetable)
  germination_temp_min/max_f, germination_days_min/max
  days_to_harvest_min/max, mature_height_cm, mature_spread_cm
  light_hours_min/max, ph_min/max, ec_min/max
  compatibility_group ENUM(A|B|C|D|E)
  prune_start_days, prune_freq_days
  environment_ratings jsonb  -- {ag:'exc|good|ok|no', cmj, apmj, pot}
  allelopathic_with text[], companion_with text[]
  common_issues jsonb, notes

setups
  id, user_id, name
  type ENUM(ag_sprout|ag_harvest|ag_bounty|ag_farm|cmj|apmj|pot)
  capacity_pods, canopy_height_cm                       -- AG
  pot_volume_l, pot_depth_cm, soil_type                 -- POT
  light_schedule_hours, created_at

plantings
  id, user_id, setup_id, species_id, nickname, slot_position
  stage ENUM(seed|germinating|seedling|vegetative|flowering|fruiting|harvesting|finished)
  started_at, transplanted_from_id, finished_at, notes

events   -- spine: logs, milestones, ph/ec readings all live here
  id, user_id, planting_id?, setup_id?
  event_type, occurred_at, data jsonb, notes, created_at
  index (setup_id, occurred_at), (planting_id, occurred_at)

insights
  id, event_id, content, action_steps jsonb,
  severity ENUM(info|warning|critical), source ENUM(rule|ai)

tasks
  id, user_id, planting_id?, setup_id?, task_type
  due_at, completed_at, generated_from_event_id
```

All user tables: RLS enabled with policy `user_id = auth.uid()`. Migrations in `/supabase/migrations`, applied via Supabase MCP.

## Build phases

- [ ] **Phase 0** — Next.js init, theme tokens, Supabase project + schema migrations + auth, Netlify deploy, three-tab app shell
- [ ] **Phase 1** — Seed 41 species from `docs/plant-knowledge.md`, Setups CRUD with type-aware forms, `/plants` catalog
- [ ] **Phase 2** — Plantings + visual setup grids (AG hex pods, jar row, pot grid)
- [ ] **Phase 3** — Compatibility checker rules (pH/EC groups, allelopathy, height/light, AG canopy, wet-feet sensitivity) with swap suggestions
- [ ] **Phase 4** — Event logging + quick-log buttons + days-since chips + per-plant timeline
- [ ] **Phase 5** — Stage state machine + auto-task generation from rules
- [ ] **Phase 6** — Insight engine: ~40 rules → Haiku classify → Sonnet depth fallback (Supabase Edge Function)
- [ ] **Phase 7** — Trend charts (Recharts) with target-range bands + reservoir analytics
- [ ] **Phase 8** — Transplant flow + onboarding + responsive polish

Update checkboxes as phases ship. Each phase ≈ one working session.

## Conventions

- Server components default; client components only for interactivity
- supabase-js, no ORM
- Server Actions for mutations
- shadcn/ui primitives in `/components/ui`, wrap don't modify
- No comments unless the WHY is non-obvious
- No emojis, no decorative whitespace, no dead code
- Keep migrations forward-only; never edit a shipped migration

## Out of scope

Harvest analytics · photo uploads · Claude vision · Bluetooth/hardware · Apple Watch/widgets/native apps · social features

## Resume protocol

Fresh session: read this file, check the build-phases list, pick up the first unchecked phase. Empty repo → start Phase 0.
