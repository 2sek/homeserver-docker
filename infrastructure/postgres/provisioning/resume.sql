-- ============================================================
-- Service: Reactive Resume
-- Database: resume
-- Role: resume
-- ============================================================

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT FROM pg_catalog.pg_roles
        WHERE rolname = 'resume'
    ) THEN
        CREATE ROLE resume LOGIN;
    END IF;
END
$$;

ALTER ROLE resume WITH PASSWORD '${DB_PASSWORD}';

SELECT 'CREATE DATABASE resume OWNER resume'
WHERE NOT EXISTS (
    SELECT FROM pg_database
    WHERE datname = 'resume'
)\gexec

REVOKE ALL ON DATABASE resume FROM PUBLIC;

GRANT CONNECT ON DATABASE resume TO resume;

REVOKE ALL ON SCHEMA public FROM PUBLIC;

GRANT USAGE, CREATE ON SCHEMA public TO resume;
