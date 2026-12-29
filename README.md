# Supabase Task API

Supabase/Postgres task backend with row-level security, indexed queries, and a small JavaScript client using PostgREST.

![Project screenshot](assets/screenshot.svg)

## Architecture
Postgres schema + RLS policies (`auth.uid() = owner_id`) → PostgREST → typed JS client with validation and error mapping.

## Run
```bash
cp .env.example .env  # add your Supabase URL + anon key, run sql/schema.sql in SQL editor
```

## Test
```bash
node --test tests/*.test.js
```

## What this demonstrates
- Production-style structure, validation and error handling
- Automated tests with no paid service required for the demo
- Clear configuration through environment variables where applicable
- Honest scope: demo data is labelled and no fake customers or metrics are claimed

Built by Muhammad Umer Mubarik.
