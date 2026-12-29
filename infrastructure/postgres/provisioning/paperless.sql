-- ============================================================
-- Service: Paperless-Ngx
-- Database: paperless
-- Role: paperless
-- ============================================================

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT FROM pg_catalog.pg_roles
        WHERE rolname = 'paperless'
    ) THEN
        CREATE ROLE paperless LOGIN;
    END IF;
END
$$;

ALTER ROLE paperless WITH PASSWORD '${DB_PASSWORD}';

SELECT 'CREATE DATABASE paperless OWNER paperless'
WHERE NOT EXISTS (
    SELECT FROM pg_database
    WHERE datname = 'paperless'
)\gexec

REVOKE ALL ON DATABASE paperless FROM PUBLIC;

GRANT CONNECT ON DATABASE paperless TO paperless;

REVOKE ALL ON SCHEMA public FROM PUBLIC;

GRANT USAGE, CREATE ON SCHEMA public TO paperless;
