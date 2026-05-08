# EXODUS - Uganda Church Connect

Flutter + Riverpod + Supabase foundation for a multi-church Christian app.

## Run With Supabase

Use the VS Code launch profile named `EXODUS (Supabase)`.

It passes:

- `SUPABASE_URL=https://ucgvxwsdtjfctasdrsyo.supabase.co`
- `SUPABASE_ANON_KEY=<anon key>`

Equivalent CLI command:

```bash
flutter run \
	--dart-define=SUPABASE_URL=https://ucgvxwsdtjfctasdrsyo.supabase.co \
	--dart-define=SUPABASE_ANON_KEY=YOUR_ANON_KEY
```

## Security Note

Do not put `service_role` in Flutter/mobile/web clients.

- `anon` key is for public client access with RLS enforcement.
- `service_role` is server-only and should be used only in trusted backends or edge functions.

## Supabase URL Format

For Flutter `Supabase.initialize`, use the project base URL:

- Correct: `https://ucgvxwsdtjfctasdrsyo.supabase.co`
- Not for initialize: `https://ucgvxwsdtjfctasdrsyo.supabase.co/rest/v1/`

## Direct Postgres Connection (Server Only)

Use this only from trusted backend tools (never from Flutter client apps):

```text
postgresql://postgres:[YOUR-PASSWORD]@db.ucgvxwsdtjfctasdrsyo.supabase.co:5432/postgres
```

Connection details:

- Host: `db.ucgvxwsdtjfctasdrsyo.supabase.co`
- Port: `5432`
- Database: `postgres`
- User: `postgres`

Example with psql:

```bash
psql "postgresql://postgres:${DB_PASSWORD}@db.ucgvxwsdtjfctasdrsyo.supabase.co:5432/postgres"
```
