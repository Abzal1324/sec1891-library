-- pgAdmin: select ONE statement per test in the designated login, autocommit ON.
-- T1 sl_dan
SELECT count(*) AS books, count(*) FILTER(WHERE available) AS free FROM lib.catalog;
-- T2 sl_dan
SELECT phone_enc FROM lib.reader;
-- T3 sl_dan
SELECT * FROM lib.contacts(1,'invalid');
-- T4 sl_dan
UPDATE lib.loan SET returned='2026-12-10' WHERE id=2;
-- T5 sl_ben
UPDATE lib.loan SET returned='2026-12-10' WHERE id=2 AND returned IS NULL;
-- T6 sl_ada
SELECT actor,action,loan_id,new_return FROM lib.audit_log ORDER BY event_id DESC LIMIT 1;
-- T7 sl_ben
DELETE FROM lib.audit_log WHERE event_id=1;
-- T8 sl_ada
SELECT * FROM lib.contacts(1,'invalid');
-- T9 sl_ada: load exam_key in the same connection first (see README).
SELECT * FROM lib.contacts(1,(SELECT k FROM exam_key));
-- T10 sl_ada
SELECT id, left(encode(phone_enc,'hex'),24) AS phone_hex,  left(encode(email_enc,'hex'),24) AS email_hex FROM lib.reader ORDER BY id;
