alter table public.hymns
  add column if not exists hymn_number integer,
  add column if not exists tune text;

update public.hymns
set hymn_number = case title
  when 'Amazing Grace' then 1
  when 'Tukutendereza' then 2
  else hymn_number
end,
category = case
  when category = 'worship' then 'gospel_hymn_book'
  else category
end
where hymn_number is null
   or category = 'worship';

create unique index if not exists hymns_category_hymn_number_key
  on public.hymns (category, hymn_number)
  where hymn_number is not null;
