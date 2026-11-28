-- ============================================================
-- Migration 017: Update card & section year text from 2019 to 2026
-- Tables: division_cards, about_page_content, cosmetics_page_content
-- Note: Leaves about_milestones and blog_posts untouched.
-- ============================================================

BEGIN;

-- 1. Home page division cards (e.g., "Trust & Innovation Since 2019")
UPDATE division_cards
SET subtitle = regexp_replace(subtitle, '\y2019\y', '2026', 'g')
WHERE subtitle ~ '\y2019\y';

-- 2. About page sections (hero trust badge/year & photo band heading)
UPDATE about_page_content
SET
  heading     = regexp_replace(heading, '\y2019\y', '2026', 'g'),
  description = regexp_replace(description, '\y2019\y', '2026', 'g'),
  extra_data  = CASE
    WHEN extra_data IS NULL THEN NULL
    ELSE extra_data
      || CASE
           WHEN extra_data ? 'stat_trusted_year' AND extra_data->>'stat_trusted_year' ~ '\y2019\y'
           THEN jsonb_build_object('stat_trusted_year', regexp_replace(extra_data->>'stat_trusted_year', '\y2019\y', '2026', 'g'))
           ELSE '{}'::jsonb
         END
      || CASE
           WHEN extra_data ? 'badge1_title' AND extra_data->>'badge1_title' ~ '\y2019\y'
           THEN jsonb_build_object('badge1_title', regexp_replace(extra_data->>'badge1_title', '\y2019\y', '2026', 'g'))
           ELSE '{}'::jsonb
         END
  END,
  updated_at  = NOW()
WHERE heading ~ '\y2019\y'
   OR description ~ '\y2019\y'
   OR (extra_data IS NOT NULL AND (
        extra_data->>'stat_trusted_year' ~ '\y2019\y'
     OR extra_data->>'badge1_title' ~ '\y2019\y'
   ));

-- 3. Cosmetics page hero section (stat_trusted_year & any text references)
UPDATE cosmetics_page_content
SET
  heading     = regexp_replace(heading, '\y2019\y', '2026', 'g'),
  description = regexp_replace(description, '\y2019\y', '2026', 'g'),
  extra_data  = CASE
    WHEN extra_data IS NULL THEN NULL
    ELSE extra_data
      || CASE
           WHEN extra_data ? 'stat_trusted_year' AND extra_data->>'stat_trusted_year' ~ '\y2019\y'
           THEN jsonb_build_object('stat_trusted_year', regexp_replace(extra_data->>'stat_trusted_year', '\y2019\y', '2026', 'g'))
           ELSE '{}'::jsonb
         END
  END,
  updated_at  = NOW()
WHERE heading ~ '\y2019\y'
   OR description ~ '\y2019\y'
   OR (extra_data IS NOT NULL AND extra_data->>'stat_trusted_year' ~ '\y2019\y');

COMMIT;