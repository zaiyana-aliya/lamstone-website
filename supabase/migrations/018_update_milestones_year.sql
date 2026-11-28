-- ============================================================
-- Migration 018: Update about_milestones year from 2019 to 2026
-- Updates rows where year = '2019' and replaces standalone "2019"
-- in milestone_label, title, and description with "2026".
-- ============================================================

BEGIN;

UPDATE about_milestones
SET
  year            = CASE WHEN year = '2019' THEN '2026' ELSE year END,
  milestone_label = regexp_replace(milestone_label, '\y2019\y', '2026', 'g'),
  title           = regexp_replace(title, '\y2019\y', '2026', 'g'),
  description     = regexp_replace(description, '\y2019\y', '2026', 'g')
WHERE year = '2019'
   OR milestone_label ~ '\y2019\y'
   OR title ~ '\y2019\y'
   OR description ~ '\y2019\y';

COMMIT;
