create extension if not exists pgcrypto;

create table if not exists public.events (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text,
  location text,
  start_at timestamp without time zone not null,
  end_at timestamp without time zone,
  all_day boolean not null default false,
  is_published boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists events_start_at_idx on public.events (start_at);
create index if not exists events_is_published_idx on public.events (is_published, start_at);

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists events_set_updated_at on public.events;
create trigger events_set_updated_at
before update on public.events
for each row
execute function public.set_updated_at();

alter table public.events enable row level security;

drop policy if exists "Public can view published events" on public.events;
create policy "Public can view published events"
on public.events
for select
using (is_published = true);

drop policy if exists "Authenticated can manage events" on public.events;
create policy "Authenticated can manage events"
on public.events
for all
to authenticated
using (true)
with check (true);

-- Computer Science learning and assessment platform
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text,
  display_name text,
  role text not null default 'student' check (role in ('teacher', 'student')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, email, display_name)
  values (new.id, new.email, coalesce(new.raw_user_meta_data->>'display_name', split_part(new.email, '@', 1)))
  on conflict (id) do update set email = excluded.email;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
after insert on auth.users
for each row execute function public.handle_new_user();

create or replace function public.is_teacher()
returns boolean language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.profiles
    where id = auth.uid() and role = 'teacher'
  );
$$;

drop policy if exists "Users can read own profile" on public.profiles;
create policy "Users can read own profile"
on public.profiles for select to authenticated
using (id = auth.uid() or public.is_teacher());

drop policy if exists "Users can update own profile" on public.profiles;
create policy "Users can update own profile"
on public.profiles for update to authenticated
using (id = auth.uid())
with check (id = auth.uid() and role = (select role from public.profiles where id = auth.uid()));

