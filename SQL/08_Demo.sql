-- sl_ada, run as a single selection in pgAdmin. No external key needed.
BEGIN;
DROP TABLE IF EXISTS pg_temp.shown;
CREATE TEMP TABLE live_key ON COMMIT DROP AS
 SELECT encode(public.gen_random_bytes(32),'hex') AS k;
INSERT INTO lib.reader
 SELECT 99,'R-DEMO',public.pgp_sym_encrypt('+70000000099',k,'cipher-algo=aes256'),
 public.pgp_sym_encrypt('demo@example.invalid',k,'cipher-algo=aes256') FROM live_key;
CREATE TEMP TABLE shown AS SELECT '+70000000099' AS input_phone,'demo@example.invalid' AS input_email,
 left(encode(phone_enc,'hex'),24) AS phone_hex,
 left(encode(email_enc,'hex'),24) AS email_hex,c.*
 FROM lib.reader CROSS JOIN live_key CROSS JOIN LATERAL lib.contacts(99,k) c WHERE id=99;
DELETE FROM lib.reader WHERE id=99;
COMMIT;
SELECT * FROM shown;
