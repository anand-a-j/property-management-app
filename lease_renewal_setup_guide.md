# Lease Renewal & Move-Out — Supabase Setup & Scheduler Guide

## 1. Apply Database Migration
Run the additive SQL migration:
- File: `supabase/migrations/20261217100000_lease_renewal_and_move_out.sql`
- Via CLI:
  ```bash
  supabase db push
  ```
- Or paste directly into **Supabase Dashboard → SQL Editor → Run**.

## 2. Deploy Edge Functions
1. **Updated tenant email notifications** (`renewal_proposal`, `renewal_terms_shared`, `move_out_initiated`):
   ```bash
   supabase functions deploy send-tenant-email
   ```
2. **Scheduled milestone processor** (130-day, 90-day, 60-day overdue flagging + automatic rollover of `scheduled` renewal leases on `start_date`):
   ```bash
   supabase functions deploy process-lease-milestones
   ```

## 3. Schedule Daily Background Execution (Idempotent & Timezone-Aware)
Enable `pg_cron` in **Supabase Dashboard → Database → Extensions**, then run once in SQL Editor to run daily at 08:00 AM Dubai time (`04:00 UTC`):

```sql
select cron.schedule(
  'daily-lease-expiry-milestones',
  '0 4 * * *',
  $$select public.process_lease_expiry_milestones('Asia/Dubai');$$
);
```

You can also test it manually anytime (safe to run repeatedly — unique constraint `(lease_id, milestone)` prevents duplicate notifications):
```sql
select public.process_lease_expiry_milestones('Asia/Dubai');
```
