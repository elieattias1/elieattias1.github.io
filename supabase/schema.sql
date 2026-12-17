-- Personal site: "Things I've built" list and contact form messages.
-- The site uses the project's publishable key from the browser, so RLS is the
-- only thing between visitors and these tables.

create table if not exists public.projects (
  id          bigint generated always as identity primary key,
  name        text not null,
  url         text not null,
  description text not null,
  year_label  text not null,
  demo_label  text,
  demo_url    text,
  sort_order  int  not null default 0,
  published   boolean not null default true,
  created_at  timestamptz not null default now()
);

create table if not exists public.contact_messages (
  id         bigint generated always as identity primary key,
  name       text not null check (char_length(name) between 1 and 120),
  email      text not null check (char_length(email) between 3 and 200 and email ~ '^\S+@\S+\.\S+$'),
  message    text not null check (char_length(message) between 1 and 4000),
  created_at timestamptz not null default now()
);

alter table public.projects enable row level security;
alter table public.contact_messages enable row level security;

-- Visitors can read published projects, nothing else.
create policy "Anyone can read published projects"
  on public.projects for select to anon, authenticated
  using (published);

-- Visitors can send a message but never read one back.
create policy "Anyone can send a contact message"
  on public.contact_messages for insert to anon, authenticated
  with check (true);

revoke all on public.contact_messages from anon, authenticated;
grant insert (name, email, message) on public.contact_messages to anon, authenticated;
revoke insert, update, delete on public.projects from anon, authenticated;
grant select on public.projects to anon, authenticated;

insert into public.projects (name, url, description, year_label, demo_label, demo_url, sort_order) values
  ('ReelAI', 'https://youtu.be/Ux7eeYFbf8I', 'AI film pre-production platform. Upload a script and get a scene breakdown, a projected cast and crew list, and a first-pass budget with cited sources.', '2026', null, null, 10),
  ('Parlons', 'https://parlons-orcin.vercel.app/', 'Voice-first AI French coach for practicing real-life conversations, with live corrections and a review after each session.', '2026', null, null, 20),
  ('Scoop AI', 'https://youtu.be/xVaN4mAKBDs', 'AI workspace for journalists that connects to their sources, drafts articles and monitors news.', '2026', null, null, 30),
  ('Adorable', 'https://youtu.be/bF3UwwvhPHY', 'AI tool that builds websites for small French businesses from plain-language instructions.', '2026', null, null, 40),
  ('Ear training', 'https://ear-training-indol.vercel.app/signup-login', 'Web app that trains musicians'' ears with interactive pitch and chord recognition exercises.', '2025', null, null, 50),
  ('Metropolis', 'https://www.youtube.com/watch?v=P3YZqTRIS44', 'App that tells you the history behind Paris metro stations.', '2024', null, null, 60),
  ('Reflective DJing', 'https://www.youtube.com/watch?v=GHTiRQF1e-s', 'Uses machine-learning visual recognition to apply music effects without physical DJ decks.', '2024', null, null, 70),
  ('Anemone', 'https://elie484.wixsite.com/website-3/en', 'Mobile app for art students to post their work, network and find jobs. 1,000+ student users, 30+ partner schools, €30k Bpifrance grant.', '2019 – 2023', 'Alumni portal demo', 'https://www.youtube.com/watch?v=82p4eZBIpV8', 80);
