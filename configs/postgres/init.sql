CREATE DATABASE auth;
GRANT ALL PRIVILEGES ON DATABASE auth TO postgres;

CREATE DATABASE zitadel;
GRANT ALL PRIVILEGES ON DATABASE zitadel TO "${AUTH_ADMIN_USER}";
-- Ensure the user has permissions on the public schema inside auth
\c auth
GRANT ALL ON SCHEMA public TO postgres;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO postgres;


CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

CREATE EXTENSION IF NOT EXISTS pgcrypto;

SELECT version();

