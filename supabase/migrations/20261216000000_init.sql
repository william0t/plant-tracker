-- Phase 0: schema for plant_tracker (isolated within wf-apps project).
-- All user tables enforce RLS via auth.uid() = user_id.
-- plant_species is reference data: public read, no writes from clients.

create schema if not exists plant_tracker;

grant usage on schema plant_tracker to anon, authenticated, service_role;

alter default privileges in schema plant_tracker
  grant all on tables to anon, authenticated, service_role;
alter default privileges in schema plant_tracker
  grant all on sequences to anon, authenticated, service_role;
alter default privileges in schema plant_tracker
  grant all on functions to anon, authenticated, service_role;

create type plant_tracker.plant_category as enum ('herb','pepper','fruit','vegetable');
create type plant_tracker.setup_type as enum ('ag_sprout','ag_harvest','ag_bounty','ag_farm','cmj','apmj','pot');
create type plant_tracker.plant_stage as enum ('seed','germinating','seedling','vegetative','flowering','fruiting','harvesting','finished');
create type plant_tracker.insight_severity as enum ('info','warning','critical');
create type plant_tracker.insight_source as enum ('rule','ai');
create type plant_tracker.compatibility_group as enum ('A','B','C','D','E');

create table plant_tracker.plant_species (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  scientific_name text not null,
  category plant_tracker.plant_category not null,
  germination_temp_min_f int,
  germination_temp_max_f int,
  germination_days_min int,
  germination_days_max int,
  days_to_harvest_min int,
  days_to_harvest_max int,
  mature_height_cm int,
  mature_spread_cm int,
  light_hours_min int,
  light_hours_max int,
  ph_min numeric(3,1),
  ph_max numeric(3,1),
  ec_min numeric(3,1),
  ec_max numeric(3,1),
  compatibility_group plant_tracker.compatibility_group,
  prune_start_days int,
  prune_freq_days int,
  environment_ratings jsonb not null default '{}'::jsonb,
  allelopathic_with text[] default '{}',
  companion_with text[] default '{}',
  common_issues jsonb default '[]'::jsonb,
  notes text
);
alter table plant_tracker.plant_species enable row level security;
create policy "plant_species: public read"
  on plant_tracker.plant_species for select using (true);

create table plant_tracker.setups (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  type plant_tracker.setup_type not null,
  capacity_pods int,
  canopy_height_cm int,
  pot_volume_l numeric(5,1),
  pot_depth_cm int,
  soil_type text,
  light_schedule_hours int,
  created_at timestamptz not null default now()
);
create index setups_user_idx on plant_tracker.setups(user_id);
alter table plant_tracker.setups enable row level security;
create policy "setups: own" on plant_tracker.setups for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

create table plant_tracker.plantings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  setup_id uuid not null references plant_tracker.setups(id) on delete cascade,
  species_id uuid not null references plant_tracker.plant_species(id),
  nickname text,
  slot_position int,
  stage plant_tracker.plant_stage not null default 'seed',
  started_at date not null default current_date,
  transplanted_from_id uuid references plant_tracker.plantings(id),
  finished_at date,
  notes text
);
create index plantings_user_idx on plant_tracker.plantings(user_id);
create index plantings_setup_idx on plant_tracker.plantings(setup_id);
alter table plant_tracker.plantings enable row level security;
create policy "plantings: own" on plant_tracker.plantings for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

create table plant_tracker.events (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  planting_id uuid references plant_tracker.plantings(id) on delete cascade,
  setup_id uuid references plant_tracker.setups(id) on delete cascade,
  event_type text not null,
  occurred_at timestamptz not null default now(),
  data jsonb default '{}'::jsonb,
  notes text,
  created_at timestamptz not null default now(),
  constraint events_has_target check (planting_id is not null or setup_id is not null)
);
create index events_setup_idx on plant_tracker.events(setup_id, occurred_at desc);
create index events_planting_idx on plant_tracker.events(planting_id, occurred_at desc);
create index events_user_idx on plant_tracker.events(user_id, occurred_at desc);
alter table plant_tracker.events enable row level security;
create policy "events: own" on plant_tracker.events for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

create table plant_tracker.insights (
  id uuid primary key default gen_random_uuid(),
  event_id uuid not null references plant_tracker.events(id) on delete cascade,
  content text not null,
  action_steps jsonb default '[]'::jsonb,
  severity plant_tracker.insight_severity not null default 'info',
  source plant_tracker.insight_source not null default 'rule',
  created_at timestamptz not null default now()
);
create index insights_event_idx on plant_tracker.insights(event_id);
alter table plant_tracker.insights enable row level security;
create policy "insights: via event" on plant_tracker.insights for select using (
  exists (select 1 from plant_tracker.events e
          where e.id = insights.event_id and e.user_id = auth.uid())
);

create table plant_tracker.tasks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  planting_id uuid references plant_tracker.plantings(id) on delete cascade,
  setup_id uuid references plant_tracker.setups(id) on delete cascade,
  task_type text not null,
  due_at timestamptz not null,
  completed_at timestamptz,
  generated_from_event_id uuid references plant_tracker.events(id) on delete set null,
  created_at timestamptz not null default now(),
  constraint tasks_has_target check (planting_id is not null or setup_id is not null)
);
create index tasks_user_due_idx on plant_tracker.tasks(user_id, due_at) where completed_at is null;
alter table plant_tracker.tasks enable row level security;
create policy "tasks: own" on plant_tracker.tasks for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
