# Multi-Tenant Invoice Guard

![screenshot](assets/screenshot.svg)

## Industry problem
One missed WHERE clause in multi-tenant SaaS leaks another customer data; browser-side org filters are optional because the anon key is public.

## Solution
Supabase Postgres schema with Row Level Security, is_member() helper, role checks and audit log, plus a frontend proving Org A cannot see Org B rows.

## Architecture
Organizations + memberships + invoices + audit_log; RLS on every tenant table; private.is_member() helper; admin-only delete; indexed org_id.

## Run
```bash
node tests/client.test.js
# apply sql/schema.sql in Supabase SQL editor
```

## Live app
GitHub Pages (enable Settings → Pages → Deploy from branch → main / root): https://umerhamodi.github.io/supabase-task-api/

## Research references
- https://leakcade.com/guides/multi-tenant-data-isolation/
- https://dev.to/whoffagents/postgresql-row-level-security-with-supabase-multi-tenant-data-isolation-216l

Working tool: real inputs, browser-local save/history, JSON/CSV export, file import. Backend code included for server deployment. MIT License.

## Published industry research
- Anthropic: integration 46%, cost 43%, data 42% barriers
- Boomi: 61% data failures
- Frends: only 25.5% see real impact
- Freshworks: 25% complexity barrier

This project addresses these with runnable frontend+backend, tests and traceable output.
