-- Run once per dedicated teaching cluster as postgres.
BEGIN;
CREATE ROLE sl_admin NOLOGIN;
CREATE ROLE sl_staff NOLOGIN;
CREATE ROLE sl_view NOLOGIN;
CREATE ROLE sl_ada LOGIN IN ROLE sl_admin;
CREATE ROLE sl_ben LOGIN IN ROLE sl_staff;
CREATE ROLE sl_dan LOGIN IN ROLE sl_view;
COMMIT;
