-- sl_ben, run once on a restored copy. Repeatable, restores the loan state.
BEGIN;
UPDATE lib.loan SET returned='2026-12-11' WHERE id=3 AND returned IS NULL;
UPDATE lib.loan SET returned=NULL WHERE id=3 AND returned='2026-12-11';
COMMIT;
-- sl_ada, separate connection: run only the SELECT below.
SELECT event_id,actor,action,loan_id,old_return,new_return
FROM lib.audit_log ORDER BY event_id DESC LIMIT 2;
