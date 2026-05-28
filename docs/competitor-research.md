# Competitor Research

Synthesis of ~20 plant/garden/hydroponic apps. Full deep dive in chat history; this is the actionable distillation.

## The hydroponics gap (our wedge)

1. **AeroGarden's own app is abandoned/broken** — 2.2★ Trustpilot, login failures, no new model support
2. **Hydrofy is the only viable hydro tracker** — iOS-only, no soil bridge, only 25 preloaded species, no companion-planting
3. **Generic apps treat hydroponics as a soil substitute** — Planta "supports" semi-hydro but has no pH/EC/reservoir tracking
4. **No app handles plant combinations in a shared container** — Seed to Spoon does in-ground companion planting, nobody does it for AG/Kratky
5. **No app spans AG → Kratky → POT transitions** — every existing app forces delete + recreate
6. **No app does post-log instant actionable insight** — only on-demand chatbots (Dr. Planta, etc.)
7. **No app yield-benchmarks short-cycle herbs/greens** — cannabis apps benchmark flower weight; nobody does basil grams
8. **Notification spam is the #1 cross-app complaint** — fixed cadence ignoring actual plant state

## Table stakes (every successful app has these)

1. Photo journal per plant *(N/A — we skipped photos)*
2. Care-task reminders
3. Plant database with per-species care guides
4. Notes/journal entries per plant with tagging
5. Quick-log actions (one-tap watered/fertilized/etc.)
6. Customizable reminder frequency
7. Calendar view of upcoming tasks
8. Multiple "spaces" / rooms / gardens
9. Plant search/wishlist
10. Care library / educational content per species

## What works in UI/UX

- Three-tab IA (My Plants / Add / Profile-or-Calendar) — don't over-stuff nav
- Card-based plant profiles: hero photo, status pill, recent log
- Visual layouts with drag-and-drop (Seed to Spoon, Seedtime) — much higher engagement than lists
- Inline warnings inside visual layouts (Seed to Spoon's red triangles for companion conflicts)
- Streaks and milestone badges
- Plant naming / personalities (Greg's name dice)
- Trend charts with target-range bands (Bluelab Pulse pattern)
- Japandi / Scandinavian aesthetic: muted greens, beiges, off-whites, generous whitespace
- Native iOS feel: widgets, Apple Watch, Siri *(skipped)*

## What to avoid

- **Aggressive paywalls disguised as free** (PictureThis, Greg) — #1 complaint across all apps
- **Generic notification cadence** ignoring plant state
- **Locking core function behind subscription** (Greg blocks notifications behind premium)
- **Cluttered plant detail screens** — Planta's busy interface is consistently criticized
- **Red/green-only signaling** — pair colors with icons (8% of men can't distinguish)
- **No snooze on reminders** — universal complaint
- **Force-update flows + broken login** (AeroGarden) destroy trust

## Color/typography for green/white/beige

- Primary: deep botanical green (Japandi). Avoid bright "lime" — feels toy-like.
- Secondary: warm beige (oat/linen). Cream beats pure white — less clinical.
- Accent for warnings: terracotta/clay (fits palette, signals without screaming red).
- Type: one serif (plant names/headers — humanizing), one geometric sans (numbers/data). Max two families.
- Min 3:1 contrast on buttons, 4.5:1 body text. Reserve high-contrast for one CTA per screen.

## Our differentiating features

In priority order:

1. **First-class Setups model** — AG/CMJ/APMJ/POT each carry their own properties (capacity, light, reservoir). Plants live in Setups. Mixed soil+hydro grower is served as a single user.
2. **Combination/compatibility checker** — pH/EC group mismatch, allelopathy (mint/fennel), light blocking, height vs canopy, wet-feet sensitivity. Swap suggestions ("replace dill with thyme").
3. **Post-log insight engine** — every log produces either "looks good" or an action card. Rules-first, Claude fallback for free text.
4. **Stage-aware reminders** — germination → seedling → veg → flowering → fruiting → harvesting. Reminders shift per stage.
5. **Kratky drawdown predictor** *(Phase 7+)* — predicts refill date from observed drawdown.
6. **Reservoir/solution lifecycle tracking** — days-since-change, pH/EC trend charts with target bands.
7. **Transplant workflow** *(Phase 8)* — AG → Kratky → POT with hardening checklist, history preserved.
8. **AG pod-kit import** *(later)* — scan/select the kit, pre-populate the pods.

## Pricing posture

Top complaint across the category is paywall-on-core-function. Our app will not paywall basic tracking. If we ever monetize, gate advanced analytics or sync — never logging or insights.
