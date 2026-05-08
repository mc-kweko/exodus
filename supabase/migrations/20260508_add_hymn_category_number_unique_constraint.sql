drop index if exists public.hymns_category_hymn_number_key;

alter table public.hymns
  add constraint hymns_category_hymn_number_unique unique (category, hymn_number);