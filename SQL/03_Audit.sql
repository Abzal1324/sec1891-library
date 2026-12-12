BEGIN;
CREATE TABLE lib.audit_log (
 event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 at_time timestamptz NOT NULL DEFAULT clock_timestamp(),
 actor name NOT NULL, action text NOT NULL, loan_id int NOT NULL,
 old_return date, new_return date
);
CREATE FUNCTION lib.log_loan() RETURNS trigger
LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog AS $$
BEGIN
 INSERT INTO lib.audit_log(actor,action,loan_id,old_return,new_return)
 VALUES (session_user,TG_OP,coalesce(NEW.id,OLD.id),OLD.returned,NEW.returned);
 RETURN NULL;
END $$;
REVOKE ALL ON FUNCTION lib.log_loan() FROM PUBLIC;
CREATE TRIGGER loan_changes AFTER INSERT OR UPDATE OR DELETE ON lib.loan
 FOR EACH ROW EXECUTE FUNCTION lib.log_loan();
COMMIT;
