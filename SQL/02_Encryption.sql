BEGIN;
CREATE VIEW lib.catalog AS
 SELECT b.id, b.title, b.author, l.id IS NULL AS available
 FROM lib.book b LEFT JOIN lib.loan l ON l.book_id=b.id AND l.returned IS NULL;
CREATE VIEW lib.cards AS SELECT id,card FROM lib.reader;
CREATE FUNCTION lib.contacts(rid int, k text)
RETURNS TABLE(phone text,email text) LANGUAGE sql STABLE STRICT
SECURITY INVOKER SET search_path=pg_catalog AS $$
 SELECT public.pgp_sym_decrypt(phone_enc,k),
        public.pgp_sym_decrypt(email_enc,k)
 FROM lib.reader WHERE id=rid
$$;
REVOKE ALL ON FUNCTION lib.contacts(int,text) FROM PUBLIC;
COMMIT;
