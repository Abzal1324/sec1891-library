BEGIN;
CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;
CREATE SCHEMA lib;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
CREATE TABLE lib.reader (
 id int PRIMARY KEY, card text UNIQUE NOT NULL,
 phone_enc bytea NOT NULL, email_enc bytea NOT NULL
);
CREATE TABLE lib.book (
 id int PRIMARY KEY, title text NOT NULL, author text NOT NULL
);
CREATE TABLE lib.loan (
 id int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 reader_id int NOT NULL REFERENCES lib.reader(id),
 book_id int NOT NULL REFERENCES lib.book(id),
 issued date NOT NULL, returned date CHECK(returned >= issued)
);
CREATE UNIQUE INDEX one_open_loan ON lib.loan(book_id) WHERE returned IS NULL;
COMMIT;
