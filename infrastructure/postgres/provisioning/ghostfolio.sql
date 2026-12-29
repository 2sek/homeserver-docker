-- ============================================================
-- Service: Ghostfolio
-- Database: ghostfolio
-- Role: ghostfolio
-- ============================================================

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT FROM pg_catalog.pg_roles
        WHERE rolname = 'ghostfolio'
    ) THEN
        CREATE ROLE ghostfolio LOGIN;
    END IF;
END
$$;

ALTER ROLE ghostfolio WITH PASSWORD '${DB_PASSWORD}';

SELECT 'CREATE DATABASE ghostfolio OWNER ghostfolio'
WHERE NOT EXISTS (
    SELECT FROM pg_database
    WHERE datname = 'ghostfolio'
)\gexec

REVOKE ALL ON DATABASE ghostfolio FROM PUBLIC;

GRANT CONNECT ON DATABASE ghostfolio TO ghostfolio;

REVOKE ALL ON SCHEMA public FROM PUBLIC;

GRANT USAGE, CREATE ON SCHEMA public TO ghostfolio;
