-- db/migrations/2026-12-24_onsite_hybrid_tracks.sql
-- Rules v7: new columns for office area, relocation, top of pay range and track.
-- Additive only: existing rows and v6 verdicts are untouched.
BEGIN;

ALTER TABLE job_hunter.jobs
  ADD COLUMN IF NOT EXISTS office_area TEXT
    CHECK (office_area IN ('laguna', 'calabarzon', 'metro_manila', 'far')),
  ADD COLUMN IF NOT EXISTS needs_relocation BOOLEAN,
  ADD COLUMN IF NOT EXISTS salary_monthly_php_max INTEGER,
  ADD COLUMN IF NOT EXISTS track TEXT
    CHECK (track IN ('backend', 'fullstack', 'automation', 'ai', 'other'));

CREATE INDEX IF NOT EXISTS idx_jobs_track ON job_hunter.jobs(track);

COMMIT;
