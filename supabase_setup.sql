-- Pembukuan Aksara Sirup Jahe
-- Jalankan sekali melalui Supabase Dashboard > SQL Editor > New query.
-- RLS memastikan setiap akun hanya dapat membaca/mengubah baris miliknya sendiri.

create table if not exists public.business_settings (
  user_id uuid primary key references auth.users(id) on delete cascade,
  business_name text not null default 'Aksara Sirup Jahe',
  initial_income numeric(18,2) not null default 0 check (initial_income >= 0),
  updated_at timestamptz not null default now()
);

create table if not exists public.transactions (
  id text not null,
  user_id uuid not null references auth.users(id) on delete cascade,
  transaction_date date not null,
  type text not null check (type in ('income', 'expense')),
  amount numeric(18,2) not null check (amount > 0),
  note text not null,
  method text not null default 'Tunai',
  category text not null default 'Umum',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);

create index if not exists transactions_user_date_idx
  on public.transactions (user_id, transaction_date desc);

alter table public.business_settings enable row level security;
alter table public.transactions enable row level security;

-- Hapus kebijakan bernama sama jika skrip dijalankan ulang.
drop policy if exists "Owner can read own business settings" on public.business_settings;
drop policy if exists "Owner can insert own business settings" on public.business_settings;
drop policy if exists "Owner can update own business settings" on public.business_settings;
drop policy if exists "Owner can read own transactions" on public.transactions;
drop policy if exists "Owner can insert own transactions" on public.transactions;
drop policy if exists "Owner can update own transactions" on public.transactions;
drop policy if exists "Owner can delete own transactions" on public.transactions;

create policy "Owner can read own business settings"
  on public.business_settings for select to authenticated
  using (auth.uid() = user_id);
create policy "Owner can insert own business settings"
  on public.business_settings for insert to authenticated
  with check (auth.uid() = user_id);
create policy "Owner can update own business settings"
  on public.business_settings for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "Owner can read own transactions"
  on public.transactions for select to authenticated
  using (auth.uid() = user_id);
create policy "Owner can insert own transactions"
  on public.transactions for insert to authenticated
  with check (auth.uid() = user_id);
create policy "Owner can update own transactions"
  on public.transactions for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
create policy "Owner can delete own transactions"
  on public.transactions for delete to authenticated
  using (auth.uid() = user_id);

-- Tidak memberi akses baca/tulis kepada pengunjung tanpa login.
revoke all on table public.business_settings from anon;
revoke all on table public.transactions from anon;
grant select, insert, update on table public.business_settings to authenticated;
grant select, insert, update, delete on table public.transactions to authenticated;

-- Catatan: jangan pernah menaruh Secret/service_role key di HTML atau GitHub.
