SELECT current_database(),current_user;
SELECT (SELECT count(*) FROM lib.reader) readers,
 (SELECT count(*) FROM lib.book) books,(SELECT count(*) FROM lib.loan) loans,
 (SELECT count(*) FROM lib.audit_log) events;
SELECT * FROM lib.catalog ORDER BY id;
SELECT tgname FROM pg_trigger WHERE tgrelid='lib.loan'::regclass AND NOT tgisinternal;
SELECT has_table_privilege('sl_dan','lib.reader','SELECT') AS reader_access,
 has_table_privilege('sl_dan','lib.catalog','SELECT') AS catalog_access;
SELECT md5(string_agg(phone_enc::text||email_enc::text,',' ORDER BY id)) AS ciphertext_check FROM lib.reader;