create table if not exists public.assessments (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  subject text not null default 'Computer Science',
  examination_board text,
  syllabus_code text,
  topic text,
  subtopic text,
  instructions text,
  suggested_duration_minutes integer,
  time_limit_minutes integer,
  total_marks integer not null default 0,
  mode text not null default 'homework' check (mode in ('practice', 'homework', 'examination')),
  status text not null default 'draft' check (status in ('draft', 'published', 'archived')),
  content jsonb not null default '{"sections":[]}'::jsonb,
  mark_scheme jsonb not null default '{}'::jsonb,
  created_by uuid references public.profiles(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.assignments (
  id uuid primary key default gen_random_uuid(),
  assessment_id uuid not null references public.assessments(id) on delete cascade,
  student_id uuid not null references public.profiles(id) on delete cascade,
  deadline timestamptz,
  status text not null default 'assigned' check (status in ('assigned', 'in_progress', 'submitted', 'marked', 'returned')),
  created_by uuid references public.profiles(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.submissions (
  id uuid primary key default gen_random_uuid(),
  assignment_id uuid not null unique references public.assignments(id) on delete cascade,
  student_id uuid not null references public.profiles(id) on delete cascade,
  answers jsonb not null default '{}'::jsonb,
  submitted_at timestamptz,
  released_at timestamptz,
  marks_awarded integer,
  teacher_feedback text,
  annotations jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.assessments enable row level security;
alter table public.assignments enable row level security;
alter table public.submissions enable row level security;

create table if not exists public.mark_schemes (
  assessment_id uuid primary key references public.assessments(id) on delete cascade,
  content jsonb not null default '{}'::jsonb,
  released_at timestamptz,
  updated_at timestamptz not null default now()
);

alter table public.mark_schemes enable row level security;

drop policy if exists "Only teachers read mark schemes" on public.mark_schemes;
create policy "Only teachers read mark schemes"
on public.mark_schemes for select to authenticated
using (public.is_teacher());

drop policy if exists "Only teachers manage mark schemes" on public.mark_schemes;
create policy "Only teachers manage mark schemes"
on public.mark_schemes for all to authenticated
using (public.is_teacher())
with check (public.is_teacher());

drop policy if exists "Teachers manage assessments" on public.assessments;
create policy "Teachers manage assessments"
on public.assessments for all to authenticated
using (public.is_teacher())
with check (public.is_teacher());

drop policy if exists "Students view published assigned assessments" on public.assessments;
create policy "Students view published assigned assessments"
on public.assessments for select to authenticated
using (
  status = 'published'
  and exists (
    select 1 from public.assignments
    where assignments.assessment_id = assessments.id
      and assignments.student_id = auth.uid()
  )
);

drop policy if exists "Teachers manage assignments" on public.assignments;
create policy "Teachers manage assignments"
on public.assignments for all to authenticated
using (public.is_teacher())
with check (public.is_teacher());

drop policy if exists "Students view own assignments" on public.assignments;
create policy "Students view own assignments"
on public.assignments for select to authenticated
using (student_id = auth.uid());

drop policy if exists "Teachers manage submissions" on public.submissions;
create policy "Teachers manage submissions"
on public.submissions for all to authenticated
using (public.is_teacher())
with check (public.is_teacher());

drop policy if exists "Students manage own drafts" on public.submissions;
create policy "Students manage own drafts"
on public.submissions for all to authenticated
using (student_id = auth.uid() and submitted_at is null)
with check (student_id = auth.uid());

drop policy if exists "Students view released submissions" on public.submissions;
create policy "Students view released submissions"
on public.submissions for select to authenticated
using (student_id = auth.uid() and released_at is not null);

insert into storage.buckets (id, name, public)
values ('assessment-work', 'assessment-work', false)
on conflict (id) do update set public = false;

drop policy if exists "Students upload own assessment work" on storage.objects;
create policy "Students upload own assessment work"
on storage.objects for insert to authenticated
with check (
  bucket_id = 'assessment-work'
  and (storage.foldername(name))[1] = auth.uid()::text
);

drop policy if exists "Students read own assessment work" on storage.objects;
create policy "Students read own assessment work"
on storage.objects for select to authenticated
using (
  bucket_id = 'assessment-work'
  and (
    (storage.foldername(name))[1] = auth.uid()::text
    or public.is_teacher()
  )
);

drop policy if exists "Students replace own assessment work" on storage.objects;
create policy "Students replace own assessment work"
on storage.objects for update to authenticated
using (
  bucket_id = 'assessment-work'
  and (storage.foldername(name))[1] = auth.uid()::text
)
with check (
  bucket_id = 'assessment-work'
  and (storage.foldername(name))[1] = auth.uid()::text
);

drop policy if exists "Students remove own assessment work" on storage.objects;
create policy "Students remove own assessment work"
on storage.objects for delete to authenticated
using (
  bucket_id = 'assessment-work'
  and (
    (storage.foldername(name))[1] = auth.uid()::text
    or public.is_teacher()
  )
);

insert into public.assessments (
  id,
  title,
  subject,
  examination_board,
  syllabus_code,
  topic,
  subtopic,
  instructions,
  suggested_duration_minutes,
  total_marks,
  mode,
  status,
  content
)
values (
  '11111111-1111-4111-8111-111111111111',
  'Assessment 001 – Hexadecimal Number Systems',
  'Computer Science',
  'Cambridge IGCSE',
  '0478',
  'Data Representation',
  'Hexadecimal number systems',
  'Answer all questions. Show your working wherever required. You may type your working, use the provided tables, use the digital whiteboard or upload photographs of handwritten working. Complete the assessment independently.',
  60,
  40,
  'homework',
  'draft',
  '{
    "sections": [
      {"title":"Section A – Understanding hexadecimal (5 marks)","questions":[
        {"id":"a1","prompt":"State the base of the hexadecimal number system.","marks":1,"type":"short_answer"},
        {"id":"a2","prompt":"State the denary value of hexadecimal E.","marks":1,"type":"short_answer"},
        {"id":"a3","prompt":"Represent denary 13 as a hexadecimal digit.","marks":1,"type":"short_answer"},
        {"id":"a4","prompt":"State how many binary bits represent one hexadecimal digit.","marks":1,"type":"short_answer"},
        {"id":"a5","prompt":"State the largest denary value that can be represented using two hexadecimal digits.","marks":1,"type":"short_answer"}
      ]},
      {"title":"Section B – Binary to hexadecimal (6 marks)","questions":[
        {"id":"b1","prompt":"Convert 10110100 to hexadecimal. Show your grouping and working.","marks":2,"type":"conversion"},
        {"id":"b2","prompt":"Convert 11101001 to hexadecimal. Show your grouping and working.","marks":2,"type":"conversion"},
        {"id":"b3","prompt":"Convert 110101 to hexadecimal. Show your grouping and working.","marks":2,"type":"conversion"}
      ]},
      {"title":"Section C – Hexadecimal to binary (6 marks)","questions":[
        {"id":"c1","prompt":"Convert 7C to binary using four bits per hexadecimal digit.","marks":2,"type":"conversion"},
        {"id":"c2","prompt":"Convert A9 to binary using four bits per hexadecimal digit.","marks":2,"type":"conversion"},
        {"id":"c3","prompt":"Convert F2 to binary using four bits per hexadecimal digit.","marks":2,"type":"conversion"}
      ]},
      {"title":"Section D – Hexadecimal to denary (6 marks)","questions":[
        {"id":"d1","prompt":"Convert 3F to denary. Show all calculations.","marks":2,"type":"conversion"},
        {"id":"d2","prompt":"Convert B7 to denary. Show all calculations.","marks":2,"type":"conversion"},
        {"id":"d3","prompt":"Convert E4 to denary. Show all calculations.","marks":2,"type":"conversion"}
      ]},
      {"title":"Section E – Denary to hexadecimal (9 marks)","questions":[
        {"id":"e1","prompt":"Convert 78 to hexadecimal. Show repeated division or another valid method.","marks":3,"type":"conversion"},
        {"id":"e2","prompt":"Convert 173 to hexadecimal. Show repeated division or another valid method.","marks":3,"type":"conversion"},
        {"id":"e3","prompt":"Convert 249 to hexadecimal. Show repeated division or another valid method.","marks":3,"type":"conversion"}
      ]},
      {"title":"Section F – Applications and theory (8 marks)","questions":[
        {"id":"f1","prompt":"Explain two reasons why programmers use hexadecimal instead of binary.","marks":4,"type":"long_answer"},
        {"id":"f2","prompt":"State two real-world uses of hexadecimal.","marks":2,"type":"short_answer"},
        {"id":"f3","prompt":"Explain why a 48-bit MAC address can be represented using 12 hexadecimal digits.","marks":2,"type":"long_answer"}
      ]}
    ]
  }'::jsonb
)
on conflict (id) do update set
  title = excluded.title,
  content = excluded.content,
  instructions = excluded.instructions,
  total_marks = excluded.total_marks,
  status = excluded.status;

insert into public.mark_schemes (assessment_id, content)
values (
  '11111111-1111-4111-8111-111111111111',
  '{
    "a1":"16","a2":"14","a3":"D","a4":"4","a5":"255",
    "b1":"B4","b2":"E9","b3":"35",
    "c1":"01111100","c2":"10101001","c3":"11110010",
    "d1":"63","d2":"183","d3":"228",
    "e1":"4E","e2":"AD","e3":"F9",
    "f1":"Award one mark for each valid reason and one for its explanation, up to four marks.",
    "f2":"Accept MAC addresses, HTML colour codes, memory addresses or error codes.",
    "f3":"One mark for four bits per digit and one mark for 48 divided by 4 equals 12."
  }'::jsonb
)
on conflict (assessment_id) do update set content = excluded.content;